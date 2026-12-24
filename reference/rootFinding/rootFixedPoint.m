function [root, iterations, converged] = rootFixedPoint(f, g, a, b, tol, maxIter)
% Phương pháp lặp đơn x = g(x) trên [a, b].
if ~isnumeric(tol) || ~isscalar(tol) || ~isreal(tol) || ~isfinite(tol) || ~(tol > 0)
    error('RootFixedPoint:InvalidTol', ...
        'Sai số tol phải là số thực dương hữu hạn.');
end
if nargin < 6 || isempty(maxIter)
    maxIter = 1000;
end
c = (a + b) / 2;
if f(a) * f(b) < 0
    x0 = c;
else
    x0 = b;
end
iterations = 0;
converged = false;
root = x0;
while iterations < maxIter
    x1 = g(x0);
    iterations = iterations + 1;
    if ~isnumeric(x1) || ~isscalar(x1) || ~isreal(x1) || ~isfinite(x1)
        error('RootFixedPoint:Diverged', ...
            'Dãy lặp phân kỳ: giá trị x mới không phải số thực hữu hạn.');
    end
    root = x1;
    if abs(x1 - x0) < tol
        converged = true;
        break;
    end
    x0 = x1;
end
end
