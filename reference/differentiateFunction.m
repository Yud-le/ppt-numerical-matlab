function result = differentiateFunction(f, x0, h, method)
% Differentiate a scalar function at x0 with step h.
if nargin < 4
    error('DifferentiateFunction:MissingInput', 'Can nhap f, x0, h va phuong phap.');
end
if ~isa(f, 'function_handle')
    error('DifferentiateFunction:InvalidFunction', 'Tham so f phai la function handle.');
end
if ~isnumeric(x0) || ~isscalar(x0) || ~isreal(x0) || ~isfinite(x0)
    error('DifferentiateFunction:InvalidPoint', 'x0 phai la so thuc huu han.');
end
if ~isnumeric(h) || ~isscalar(h) || ~isreal(h) || ~isfinite(h) || ~(h > 0)
    error('DifferentiateFunction:InvalidStep', 'Buoc h phai la so duong huu han.');
end
if isstring(method) && isscalar(method)
    method = char(method);
end
if ~ischar(method)
    error('DifferentiateFunction:InvalidMethod', ...
        'Phuong phap phai la forward, backward hoac central.');
end
method = lower(strtrim(method));
if ~any(strcmp(method, {'forward', 'backward', 'central'}))
    error('DifferentiateFunction:InvalidMethod', ...
        'Phuong phap phai la forward, backward hoac central.');
end
x0 = double(x0);
h = double(h);

if x0 + h == x0
    error('DifferentiateFunction:StepTooSmall', 'Buoc h qua nho so voi x0.');
end
if (strcmp(method, 'backward') || strcmp(method, 'central')) && x0 - h == x0
    error('DifferentiateFunction:StepTooSmall', 'Buoc h qua nho so voi x0.');
end

fx0 = evaluateScalar(f, x0);
switch method
    case 'forward'
        fPlus = evaluateScalar(f, x0 + h);
        d = (fPlus - fx0) / h;
    case 'backward'
        fMinus = evaluateScalar(f, x0 - h);
        d = (fx0 - fMinus) / h;
    case 'central'
        fPlus = evaluateScalar(f, x0 + h);
        fMinus = evaluateScalar(f, x0 - h);
        d = (fPlus - fMinus) / (2 * h);
end

if ~isnumeric(d) || ~isscalar(d) || ~isreal(d) || ~isfinite(d)
    error('DifferentiateFunction:InvalidResult', ...
        'Dao ham xap xi khong phai la so thuc huu han.');
end
result = struct('derivative', d, 'x0', x0, 'h', h, 'method', method);
end

function value = evaluateScalar(f, x)
value = f(x);
if ~isnumeric(value) || ~isscalar(value) || ~isreal(value) || ~isfinite(value)
    error('DifferentiateFunction:InvalidFunctionValue', ...
        'Ham so phai cho gia tri thuc huu han tai diem tinh.');
end
value = double(value);
end
