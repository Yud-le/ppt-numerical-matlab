function result = regressExponential(x, y)
% Least-squares fit of y = a*exp(b*x) using the log transform of y.
[x, y] = validateInputs(x, y);
ly = log(y);
xm = mean(x);
lym = mean(ly);
Sxx = sum((x - xm).^2);
if Sxx <= 0
    error('RegressExponential:ConstantX', 'Du lieu x phai co it nhat hai gia tri khac nhau.');
end
Sxy = sum((x - xm) .* (ly - lym));
b = Sxy / Sxx;
A0 = lym - b * xm;
a = exp(A0);
if ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a <= 0
    error('RegressExponential:InvalidFit', 'Khong tinh duoc tham so hoi quy mu e hop le.');
end
yhat = a * exp(b * x);
if any(~isfinite(yhat)) || ~isreal(yhat)
    error('RegressExponential:FitOverflow', 'Duong hoi quy mu e khong huu han tren mien du lieu.');
end

result = struct();
result.a = a;
result.b = b;
result.r2 = computeR2(y, yhat);
result.r2Transform = computeR2(ly, A0 + b * x);
result.method = 'exponential';
end

function [x, y] = validateInputs(x, y)
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
    error('RegressExponential:InvalidData', 'x va y phai la cac vector so.');
end
x = double(x(:).');
y = double(y(:).');
if isempty(x) || numel(x) ~= numel(y)
    error('RegressExponential:SizeMismatch', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('RegressExponential:NotEnoughPoints', 'Can it nhat 2 diem du lieu.');
end
if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('RegressExponential:NonFinite', 'x va y phai gom cac so thuc huu han.');
end
if any(y <= 0)
    error('RegressExponential:NonPositiveData', ...
        'Hoi quy mu e can y > 0 de lay logarit.');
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
