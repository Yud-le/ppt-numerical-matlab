function result = interpolateNewton(x, y, xq)
% Nội suy Newton bằng tỉ sai phân.
if numel(x) ~= numel(y)
    error('InterpolateNewton:SizeMismatch', ...
        'x và y phải có cùng số phần tử.');
end
if isempty(x) || isempty(y)
    error('InterpolateNewton:EmptyInput', ...
        'x và y không được rỗng.');
end
x = double(x(:).');
y = double(y(:).');
xq = double(xq);
if any(isnan(x)) || numel(unique(x)) ~= numel(x)
    error('InterpolateNewton:DuplicateNodes', ...
        'Các nút x không được trùng nhau hoặc chứa NaN.');
end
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
