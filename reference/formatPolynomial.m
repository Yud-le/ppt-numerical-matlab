function text = formatPolynomial(coeffs, varName)
% Format descending polynomial coefficients without Symbolic Math Toolbox.
if nargin < 2 || isempty(varName)
    varName = 'x';
end
if ~ischar(varName) || isempty(varName)
    error('FormatPolynomial:InvalidVariable', 'Ten bien phai la chuoi.');
end
if ~isnumeric(coeffs) || isempty(coeffs) || ~isvector(coeffs) || ...
        ~isreal(coeffs) || any(~isfinite(coeffs))
    error('FormatPolynomial:InvalidCoefficients', 'He so da thuc khong hop le.');
end

coeffs = double(coeffs(:).');
scale = max(abs(coeffs));
if scale == 0
    text = '0';
    return;
end
tol = 64 * eps(scale);
coeffs(abs(coeffs) < tol) = 0;
first = find(coeffs ~= 0, 1, 'first');
if isempty(first)
    text = '0';
    return;
end
coeffs = coeffs(first:end);
n = numel(coeffs);
parts = cell(1, n);
count = 0;

for k = 1:n
    c = coeffs(k);
    p = n - k;
    if c == 0
        continue;
    end
    [numStr, absVal] = formatCoefficient(abs(c));
    if p == 0
        term = numStr;
    elseif p == 1
        if absVal == 1
            term = varName;
        else
            term = sprintf('%s*%s', numStr, varName);
        end
    else
        if absVal == 1
            term = sprintf('%s^%d', varName, p);
        else
            term = sprintf('%s*%s^%d', numStr, varName, p);
        end
    end
    count = count + 1;
    if count == 1
        if c < 0
            term = ['-' term];
        end
    else
        if c < 0
            term = [' - ' term];
        else
            term = [' + ' term];
        end
    end
    parts{count} = term;
end

text = [parts{1:count}];
end

function [s, val] = formatCoefficient(v)
if abs(v - round(v)) <= 64 * eps(v)
    val = round(v);
    s = sprintf('%.0f', val);
else
    val = v;
    s = sprintf('%.6g', v);
end
end
