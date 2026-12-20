function [root, iterations, converged] = rootNewton(f, x0, tol, maxIter)
% Phương pháp Newton tiếp tuyến với đạo hàm sai phân trung tâm.
% Dựa trên mã ôn thi của trưởng nhóm; thay Symbolic Toolbox bằng sai phân số.
if nargin < 4 || isempty(maxIter)
    maxIter = 100;
end
x = x0;
root = x0;
iterations = 0;
converged = false;
while iterations < maxIter
    h = 1e-6 * max(1, abs(x));
    df = (f(x + h) - f(x - h)) / (2 * h);
    if df == 0
        error('RootNewton:ZeroDerivative', ...
            'Đạo hàm xấp xỉ bằng 0 tại x = %.10g.', x);
    end
    x1 = x - f(x) / df;
    iterations = iterations + 1;
    root = x1;
    if abs(x1 - x) < tol
        converged = true;
        break;
    end
    x = x1;
end
end
