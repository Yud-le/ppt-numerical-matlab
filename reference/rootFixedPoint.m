function [root, iterations, converged] = rootFixedPoint(g, x0, tol, maxIter)
% Find a fixed point x = g(x) by iteration.
if nargin < 4 || isempty(maxIter)
    maxIter = 500;
end
if ~isa(g, 'function_handle')
    error('RootFixedPoint:InvalidFunction', 'Tham so g phai la function handle.');
end
if ~isnumeric(x0) || ~isscalar(x0) || ~isreal(x0) || ~isfinite(x0)
    error('RootFixedPoint:InvalidStart', 'Diem bat dau x0 phai la so thuc huu han.');
end
if ~isnumeric(tol) || ~isscalar(tol) || ~isreal(tol) || ~isfinite(tol) || ~(tol > 0)
    error('RootFixedPoint:InvalidTolerance', 'Sai so tol phai la so duong huu han.');
end
if ~isnumeric(maxIter) || ~isscalar(maxIter) || ~isreal(maxIter)
    error('RootFixedPoint:InvalidMaxIter', 'maxIter phai la so nguyen duong.');
end
maxIter = double(maxIter);
if ~isfinite(maxIter) || maxIter < 1 || maxIter ~= fix(maxIter)
    error('RootFixedPoint:InvalidMaxIter', 'maxIter phai la so nguyen duong.');
end
x0 = double(x0);
tol = double(tol);
maxIter = double(maxIter);

x = x0;
root = x;
iterations = 0;
converged = false;

for k = 1:maxIter
    x1 = g(x);
    if ~isnumeric(x1) || ~isscalar(x1) || ~isreal(x1) || ~isfinite(x1)
        error('RootFixedPoint:InvalidFunctionValue', ...
            'Ham lap g(x) phai cho gia tri thuc huu han.');
    end
    x1 = double(x1);
    iterations = k;
    root = x1;
    if abs(x1 - x) <= tol
        converged = true;
        return;
    end
    x = x1;
end
end
