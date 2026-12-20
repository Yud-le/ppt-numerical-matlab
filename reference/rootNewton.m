function [root, iterations, converged] = rootNewton(f, x0, tol, maxIter)
% Find a root by the Newton tangent method with a central-difference derivative.
if nargin < 4 || isempty(maxIter)
    maxIter = 100;
end
if ~isa(f, 'function_handle')
    error('RootNewton:InvalidFunction', 'Tham so f phai la function handle.');
end
if ~isnumeric(x0) || ~isscalar(x0) || ~isreal(x0) || ~isfinite(x0)
    error('RootNewton:InvalidStart', 'Diem bat dau x0 phai la so thuc huu han.');
end
if ~isnumeric(tol) || ~isscalar(tol) || ~isreal(tol) || ~isfinite(tol) || ~(tol > 0)
    error('RootNewton:InvalidTolerance', 'Sai so tol phai la so duong huu han.');
end
if ~isnumeric(maxIter) || ~isscalar(maxIter) || ~isreal(maxIter)
    error('RootNewton:InvalidMaxIter', 'maxIter phai la so nguyen duong.');
end
maxIter = double(maxIter);
if ~isfinite(maxIter) || maxIter < 1 || maxIter ~= fix(maxIter)
    error('RootNewton:InvalidMaxIter', 'maxIter phai la so nguyen duong.');
end
x0 = double(x0);
tol = double(tol);
maxIter = double(maxIter);

x = x0;
root = x;
iterations = 0;
converged = false;

for k = 1:maxIter
    fx = evaluateScalar(f, x);
    if fx == 0
        root = x;
        converged = true;
        return;
    end
    h = 1e-6 * max(1, abs(x));
    fPlus = evaluateScalar(f, x + h);
    fMinus = evaluateScalar(f, x - h);
    df = (fPlus - fMinus) / (2 * h);
    valueScale = max([abs(fx), abs(fPlus), abs(fMinus)]);
    derivativeFloor = 8 * eps(valueScale) / (2 * h);
    if ~isfinite(df) || ~isreal(df) || df == 0 || abs(df) <= derivativeFloor
        error('RootNewton:ZeroDerivative', ...
            'Dao ham xap xi bang 0 tai x = %.10g.', x);
    end
    step = fx / df;
    x1 = x - step;
    if ~isnumeric(x1) || ~isscalar(x1) || ~isreal(x1) || ~isfinite(x1)
        error('RootNewton:InvalidStep', 'Buoc Newton khong cho gia tri hop le.');
    end
    iterations = k;
    root = x1;
    if abs(step) <= tol
        converged = true;
        return;
    end
    x = x1;
end
end

function value = evaluateScalar(f, x)
value = f(x);
if ~isnumeric(value) || ~isscalar(value) || ~isreal(value) || ~isfinite(value)
    error('RootNewton:InvalidFunctionValue', ...
        'Ham so phai cho gia tri thuc huu han tai moi diem tinh.');
end
value = double(value);
end
