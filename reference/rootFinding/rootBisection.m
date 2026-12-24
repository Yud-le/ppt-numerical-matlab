function [root, iterations, converged] = rootBisection(f, a, b, tol, maxIter)
% Phương pháp chia đôi tìm nghiệm trên [a, b].
if nargin < 5 || isempty(maxIter)
    maxIter = 200;
end
if ~isnumeric(tol) || ~isscalar(tol) || ~isreal(tol) || ~isfinite(tol) || ~(tol > 0)
    error('RootBisection:InvalidTol', ...
        'Sai số tol phải là số thực dương hữu hạn.');
end
fa = f(a);
fb = f(b);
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
if fa * fb > 0
    error('RootBisection:NoSignChange', ...
        'Hàm số không đổi dấu trên đoạn [a, b].');
end

iterations = 0;
converged = false;
while (b - a) >= tol && iterations < maxIter
    c = (a + b) / 2;
    fc = f(c);
    iterations = iterations + 1;
    if fc == 0
        root = c;
        converged = true;
        return;
    end
    if fa * fc < 0
        b = c;
        fb = fc;
    else
        a = c;
        fa = fc;
    end
end

root = (a + b) / 2;
converged = (b - a) < tol;
end
