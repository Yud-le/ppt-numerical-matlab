function integralValue = integrateSimpson13(f, a, b, N)
% Composite Simpson 1/3 rule on [a, b] with even N subintervals.
validateCommon(f, a, b, N);
a = double(a);
b = double(b);
N = double(N);
if mod(N, 2) ~= 0
    error('IntegrateSimpson13:InvalidN', 'Simpson 1/3 can N la so chan.');
end
h = (b - a) / N;
nodes = linspace(a, b, N + 1);
vals = evaluateVector(f, nodes);
oddSum = sum(vals(2:2:N));
evenSum = sum(vals(3:2:N-1));
integralValue = (h / 3) * (vals(1) + vals(end) + 4 * oddSum + 2 * evenSum);
if ~isfinite(integralValue)
    error('IntegrateSimpson13:InvalidResult', 'Ket qua tich phan khong huu han.');
end
end

function validateCommon(f, a, b, N)
if ~isa(f, 'function_handle')
    error('IntegrateSimpson13:InvalidFunction', 'Tham so f phai la function handle.');
end
if ~isnumeric(a) || ~isscalar(a) || ~isreal(a) || ~isfinite(a) || ...
        ~isnumeric(b) || ~isscalar(b) || ~isreal(b) || ~isfinite(b)
    error('IntegrateSimpson13:InvalidInterval', 'a va b phai la so thuc huu han.');
end
if ~(a < b)
    error('IntegrateSimpson13:InvalidInterval', 'Can co a < b.');
end
if ~isnumeric(N) || ~isscalar(N) || ~isreal(N) || ~isfinite(N)
    error('IntegrateSimpson13:InvalidN', 'N phai la so nguyen duong.');
end
N = double(N);
if N < 1 || N ~= fix(N)
    error('IntegrateSimpson13:InvalidN', 'N phai la so nguyen duong.');
end
if N < 2
    error('IntegrateSimpson13:InvalidN', 'Simpson 1/3 can N la so chan lon hon hoac bang 2.');
end
end

function vals = evaluateVector(f, x)
try
    vals = f(x);
catch err
    error('IntegrateSimpson13:FunctionEvaluation', ...
        'Khong danh gia duoc ham so: %s', err.message);
end
if ~isnumeric(vals) || ~isreal(vals)
    error('IntegrateSimpson13:InvalidFunctionValue', ...
        'Ham so phai tra ve cac gia tri thuc.');
end
if isscalar(vals)
    vals = repmat(double(vals), size(x));
elseif numel(vals) ~= numel(x)
    error('IntegrateSimpson13:InvalidFunctionValue', ...
        'Ham so phai tra ve dung so gia tri tai cac diem chia.');
end
vals = double(vals(:).');
if any(~isfinite(vals))
    error('IntegrateSimpson13:InvalidFunctionValue', ...
        'Ham so phai cho gia tri huu han tai moi diem chia.');
end
end
