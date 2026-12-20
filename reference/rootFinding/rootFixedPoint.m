function [root, iterations, converged] = rootFixedPoint(f, g, a, b, tol)
% Phương pháp lặp đơn x = g(x) trên [a, b].
% Dựa trên mã ôn thi của trưởng nhóm (không in ra màn hình, trả về cờ hội tụ).
c = (a + b) / 2;
if f(a) * f(b) < 0
    x0 = c;
else
    x0 = b;
end
maxIter = 1000;
iterations = 0;
converged = false;
root = x0;
while iterations < maxIter
    x1 = g(x0);
    iterations = iterations + 1;
    root = x1;
    if abs(x1 - x0) < tol
        converged = true;
        break;
    end
    x0 = x1;
end
end
