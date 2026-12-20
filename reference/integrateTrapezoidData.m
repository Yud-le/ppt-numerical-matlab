function integralValue = integrateTrapezoidData(x, y)
% Trapezoid integration for arbitrary increasing x nodes and y values.
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
    error('IntegrateTrapezoidData:InvalidData', 'x va y phai la cac vector so.');
end
x = double(x(:).');
y = double(y(:).');
if isempty(x) || numel(x) ~= numel(y)
    error('IntegrateTrapezoidData:SizeMismatch', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('IntegrateTrapezoidData:NotEnoughNodes', 'Can it nhat 2 nut du lieu.');
end
if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('IntegrateTrapezoidData:NonFinite', 'x va y phai gom cac so thuc huu han.');
end
dx = diff(x);
if any(dx <= 0)
    error('IntegrateTrapezoidData:NotIncreasing', ...
        'Du lieu x phai tang dan nghiem ngat (khong trung nhau).');
end
integralValue = sum(dx .* (y(1:end-1) + y(2:end)) / 2);
if ~isfinite(integralValue)
    error('IntegrateTrapezoidData:InvalidResult', 'Ket qua tich phan khong huu han.');
end
end
