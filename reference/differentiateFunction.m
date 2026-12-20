function [df_tien, df_lui, df_trungtam] = differentiateFunction(f, x, h)
% Đạo hàm xấp xỉ tại x với bước h.
% Dựa trên mã ôn thi của trưởng nhóm: trả về xấp xỉ tiến, lùi, trung tâm.
df_tien = (-f(x + 2*h) + 4*f(x + h) - 3*f(x)) / (2*h);
df_lui = (3*f(x) - 4*f(x - h) + f(x - 2*h)) / (2*h);
df_trungtam = (f(x + h) - f(x - h)) / (2*h);
end
