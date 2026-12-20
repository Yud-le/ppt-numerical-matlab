function result = interpolateLagrange(x, y, xq)
% Nội suy Lagrange.
% Dựa trên mã ôn thi của trưởng nhóm; trả thêm hệ số đa thức và chuỗi hiển thị.
x = double(x(:).');
y = double(y(:).');
xq = double(xq);
n = numel(x);

value = zeros(size(xq));
for i = 1:n
    prodTerm = y(i) * ones(size(xq));
    for j = 1:n
        if i ~= j
            prodTerm = prodTerm .* (xq - x(j)) / (x(i) - x(j));
        end
    end
    value = value + prodTerm;
end

p = zeros(1, n);
for i = 1:n
    basis = 1;
    denom = 1;
    for j = 1:n
        if i ~= j
            basis = conv(basis, [1, -x(j)]);
            denom = denom * (x(i) - x(j));
        end
    end
    p = p + y(i) * basis / denom;
end

result = struct();
result.value = value;
result.polyCoeffs = p;
result.polyText = formatPolynomial(p, 'x');
result.method = 'Lagrange';
end
