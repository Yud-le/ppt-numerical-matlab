function result = differentiateData(x, y, method, xq)
% Differentiate tabulated data with forward, backward, or central differences.
if nargin < 3
    error('DifferentiateData:MissingInput', 'Can nhap x, y va phuong phap.');
end
method = normalizeMethod(method);
[x, y] = validateData(x, y);

dx = diff(x);
if any(dx <= 0)
    error('DifferentiateData:NotIncreasing', ...
        'Du lieu x phai tang dan nghiem ngat (khong trung nhau).');
end
localScale = max(abs(x(1:end-1)), abs(x(2:end)));
spacingTol = 64 * eps(localScale);
if any(dx <= spacingTol)
    error('DifferentiateData:TooCloseNodes', ...
        'Khoang cach giua cac nut x qua nho so voi do chinh xac cua du lieu.');
end

hasQuery = nargin >= 4 && ~isempty(xq);
if ~hasQuery
    n = numel(x);
    switch method
        case 'forward'
            idx = 1:n-1;
        case 'backward'
            idx = 2:n;
        case 'central'
            if n < 3
                error('DifferentiateData:NotEnoughNodes', ...
                    'Can it nhat 3 nut de xap xi trung tam.');
            end
            idx = 2:n-1;
    end
    d = zeros(1, numel(idx));
    hLeft = zeros(1, numel(idx));
    hRight = zeros(1, numel(idx));
    for k = 1:numel(idx)
        [d(k), hLeft(k), hRight(k)] = derivativeAtIndex(x, y, idx(k), method);
    end
    result = struct('derivative', d, 'x', x(idx), ...
        'hLeft', hLeft, 'hRight', hRight, 'method', method);
    return;
end

if ~isnumeric(xq) || ~isscalar(xq) || ~isreal(xq) || ~isfinite(xq)
    error('DifferentiateData:InvalidQuery', ...
        'Gia tri can tinh dao ham phai la mot so thuc huu han.');
end
xq = double(xq);
[~, i] = min(abs(x - xq));
nodeScale = abs(x(i));
if nodeScale == 0
    queryTol = 0;
else
    queryTol = 16 * eps(nodeScale);
end
if abs(x(i) - xq) > queryTol
    error('DifferentiateData:QueryNotNode', ...
        'Gia tri can tinh dao ham phai trung voi mot nut trong du lieu x.');
end

[d, hLeft, hRight] = derivativeAtIndex(x, y, i, method);
result = struct('derivative', d, 'x', x(i), ...
    'hLeft', hLeft, 'hRight', hRight, 'method', method);
end

function method = normalizeMethod(method)
if isstring(method) && isscalar(method)
    method = char(method);
end
if ~ischar(method)
    error('DifferentiateData:InvalidMethod', ...
        'Phuong phap phai la forward, backward hoac central.');
end
method = lower(strtrim(method));
if ~any(strcmp(method, {'forward', 'backward', 'central'}))
    error('DifferentiateData:InvalidMethod', ...
        'Phuong phap phai la forward, backward hoac central.');
end
end

function [x, y] = validateData(x, y)
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
    error('DifferentiateData:InvalidData', 'x va y phai la cac vector so.');
end
x = double(x(:).');
y = double(y(:).');
if isempty(x) || numel(x) ~= numel(y)
    error('DifferentiateData:SizeMismatch', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('DifferentiateData:NotEnoughNodes', 'Can it nhat 2 nut du lieu.');
end
if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('DifferentiateData:NonFinite', 'x va y phai gom cac so thuc huu han.');
end
end

function [d, hLeft, hRight] = derivativeAtIndex(x, y, i, method)
n = numel(x);
hLeft = NaN;
hRight = NaN;
if i > 1
    hLeft = x(i) - x(i - 1);
end
if i < n
    hRight = x(i + 1) - x(i);
end

switch method
    case 'forward'
        if i >= n
            error('DifferentiateData:NoForwardNeighbor', ...
                'Khong co nut ben phai de xap xi tien tai x = %.10g.', x(i));
        end
        d = (y(i + 1) - y(i)) / hRight;
    case 'backward'
        if i <= 1
            error('DifferentiateData:NoBackwardNeighbor', ...
                'Khong co nut ben trai de xap xi lui tai x = %.10g.', x(i));
        end
        d = (y(i) - y(i - 1)) / hLeft;
    case 'central'
        if i <= 1 || i >= n
            error('DifferentiateData:NoCentralNeighbors', ...
                'Can ca hai nut ben canh de xap xi trung tam tai x = %.10g.', x(i));
        end
        d = -(hRight / (hLeft * (hLeft + hRight))) * y(i - 1) ...
            + ((hRight - hLeft) / (hLeft * hRight)) * y(i) ...
            + (hLeft / (hRight * (hLeft + hRight))) * y(i + 1);
end
end
