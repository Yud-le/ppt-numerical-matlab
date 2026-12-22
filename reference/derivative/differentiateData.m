function result = differentiateData(x, y, method, xq, order)
% Dao ham du lieu x,y bang sai phan tien, lui hoac trung tam.
% order = 'O(h)' (mac dinh) hoac 'O(h²)'; xap xi trung tam luon la O(h²).
if nargin < 3
    error('DifferentiateData:MissingInput', 'Can nhap x, y va phuong phap.');
end
method = normalizeMethod(method);
if nargin < 5 || isempty(order)
    order = 'O(h)';
end
order = normalizeOrder(order);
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
            if strcmp(order, 'O(h²)')
                if n < 3
                    error('DifferentiateData:NotEnoughNodes', ...
                        'Can it nhat 3 nut de xap xi tien bac 2.');
                end
                idx = 1:n-2;
            else
                idx = 1:n-1;
            end
        case 'backward'
            if strcmp(order, 'O(h²)')
                if n < 3
                    error('DifferentiateData:NotEnoughNodes', ...
                        'Can it nhat 3 nut de xap xi lui bac 2.');
                end
                idx = 3:n;
            else
                idx = 2:n;
            end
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
        [d(k), hLeft(k), hRight(k)] = derivativeAtIndex(x, y, idx(k), method, order);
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

[d, hLeft, hRight] = derivativeAtIndex(x, y, i, method, order);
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

function order = normalizeOrder(order)
if isstring(order) && isscalar(order)
    order = char(order);
end
if ischar(order)
    order = strtrim(order);
end
if ~ischar(order) || ~any(strcmp(order, {'O(h)', 'O(h²)'}))
    error('DifferentiateData:InvalidOrder', ...
        'Gia tri sai so phai la ''O(h)'' hoac ''O(h²)''.');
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

function [d, hLeft, hRight] = derivativeAtIndex(x, y, i, method, order)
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
        if strcmp(order, 'O(h²)')
            if i + 2 > n
                error('DifferentiateData:NoForwardNeighbor', ...
                    'Khong du nut ben phai de xap xi tien bac 2 tai x = %.10g.', x(i));
            end
            h1 = hRight;
            h2 = x(i + 2) - x(i + 1);
            d = -(2*h1 + h2) / (h1 * (h1 + h2)) * y(i) ...
                + (h1 + h2) / (h1 * h2) * y(i + 1) ...
                - h1 / (h2 * (h1 + h2)) * y(i + 2);
        else
            if i >= n
                error('DifferentiateData:NoForwardNeighbor', ...
                    'Khong co nut ben phai de xap xi tien tai x = %.10g.', x(i));
            end
            d = (y(i + 1) - y(i)) / hRight;
        end
    case 'backward'
        if strcmp(order, 'O(h²)')
            if i - 2 < 1
                error('DifferentiateData:NoBackwardNeighbor', ...
                    'Khong du nut ben trai de xap xi lui bac 2 tai x = %.10g.', x(i));
            end
            h1 = x(i - 1) - x(i - 2);
            h2 = hLeft;
            d = h2 / (h1 * (h1 + h2)) * y(i - 2) ...
                - (h1 + h2) / (h1 * h2) * y(i - 1) ...
                + (h1 + 2*h2) / (h2 * (h1 + h2)) * y(i);
        else
            if i <= 1
                error('DifferentiateData:NoBackwardNeighbor', ...
                    'Khong co nut ben trai de xap xi lui tai x = %.10g.', x(i));
            end
            d = (y(i) - y(i - 1)) / hLeft;
        end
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
