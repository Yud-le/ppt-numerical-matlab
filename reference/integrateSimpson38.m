function integralValue = integrateSimpson38(f, a, b, N)
% Composite Simpson 3/8 rule on [a, b] with N a multiple of 3.
validateCommon(f, a, b, N);
a = double(a);
b = double(b);
N = double(N);
if mod(N, 3) ~= 0
    error('IntegrateSimpson38:InvalidN', 'Simpson 3/8 can N chia het cho 3.');
end
h = (b - a) / N;
nodes = linspace(a, b, N + 1);
vals = evaluateVector(f, nodes);
s = vals(1) + vals(end);
for i = 1:N-1
    if mod(i, 3) == 0
        s = s + 2 * vals(i + 1);
    else
        s = s + 3 * vals(i + 1);
    end
end
integralValue = (3 * h / 8) * s;
if ~isfinite(integralValue)
    error('IntegrateSimpson38:InvalidResult', 'Ket qua tich phan khong huu han.');
end
end

function validateCommon(f, a, b, N)
if ~isa(f, 'function_handle')
    error('IntegrateSimpson38:InvalidFunction', 'Tham so f phai la function handle.');
end
if ~isnumeric(a) || ~isscalar(a) || ~isreal(a) || ~isfinite(a) || ...
        ~isnumeric(b) || ~isscalar(b) || ~isreal(b) || ~isfinite(b)
    error('IntegrateSimpson38:InvalidInterval', 'a va b phai la so thuc huu han.');
end
if ~(a < b)
    error('IntegrateSimpson38:InvalidInterval', 'Can co a < b.');
end
if ~isnumeric(N) || ~isscalar(N) || ~isreal(N) || ~isfinite(N)
    error('IntegrateSimpson38:InvalidN', 'N phai la so nguyen duong.');
end
N = double(N);
if N < 1 || N ~= fix(N)
    error('IntegrateSimpson38:InvalidN', 'N phai la so nguyen duong.');
end
if N < 3
    error('IntegrateSimpson38:InvalidN', 'Simpson 3/8 can N la boi so cua 3 lon hon hoac bang 3.');
end
end

function vals = evaluateVector(f, x)
try
    vals = f(x);
catch err
    error('IntegrateSimpson38:FunctionEvaluation', ...
        'Khong danh gia duoc ham so: %s', err.message);
end
if ~isnumeric(vals) || ~isreal(vals)
    error('IntegrateSimpson38:InvalidFunctionValue', ...
        'Ham so phai tra ve cac gia tri thuc.');
end
if isscalar(vals)
    vals = repmat(double(vals), size(x));
elseif numel(vals) ~= numel(x)
    error('IntegrateSimpson38:InvalidFunctionValue', ...
        'Ham so phai tra ve dung so gia tri tai cac diem chia.');
end
vals = double(vals(:).');
if any(~isfinite(vals))
    error('IntegrateSimpson38:InvalidFunctionValue', ...
        'Ham so phai cho gia tri huu han tai moi diem chia.');
end
end
