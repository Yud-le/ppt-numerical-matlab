function result = interpolateNewton(x, y, xq)
% Newton interpolation with expanded polynomial coefficients (no symbolic toolbox).
[x, y, xq] = validateInputs(x, y, xq);
n = numel(x);

d = y;
for j = 2:n
    for i = n:-1:j
        denom = x(i) - x(i - j + 1);
        if denom == 0
            error('InterpolateNewton:DuplicateNodes', 'Cac nut x phai doi mot khac.');
        end
        d(i) = (d(i) - d(i - 1)) / denom;
    end
end

p = d(n);
for k = n-1:-1:1
    p = conv(p, [1, -x(k)]);
    p(end) = p(end) + d(k);
end

result = struct();
result.value = polyval(p, xq);
result.dividedDifferences = d;
result.polyCoeffs = p;
result.polyText = formatPolynomial(p, 'x');
result.method = 'Newton';
end

function [x, y, xq] = validateInputs(x, y, xq)
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
    error('InterpolateNewton:InvalidData', 'x va y phai la cac vector so.');
end
x = double(x(:).');
y = double(y(:).');
if isempty(x) || numel(x) ~= numel(y)
    error('InterpolateNewton:SizeMismatch', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('InterpolateNewton:NotEnoughNodes', 'Can it nhat 2 nut noi suy.');
end
if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('InterpolateNewton:NonFinite', 'x va y phai gom cac so thuc huu han.');
end
if numel(unique(x)) ~= numel(x)
    error('InterpolateNewton:DuplicateNodes', 'Cac nut x phai doi mot khac.');
end
if ~isnumeric(xq) || ~isreal(xq) || isempty(xq) || any(~isfinite(xq(:)))
    error('InterpolateNewton:InvalidQuery', 'Gia tri can noi suy phai la so thuc huu han.');
end
xq = double(xq);
end
