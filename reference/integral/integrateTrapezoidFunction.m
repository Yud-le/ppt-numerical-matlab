function y = integrateTrapezoidFunction(f, a, b, N)
% Tích phân hình thang trên [a, b] với N khoảng chia.
% Dựa trên mã ôn thi của trưởng nhóm.
if ~isnumeric(N) || ~isscalar(N) || ~isfinite(N) || N < 1 || N ~= fix(N)
    error('IntegrateTrapezoidFunction:InvalidN', ...
        'N phải là số nguyên dương.');
end
h = (b - a) / N;
tong = 0;
for i = 1:(N - 1)
    tong = tong + f(a + i * h);
end
y = (h / 2) * (f(a) + f(b) + 2 * tong);
end
