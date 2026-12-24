function result = regressLinear(x, y)
% Hồi quy tuyến tính y = a0 + a1*x.
[x, y] = validateInputs(x, y);
n = numel(x);
a1 = (n * sum(x .* y) - sum(x) * sum(y)) / ...
    (n * sum(x .^ 2) - sum(x)^2);
a0 = mean(y) - a1 * mean(x);
yhat = a0 + a1 * x;
if max(y) == min(y)
    r2 = NaN;
else
    r2 = 1 - sum((y - yhat).^2) / sum((y - mean(y)).^2);
end

result = struct();
result.a0 = a0;
result.a1 = a1;
result.r2 = r2;
result.method = 'linear';
end

function [x, y] = validateInputs(x, y)
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
    error('RegressLinear:InvalidData', 'x va y phai la cac vector so.');
end
x = double(x(:).');
y = double(y(:).');
if isempty(x) || numel(x) ~= numel(y)
    error('RegressLinear:SizeMismatch', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('RegressLinear:NotEnoughPoints', 'Can it nhat 2 diem du lieu.');
end
if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('RegressLinear:NonFinite', 'x va y phai gom cac so thuc huu han.');
end
if sum((x - mean(x)).^2) <= 0
    error('RegressLinear:ConstantX', 'Du lieu x phai co it nhat hai gia tri khac nhau.');
end
end
