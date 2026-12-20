function result = regressLinear(x, y)
% Least-squares fit of y = a0 + a1*x.
[x, y] = validateInputs(x, y);
xm = mean(x);
ym = mean(y);
Sxx = sum((x - xm).^2);
if Sxx <= 0
    error('RegressLinear:ConstantX', 'Du lieu x phai co it nhat hai gia tri khac nhau.');
end
Sxy = sum((x - xm) .* (y - ym));
a1 = Sxy / Sxx;
a0 = ym - a1 * xm;
yhat = a0 + a1 * x;
r2 = computeR2(y, yhat);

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
