function [df_tien, df_lui, df_trungtam] = differentiateFunction(f, x, h, order)
% Đạo hàm xấp xỉ tại x với bước h.
% order = 'O(h²)' (mặc định) hoặc 'O(h)'; xấp xỉ trung tâm luôn là O(h²).
if nargin < 4 || isempty(order)
    order = 'O(h²)';
end
if isstring(order) && isscalar(order)
    order = char(order);
end
if ischar(order)
    order = strtrim(order);
end
if ~ischar(order) || ~any(strcmp(order, {'O(h)', 'O(h²)'}))
    error('DifferentiateFunction:InvalidOrder', ...
        'Giá trị sai số phải là ''O(h)'' hoặc ''O(h²)''.');
end

df_trungtam = (f(x + h) - f(x - h)) / (2*h);
switch order
    case 'O(h)'
        df_tien = (f(x + h) - f(x)) / h;
        df_lui = (f(x) - f(x - h)) / h;
    case 'O(h²)'
        df_tien = (-f(x + 2*h) + 4*f(x + h) - 3*f(x)) / (2*h);
        df_lui = (3*f(x) - 4*f(x - h) + f(x - 2*h)) / (2*h);
end
end
