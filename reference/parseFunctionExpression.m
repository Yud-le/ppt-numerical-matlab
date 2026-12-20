function f = parseFunctionExpression(text)
% Parse a mathematical expression of x with a strict identifier allowlist.
if isstring(text) && isscalar(text)
    text = char(text);
end
if ~ischar(text)
    error('ParseFunctionExpression:InvalidType', 'Bieu thuc phai la chuoi.');
end

s = strtrim(text);
if isempty(s)
    error('ParseFunctionExpression:Empty', 'Bieu thuc ham so dang rong.');
end

tokens = tokenizeExpression(s);
[node, pos] = parseExpression(tokens, 1);
if ~strcmp(tokens(pos).type, 'end')
    error('ParseFunctionExpression:InvalidSyntax', ...
        'Bieu thuc co phan du tai vi tri %d.', tokens(pos).pos);
end

ast = node;
f = @(x) evaluateExpressionArray(ast, x);
end

function tokens = tokenizeExpression(s)
tokens = struct('type', {}, 'value', {}, 'pos', {});
n = numel(s);
i = 1;

while i <= n
    c = s(i);
    if isspace(c)
        i = i + 1;
    elseif isDigit(c) || (c == '.' && i < n && isDigit(s(i + 1)))
        start = i;
        j = i;
        while j <= n && isDigit(s(j))
            j = j + 1;
        end
        if j <= n && s(j) == '.'
            j = j + 1;
            while j <= n && isDigit(s(j))
                j = j + 1;
            end
        end
        if j <= n && (s(j) == 'e' || s(j) == 'E')
            k = j + 1;
            if k <= n && (s(k) == '+' || s(k) == '-')
                k = k + 1;
            end
            if k > n || ~isDigit(s(k))
                error('ParseFunctionExpression:InvalidNumber', ...
                    'So mu khong hop le tai vi tri %d.', j);
            end
            while k <= n && isDigit(s(k))
                k = k + 1;
            end
            j = k;
        end
        value = str2double(s(start:j-1));
        if ~isfinite(value) || ~isreal(value)
            error('ParseFunctionExpression:InvalidNumber', ...
                'Gia tri so phai huu han tai vi tri %d.', start);
        end
        tokens(end + 1) = struct('type', 'num', 'value', value, 'pos', start); %#ok<AGROW>
        i = j;
    elseif isLetter(c)
        start = i;
        j = i;
        while j <= n && (isLetter(s(j)) || isDigit(s(j)) || s(j) == '_')
            j = j + 1;
        end
        name = lower(s(start:j-1));
        tokens(end + 1) = struct('type', 'id', 'value', name, 'pos', start); %#ok<AGROW>
        i = j;
    elseif c == '.' && i < n && any(s(i + 1) == '*/^')
        tokens(end + 1) = struct('type', 'op', 'value', s(i:i+1), 'pos', i); %#ok<AGROW>
        i = i + 2;
    elseif any(c == '+-*/^')
        tokens(end + 1) = struct('type', 'op', 'value', c, 'pos', i); %#ok<AGROW>
        i = i + 1;
    elseif c == '('
        tokens(end + 1) = struct('type', 'lparen', 'value', '(', 'pos', i); %#ok<AGROW>
        i = i + 1;
    elseif c == ')'
        tokens(end + 1) = struct('type', 'rparen', 'value', ')', 'pos', i); %#ok<AGROW>
        i = i + 1;
    else
        error('ParseFunctionExpression:InvalidCharacter', ...
            'Ky tu khong duoc phep tai vi tri %d.', i);
    end
end

tokens(end + 1) = struct('type', 'end', 'value', '', 'pos', n + 1);
end

function tf = isDigit(c)
tf = (c >= '0' && c <= '9');
end

function tf = isLetter(c)
tf = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z');
end

function [node, pos] = parseExpression(tokens, pos)
[node, pos] = parseTerm(tokens, pos);
while isOp(tokens(pos), {'+', '-'})
    op = tokens(pos).value;
    [right, pos] = parseTerm(tokens, pos + 1);
    node = struct('type', 'bin', 'op', op, 'left', node, 'right', right);
end
end

function [node, pos] = parseTerm(tokens, pos)
[node, pos] = parseFactor(tokens, pos);
while isOp(tokens(pos), {'*', '/', '.*', './'})
    op = tokens(pos).value;
    [right, pos] = parseFactor(tokens, pos + 1);
    node = struct('type', 'bin', 'op', op, 'left', node, 'right', right);
end
end

function [node, pos] = parseFactor(tokens, pos)
tok = tokens(pos);
if isOp(tok, {'+', '-'})
    [arg, pos] = parseFactor(tokens, pos + 1);
    node = struct('type', 'unary', 'op', tok.value, 'arg', arg);
else
    [node, pos] = parsePower(tokens, pos);
end
end

function [node, pos] = parsePower(tokens, pos)
[node, pos] = parsePrimary(tokens, pos);
if isOp(tokens(pos), {'^', '.^'})
    op = tokens(pos).value;
    [right, pos] = parseFactor(tokens, pos + 1);
    node = struct('type', 'bin', 'op', op, 'left', node, 'right', right);
end
end

function [node, pos] = parsePrimary(tokens, pos)
tok = tokens(pos);
if strcmp(tok.type, 'num')
    node = struct('type', 'num', 'value', tok.value);
    pos = pos + 1;
elseif strcmp(tok.type, 'id')
    name = tok.value;
    if strcmp(name, 'x')
        node = struct('type', 'var');
        pos = pos + 1;
    elseif strcmp(name, 'pi')
        if strcmp(tokens(pos + 1).type, 'lparen')
            error('ParseFunctionExpression:InvalidSyntax', ...
                'Khong cho phep goi pi nhu mot ham tai vi tri %d.', tok.pos);
        end
        node = struct('type', 'const', 'value', pi);
        pos = pos + 1;
    elseif isAllowedFunction(name)
        if ~strcmp(tokens(pos + 1).type, 'lparen')
            error('ParseFunctionExpression:InvalidSyntax', ...
                'Ham %s phai co dau ( tai vi tri %d.', name, tok.pos);
        end
        [arg, nextPos] = parseExpression(tokens, pos + 2);
        if ~strcmp(tokens(nextPos).type, 'rparen')
            error('ParseFunctionExpression:InvalidSyntax', ...
                'Thieu dau dong ngoac ) tai vi tri %d.', tokens(nextPos).pos);
        end
        node = struct('type', 'call', 'name', name, 'arg', arg);
        pos = nextPos + 1;
    else
        error('ParseFunctionExpression:UnknownIdentifier', ...
            'Ten khong duoc phep: %s', name);
    end
elseif strcmp(tok.type, 'lparen')
    [node, nextPos] = parseExpression(tokens, pos + 1);
    if ~strcmp(tokens(nextPos).type, 'rparen')
        error('ParseFunctionExpression:InvalidSyntax', ...
            'Thieu dau dong ngoac ) tai vi tri %d.', tokens(nextPos).pos);
    end
    pos = nextPos + 1;
else
    error('ParseFunctionExpression:InvalidSyntax', ...
        'Bieu thuc khong hop le tai vi tri %d.', tok.pos);
end
end

function tf = isOp(tok, ops)
tf = strcmp(tok.type, 'op') && any(strcmp(tok.value, ops));
end

function tf = isAllowedFunction(name)
allowed = {'sin', 'cos', 'tan', 'asin', 'acos', 'atan', ...
    'exp', 'log', 'log10', 'sqrt', 'abs', ...
    'sinh', 'cosh', 'tanh'};
tf = any(strcmp(name, allowed));
end

function y = evaluateExpressionArray(ast, x)
if ~isnumeric(x)
    error('ParseFunctionExpression:InvalidInput', 'Gia tri x phai la so.');
end
y = arrayfun(@(xi) evaluateExpressionNode(ast, double(xi)), x);
end

function y = evaluateExpressionNode(node, x)
switch node.type
    case 'num'
        y = node.value;
    case 'var'
        y = x;
    case 'const'
        y = node.value;
    case 'unary'
        value = evaluateExpressionNode(node.arg, x);
        if strcmp(node.op, '-')
            y = -value;
        else
            y = value;
        end
    case 'bin'
        left = evaluateExpressionNode(node.left, x);
        right = evaluateExpressionNode(node.right, x);
        switch node.op
            case '+'
                y = left + right;
            case '-'
                y = left - right;
            case {'*', '.*'}
                y = left * right;
            case {'/', './'}
                y = left / right;
            case {'^', '.^'}
                y = left ^ right;
            otherwise
                error('ParseFunctionExpression:InvalidSyntax', 'Toan tu khong hop le.');
        end
    case 'call'
        value = evaluateExpressionNode(node.arg, x);
        switch node.name
            case 'sin'
                y = sin(value);
            case 'cos'
                y = cos(value);
            case 'tan'
                y = tan(value);
            case 'asin'
                y = asin(value);
            case 'acos'
                y = acos(value);
            case 'atan'
                y = atan(value);
            case 'exp'
                y = exp(value);
            case 'log'
                y = log(value);
            case 'log10'
                y = log10(value);
            case 'sqrt'
                y = sqrt(value);
            case 'abs'
                y = abs(value);
            case 'sinh'
                y = sinh(value);
            case 'cosh'
                y = cosh(value);
            case 'tanh'
                y = tanh(value);
            otherwise
                error('ParseFunctionExpression:UnknownIdentifier', 'Ham khong duoc phep.');
        end
    otherwise
        error('ParseFunctionExpression:InvalidSyntax', 'Bieu thuc khong hop le.');
end
end
