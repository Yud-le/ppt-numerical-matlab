function result = regressPower(x, y)
% Least-squares fit of y = a*x^b using the log-log transform.
[x, y] = validateInputs(x, y);
lx = log(x);
ly = log(y);
lxm = mean(lx);
lym = mean(ly);
Sxx = sum((lx - lxm).^2);
if Sxx <= 0
    error('RegressPower:ConstantX', 'Du lieu x phai co it nhat hai gia tri khac nhau.');
end
Sxy = sum((lx - lxm) .* (ly - lym));
b = Sxy / Sxx;
A0 = lym - b * lxm;
a = exp(A0);
if ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a <= 0
    error('RegressPower:InvalidFit', 'Khong tinh duoc tham so hoi quy ham mu hop le.');
end
yhat = a * x.^b;
if any(~isfinite(yhat)) || ~isreal(yhat)
    error('RegressPower:FitOverflow', 'Duong hoi quy ham mu khong huu han tren mien du lieu.');
end

result = struct();
result.a = a;
result.b = b;
result.r2 = computeR2(y, yhat);
result.r2Transform = computeR2(ly, A0 + b * lx);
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
if any(x <= 0) || any(y <= 0)
    error('RegressPower:NonPositiveData', ...
        'Hoi quy ham mu can x > 0 va y > 0 de lay logarit.');
end
end

function r2 = computeR2(obs, fit)
if max(obs) == min(obs)
    r2 = NaN;
    return;
end
ssTot = sum((obs - mean(obs)).^2);
ssRes = sum((obs - fit).^2);
r2 = 1 - ssRes / ssTot;
end
