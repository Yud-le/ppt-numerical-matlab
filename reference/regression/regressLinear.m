function result = regressLinear(x, y)
% Hồi quy tuyến tính y = a0 + a1*x.
% Dựa trên mã ôn thi của trưởng nhóm; trả thêm R^2.
x = double(x(:));
y = double(y(:));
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
