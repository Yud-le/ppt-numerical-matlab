function result = interpolateNewton(x, y, xq)
% Nội suy Newton bằng tỉ sai phân.
% Dựa trên mã ôn thi của trưởng nhóm; trả thêm hệ số đa thức và chuỗi hiển thị.
x = double(x(:).');
y = double(y(:).');
xq = double(xq);
n = numel(x);
d = y;
for i = 1:n
    for j = 1:i-1
        d(i) = (d(j) - d(i)) / (x(j) - x(i));
    end
end

value = d(n);
for i = n-1:-1:1
    value = value .* (xq - x(i)) + d(i);
end

p = d(n);
for k = n-1:-1:1
    p = conv(p, [1, -x(k)]);
    p(end) = p(end) + d(k);
end

result = struct();
result.value = value;
result.dividedDifferences = d;
result.polyCoeffs = p;
result.polyText = formatPolynomial(p, 'x');
result.method = 'Newton';
end
