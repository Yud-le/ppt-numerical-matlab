function result = interpolateLagrange(x, y, xq)
% Lagrange interpolation with expanded polynomial coefficients (no symbolic toolbox).
[x, y, xq] = validateInputs(x, y, xq);
n = numel(x);

p = zeros(1, n);
for i = 1:n
    others = x([1:i-1, i+1:n]);
    basis = poly(others);
    denom = prod(x(i) - others);
    if denom == 0
        error('InterpolateLagrange:DuplicateNodes', 'Cac nut x phai doi mot khac.');
    end
    p = p + (y(i) / denom) * basis;
end

result = struct();
result.value = polyval(p, xq);
result.polyCoeffs = p;
result.polyText = formatPolynomial(p, 'x');
result.method = 'Lagrange';
end

function [x, y, xq] = validateInputs(x, y, xq)
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
    error('InterpolateLagrange:InvalidData', 'x va y phai la cac vector so.');
end
x = double(x(:).');
y = double(y(:).');
if isempty(x) || numel(x) ~= numel(y)
    error('InterpolateLagrange:SizeMismatch', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('InterpolateLagrange:NotEnoughNodes', 'Can it nhat 2 nut noi suy.');
end
if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('InterpolateLagrange:NonFinite', 'x va y phai gom cac so thuc huu han.');
end
if numel(unique(x)) ~= numel(x)
    error('InterpolateLagrange:DuplicateNodes', 'Cac nut x phai doi mot khac.');
end
if ~isnumeric(xq) || ~isreal(xq) || isempty(xq) || any(~isfinite(xq(:)))
    error('InterpolateLagrange:InvalidQuery', 'Gia tri can noi suy phai la so thuc huu han.');
end
xq = double(xq);
end
