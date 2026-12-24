function result = regressPower(x, y)
% Hồi quy hàm mũ y = a*x^b bằng phép biến đổi log10.
[x, y] = validateInputs(x, y);
if any(x <= 0) || any(y <= 0)
    error('RegressPower:InvalidData', ...
        'Hồi quy hàm mũ cần x > 0 và y > 0 để lấy logarit.');
end
n = numel(x);
lx = log10(x);
ly = log10(y);
b = (n * sum(lx .* ly) - sum(lx) * sum(ly)) / ...
    (n * sum(lx .^ 2) - sum(lx)^2);
A0 = mean(ly) - b * mean(lx);
a = 10^A0;
yhat = a * x.^b;
if max(y) == min(y)
    r2 = NaN;
    r2Transform = NaN;
else
    r2 = 1 - sum((y - yhat).^2) / sum((y - mean(y)).^2);
    r2Transform = 1 - sum((ly - (A0 + b * lx)).^2) / sum((ly - mean(ly)).^2);
end

result = struct();
result.a = a;
result.b = b;
result.r2 = r2;
result.r2Transform = r2Transform;
result.method = 'power';
end

function [x, y] = validateInputs(x, y)
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
    error('RegressPower:InvalidData', 'x va y phai la cac vector so.');
end
x = double(x(:).');
y = double(y(:).');
if isempty(x) || numel(x) ~= numel(y)
    error('RegressPower:SizeMismatch', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('RegressPower:NotEnoughPoints', 'Can it nhat 2 diem du lieu.');
end
if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('RegressPower:NonFinite', 'x va y phai gom cac so thuc huu han.');
end
if sum((x - mean(x)).^2) <= 0
    error('RegressPower:ConstantX', 'Du lieu x phai co it nhat hai gia tri khac nhau.');
end
end
