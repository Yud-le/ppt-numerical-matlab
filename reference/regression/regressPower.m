function result = regressPower(x, y)
% Hồi quy hàm mũ y = a*x^b bằng phép biến đổi log10.
% Dựa trên mã ôn thi của trưởng nhóm; thêm R^2 và chặn dữ liệu không dương.
if any(x(:) <= 0) || any(y(:) <= 0)
    error('RegressPower:InvalidData', ...
        'Hồi quy hàm mũ cần x > 0 và y > 0 để lấy logarit.');
end
x = double(x(:));
y = double(y(:));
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
