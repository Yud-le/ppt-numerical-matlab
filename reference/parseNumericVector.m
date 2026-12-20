function values = parseNumericVector(text)
% Parse a numeric vector from text without evaluating MATLAB code.
if isstring(text) && isscalar(text)
    text = char(text);
end
if ~ischar(text)
    error('ParseNumericVector:InvalidType', 'Du lieu phai la chuoi so.');
end

s = strtrim(text);
if isempty(s)
    error('ParseNumericVector:Empty', 'Du lieu so dang rong.');
end

if s(1) == '['
    if s(end) ~= ']'
        error('ParseNumericVector:UnbalancedBracket', 'Thieu dau dong ngoac vuong ].');
    end
    s = strtrim(s(2:end-1));
elseif s(end) == ']'
    error('ParseNumericVector:UnbalancedBracket', 'Thieu dau mo ngoac vuong [.');
end

if isempty(s)
    error('ParseNumericVector:Empty', 'Du lieu so dang rong.');
end
if any(s == '[') || any(s == ']')
    error('ParseNumericVector:InvalidToken', 'Chi cho phep mot cap ngoac vuong ngoai cung.');
end

tokens = regexp(s, '[\s,;]+', 'split');
pattern = '^[+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?$';
values = zeros(1, numel(tokens));
count = 0;

for k = 1:numel(tokens)
    tok = tokens{k};
    if isempty(tok)
        continue;
    end
    if isempty(regexp(tok, pattern, 'once'))
        error('ParseNumericVector:InvalidToken', 'Gia tri so khong hop le: %s', tok);
    end
    value = str2double(tok);
    if ~isfinite(value) || ~isreal(value)
        error('ParseNumericVector:NonFinite', 'Gia tri so phai huu han: %s', tok);
    end
    count = count + 1;
    values(count) = value;
end

values = values(1:count);
if isempty(values)
    error('ParseNumericVector:Empty', 'Du lieu so dang rong.');
end
end
