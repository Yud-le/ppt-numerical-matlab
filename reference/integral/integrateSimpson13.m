function y = integrateSimpson13(f, a, b, N)
% Tích phân Simpson 1/3 trên [a, b] với N khoảng chia (N chẵn).
if ~isnumeric(N) || ~isscalar(N) || ~isfinite(N) || N < 2 || ...
        N ~= fix(N) || mod(N, 2) ~= 0
    error('IntegrateSimpson13:InvalidN', ...
        'Simpson 1/3 cần N là số chẵn lớn hơn hoặc bằng 2.');
end
h = (b - a) / N;
tong_le = 0;
tong_chan = 0;
for i = 1:(N - 1)
    if mod(i, 2) == 1
        tong_le = tong_le + f(a + i * h);
    else
        tong_chan = tong_chan + f(a + i * h);
    end
end
y = (h / 3) * (f(a) + f(b) + 4 * tong_le + 2 * tong_chan);
if ~isnumeric(y) || ~isscalar(y) || ~isreal(y) || ~isfinite(y)
    error('IntegrateSimpson13:InvalidResult', ...
        'Kết quả tích phân không phải là số thực hữu hạn.');
end
end
