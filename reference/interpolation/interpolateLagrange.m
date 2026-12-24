function result = interpolateLagrange(x, y, xq)
% Nội suy Lagrange.
if numel(x) ~= numel(y)
    error('InterpolateLagrange:SizeMismatch', ...
        'x và y phải có cùng số phần tử.');
end
if isempty(x) || isempty(y)
    error('InterpolateLagrange:EmptyInput', ...
        'x và y không được rỗng.');
end
x = double(x(:).');
y = double(y(:).');
xq = double(xq);
if any(isnan(x)) || numel(unique(x)) ~= numel(x)
    error('InterpolateLagrange:DuplicateNodes', ...
        'Các nút x không được trùng nhau hoặc chứa NaN.');
end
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
