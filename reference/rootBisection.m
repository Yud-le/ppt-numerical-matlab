function [root, iterations, converged] = rootBisection(f, a, b, tol, maxIter)
% Find a root on [a, b] by the bisection method.
if nargin < 5 || isempty(maxIter)
    maxIter = 200;
end
if ~isa(f, 'function_handle')
    error('RootBisection:InvalidFunction', 'Tham so f phai la function handle.');
end
validateScalar(a, 'RootBisection:InvalidInterval', 'a');
validateScalar(b, 'RootBisection:InvalidInterval', 'b');
if ~(a < b)
    error('RootBisection:InvalidInterval', 'Can co a < b.');
end
validateScalar(tol, 'RootBisection:InvalidTolerance', 'tol');
if ~(tol > 0)
    error('RootBisection:InvalidTolerance', 'Sai so tol phai lon hon 0.');
end
validateMaxIter(maxIter);
a = double(a);
b = double(b);
tol = double(tol);
maxIter = double(maxIter);

fa = evaluateScalar(f, a);
fb = evaluateScalar(f, b);
if fa == 0
    root = a;
    iterations = 0;
    converged = true;
    return;
end
if fb == 0
    root = b;
    iterations = 0;
    converged = true;
    return;
end
if (fa > 0 && fb > 0) || (fa < 0 && fb < 0)
    error('RootBisection:NoSignChange', 'Ham so khong doi dau tren doan [a, b].');
end

root = a + (b - a) / 2;
iterations = 0;
converged = false;

for k = 1:maxIter
    c = a + (b - a) / 2;
    fc = evaluateScalar(f, c);
    iterations = k;
    root = c;

    if fc == 0
        converged = true;
        return;
    end

    if (fa > 0 && fc < 0) || (fa < 0 && fc > 0)
        b = c;
        fb = fc;
    else
        a = c;
        fa = fc;
    end

    if (b - a) / 2 <= tol
        root = a + (b - a) / 2;
        evaluateScalar(f, root);
        converged = true;
        return;
    end
end

root = a + (b - a) / 2;
end

function validateScalar(value, id, name)
if ~isnumeric(value) || ~isscalar(value) || ~isreal(value) || ~isfinite(value)
    error(id, '%s phai la mot so thuc huu han.', name);
end
end

function validateMaxIter(maxIter)
if ~isnumeric(maxIter) || ~isscalar(maxIter) || ~isreal(maxIter)
    error('RootBisection:InvalidMaxIter', 'maxIter phai la so nguyen duong.');
end
maxIter = double(maxIter);
if ~isfinite(maxIter) || maxIter < 1 || maxIter ~= fix(maxIter)
    error('RootBisection:InvalidMaxIter', 'maxIter phai la so nguyen duong.');
end
end

function value = evaluateScalar(f, x)
value = f(x);
if ~isnumeric(value) || ~isscalar(value) || ~isreal(value) || ~isfinite(value)
    error('RootBisection:InvalidFunctionValue', ...
        'Ham so phai cho gia tri thuc huu han tai moi diem tinh.');
end
value = double(value);
end
