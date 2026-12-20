function integralValue = integrateTrapezoidFunction(f, a, b, N)
% Composite trapezoid rule for a function on [a, b] with N subintervals.
validateCommon(f, a, b, N);
a = double(a);
b = double(b);
N = double(N);
h = (b - a) / N;
nodes = linspace(a, b, N + 1);
vals = evaluateVector(f, nodes);
integralValue = h * (0.5 * vals(1) + sum(vals(2:end-1)) + 0.5 * vals(end));
if ~isfinite(integralValue)
    error('IntegrateTrapezoidFunction:InvalidResult', 'Ket qua tich phan khong huu han.');
end
end

function validateCommon(f, a, b, N)
if ~isa(f, 'function_handle')
    error('IntegrateTrapezoidFunction:InvalidFunction', 'Tham so f phai la function handle.');
end
if ~isnumeric(a) || ~isscalar(a) || ~isreal(a) || ~isfinite(a) || ...
        ~isnumeric(b) || ~isscalar(b) || ~isreal(b) || ~isfinite(b)
    error('IntegrateTrapezoidFunction:InvalidInterval', 'a va b phai la so thuc huu han.');
end
if ~(a < b)
    error('IntegrateTrapezoidFunction:InvalidInterval', 'Can co a < b.');
end
if ~isnumeric(N) || ~isscalar(N) || ~isreal(N) || ~isfinite(N)
    error('IntegrateTrapezoidFunction:InvalidN', 'N phai la so nguyen duong.');
end
N = double(N);
if N < 1 || N ~= fix(N)
    error('IntegrateTrapezoidFunction:InvalidN', 'N phai la so nguyen duong.');
end
end

function vals = evaluateVector(f, x)
try
    vals = f(x);
catch err
    error('IntegrateTrapezoidFunction:FunctionEvaluation', ...
        'Khong danh gia duoc ham so: %s', err.message);
end
if ~isnumeric(vals) || ~isreal(vals)
    error('IntegrateTrapezoidFunction:InvalidFunctionValue', ...
        'Ham so phai tra ve cac gia tri thuc.');
end
if isscalar(vals)
    vals = repmat(double(vals), size(x));
elseif numel(vals) ~= numel(x)
    error('IntegrateTrapezoidFunction:InvalidFunctionValue', ...
        'Ham so phai tra ve dung so gia tri tai cac diem chia.');
end
vals = double(vals(:).');
if any(~isfinite(vals))
    error('IntegrateTrapezoidFunction:InvalidFunctionValue', ...
        'Ham so phai cho gia tri huu han tai moi diem chia.');
end
end
