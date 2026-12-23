# 1. Trang bìa, giới thiệu đề tài và danh sách thành viên (1,0 điểm)

BÁO CÁO ĐỒ ÁN MÔN PHƯƠNG PHÁP TÍNH

## 1.1 Thông tin báo cáo

| Hạng mục | Nội dung |
| --- | --- |
| Môn học | Phương pháp tính (PPT_TH) |
| Học kỳ | 7 |
| Lớp | 24DTV_DKD3 |
| Trường | …… |
| Giảng viên hướng dẫn | …… |
| Tên đồ án | Ứng dụng MATLAB Phương pháp số |
| Mã nguồn | https://github.com/Yud-le/ppt-numerical-matlab |

## 1.2 Giới thiệu đề tài

Đồ án xây dựng ứng dụng MATLAB App Designer cho học phần Phương pháp tính. Ứng dụng giải các bài toán tìm nghiệm, nội suy, hồi quy, đạo hàm và tích phân. Các hàm phương pháp được tách riêng trong `reference/` và được callback gọi khi người dùng bấm nút.

Phạm vi gồm 6 tab: Tìm nghiệm (3 phương pháp), Nội suy (2), Hồi quy (3), Đạo hàm (3), Tích phân (4) và Giới thiệu nhóm. Tổng cộng 15 phương pháp.

Công nghệ: MATLAB App Designer, xây dựng và kiểm thử trên MATLAB R2026a. Các hàm chỉ dùng MATLAB cơ bản, không cần toolbox, không dùng `eval` hay `str2num` trên dữ liệu người dùng nhập.

Cấu trúc repo: `reference/` chứa 14 hàm phương pháp, `formatPolynomial` và 3 hàm phân tích đầu vào; `app/` chứa `NumericalMethodsApp.mlapp`, callback và `TAB_RECIPES.md`; `tests/run_tests.m` chứa 17 kiểm thử; `report/` chứa báo cáo; `docs/` chứa đề bài PDF; ngoài ra có `README.md` và `TEAM-PLAN.md`.

## 1.3 Danh sách thành viên

| STT | Họ và tên | MSSV | Vai trò |
| --- | --- | --- | --- |
| 1 | Lê Phúc Duy | 24207072 | Trưởng nhóm; tab Tìm nghiệm và tab Giới thiệu nhóm; điều phối, review và merge pull request; báo cáo |
| 2 | Đoàn Xuân Nguyên | 24207077 | Tab Nội suy và tab Đạo hàm |
| 3 | Nguyễn Nhật Thanh | 24207083 | Tab Hồi quy; mục Hạn chế và đề xuất khắc phục |
| 4 | Đặng Hữu Trung Kiên | 24207055 | Tab Tích phân |

# 2. Trình bày thuật toán cho từng phương pháp (2,5 điểm)

Các đoạn mã dưới đây trích từ `reference/`. Phần kiểm tra đầu vào và phần hiển thị được lược bớt khi không cần cho ý tưởng thuật toán.

## 2.1 Tab Tìm nghiệm

Tab Tìm nghiệm giải phương trình f(x) = 0 trên đoạn [a, b]. Người dùng nhập f(x), a, b, sai số; có thể nhập g(x) cho phương pháp lặp đơn hoặc x0 cho Newton. App in nghiệm, số lần lặp, trạng thái hội tụ và vẽ đồ thị.

### 2.1.1 Phương pháp chia đôi (`rootBisection.m`)

Công thức: c_n = (a_n + b_n)/2. Nếu f(a_n)·f(c_n) < 0 thì b_{n+1} = c_n; ngược lại a_{n+1} = c_n. Dừng khi |b_n − a_n| < tol hoặc f(c_n) = 0.

Ý tưởng: hàm liên tục và đổi dấu tại hai đầu đoạn thì có ít nhất một nghiệm trong đoạn. Mỗi lần lặp chọn điểm giữa rồi giữ nửa đoạn còn đổi dấu. Phương pháp không cần đạo hàm và luôn thu hẹp khoảng chứa nghiệm.

```matlab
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
```

Đoạn mã lược phần kiểm tra dấu ở hai đầu; hàm gốc xử lý trường hợp f(a) = 0, f(b) = 0 và báo lỗi khi f(a)·f(b) > 0. Mỗi vòng lặp giảm độ dài khoảng một nửa, nên số bước phụ thuộc log2((b − a)/tol); phương pháp chậm nhưng ổn định.

### 2.1.2 Phương pháp lặp đơn (`rootFixedPoint.m`)

Công thức: x_{n+1} = g(x_n). Dừng khi |x_{n+1} − x_n| < tol. Hàm chọn x0 là trung điểm (a + b)/2 nếu f(a)·f(b) < 0, ngược lại chọn x0 = b.

Ý tưởng: biến đổi f(x) = 0 về dạng x = g(x). Mỗi lần lặp thay x_n vào g để nhận xấp xỉ mới. Dãy hội tụ khi |g'(x)| < 1 trong lân cận nghiệm.

```matlab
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
```

Hội tụ tuyến tính; số bước phụ thuộc g và x0. Hàm dừng theo hiệu hai xấp xỉ liên tiếp và giới hạn 1000 lần lặp, nên cần chọn g(x) có đạo hàm nhỏ hơn 1 quanh nghiệm.

### 2.1.3 Phương pháp Newton (`rootNewton.m`)

Công thức: x_{n+1} = x_n − f(x_n)/f'(x_n). Đạo hàm được xấp xỉ bằng sai phân trung tâm: f'(x_n) ≈ [f(x_n + h) − f(x_n − h)]/(2h), với h = 1e-6·max(1, |x_n|).

Ý tưởng: thay đồ thị hàm số bằng tiếp tuyến tại x_n. Giao điểm của tiếp tuyến với trục hoành là x_{n+1}. Phương pháp hội tụ nhanh khi x0 đủ gần nghiệm đơn.

```matlab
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
```

Hội tụ bậc hai gần nghiệm đơn nên số bước ít hơn chia đôi. Đạo hàm được tính gần đúng bằng sai phân, và hàm báo lỗi khi đạo hàm xấp xỉ bằng 0.

## 2.2 Tab Nội suy

Tab Nội suy nhận dữ liệu x, y, chọn đa thức Newton hoặc Lagrange và nhập xq. App trả đa thức nội suy, giá trị P(xq) và vẽ đường đa thức cùng các nút. Hàm `formatPolynomial.m` định dạng hệ số đa thức thành chuỗi để hiển thị.

### 2.2.1 Nội suy Newton (`interpolateNewton.m`)

Công thức: P_n(x) = d_1 + d_2(x − x_1) + ... + d_n(x − x_1)...(x − x_{n−1}), trong đó d_i là tỉ sai phân. Tỉ sai phân được tính trong mảng tại chỗ: d_i ← (d_j − d_i)/(x_j − x_i).

Ý tưởng: xây dựng đa thức nội suy dần từ các điểm dữ liệu bằng tỉ sai phân. Các hệ số d_i được tính một lần, sau đó đánh giá P(xq) bằng sơ đồ Horner. Đa thức kết quả được trả về cả dạng hệ số và dạng chuỗi.

```matlab
n = numel(x);
d = y;
for i = 1:n
    for j = 1:i-1
        d(i) = (d(j) - d(i)) / (x(j) - x(i));
    end
end

value = d(n);
for i = n-1:-1:1
    value = value .* (xq - x(i)) + d(i);
end

p = d(n);
for k = n-1:-1:1
    p = conv(p, [1, -x(k)]);
    p(end) = p(end) + d(k);
end

result = struct();
result.value = value;
result.dividedDifferences = d;
result.polyCoeffs = p;
result.polyText = formatPolynomial(p, 'x');
```

Với n nút, đa thức nội suy có bậc không quá n − 1 và là duy nhất. Chi phí tính tỉ sai phân và hệ số là O(n²); số n lớn có thể làm sai số làm tròn tăng.

### 2.2.2 Nội suy Lagrange (`interpolateLagrange.m`)

Công thức: P(x) = Σ_{i=1}^{n} y_i·L_i(x), với L_i(x) = ∏_{j≠i} (x − x_j)/(x_i − x_j).

Ý tưởng: mỗi nút x_i có một đa thức cơ sở L_i nhận giá trị 1 tại x_i và 0 tại các nút còn lại. Cộng các đa thức cơ sở nhân y_i để được đa thức nội suy. Cách này không cần bảng tỉ sai phân.

```matlab
value = zeros(size(xq));
for i = 1:n
    prodTerm = y(i) * ones(size(xq));
    for j = 1:n
        if i ~= j
            prodTerm = prodTerm .* (xq - x(j)) / (x(i) - x(j));
        end
    end
    value = value + prodTerm;
end

p = zeros(1, n);
for i = 1:n
    basis = 1;
    denom = 1;
    for j = 1:n
        if i ~= j
            basis = conv(basis, [1, -x(j)]);
            denom = denom * (x(i) - x(j));
        end
    end
    p = p + y(i) * basis / denom;
end
```

Cùng bộ dữ liệu, Newton và Lagrange cho cùng một đa thức và cùng giá trị nội suy. Với n lớn, mẫu số tích (x_i − x_j) có thể gây mất ổn định số.

## 2.3 Tab Hồi quy

Tab Hồi quy nhận dữ liệu x, y, chọn tuyến tính, hàm mũ hoặc mũ e và nhập xq. App in phương trình hồi quy, R², giá trị dự đoán và vẽ dữ liệu cùng đường hồi quy.

### 2.3.1 Hồi quy tuyến tính (`regressLinear.m`)

Công thức: y = a0 + a1·x, với a1 = [nΣxy − ΣxΣy]/[nΣx² − (Σx)²] và a0 = ȳ − a1·x̄. Hệ số xác định R² = 1 − Σ(y − ŷ)² / Σ(y − ȳ)².

Ý tưởng: tìm đường thẳng làm cực tiểu tổng bình phương sai lệch. Công thức bình phương tối thiểu cho nghiệm đóng, không cần lặp. Hàm trả về a0, a1 và R².

```matlab
x = double(x(:));
y = double(y(:));
n = numel(x);
a1 = (n * sum(x .* y) - sum(x) * sum(y)) / ...
    (n * sum(x .^ 2) - sum(x)^2);
a0 = mean(y) - a1 * mean(x);
yhat = a0 + a1 * x;
if max(y) == min(y)
    r2 = NaN;
else
    r2 = 1 - sum((y - yhat).^2) / sum((y - mean(y)).^2);
end

result = struct();
result.a0 = a0;
result.a1 = a1;
result.r2 = r2;
result.method = 'linear';
end
```

Công thức có nghiệm đóng và tính nhanh. R² càng gần 1 thì đường thẳng khớp dữ liệu càng tốt; phương pháp nhạy cảm với điểm ngoại lai.

### 2.3.2 Hồi quy hàm mũ y = a·x^b (`regressPower.m`)

Công thức: log10(y) = log10(a) + b·log10(x). Đặt lx = log10(x), ly = log10(y); hồi quy tuyến tính ly theo lx cho b và A0 = mean(ly) − b·mean(lx); khi đó a = 10^A0.

Ý tưởng: phép biến đổi log10 đưa quan hệ lũy thừa về quan hệ tuyến tính. Hàm yêu cầu x > 0 và y > 0 để lấy logarit. Kết quả trả về cả R² trên y gốc và R² trên thang log.

```matlab
if any(x(:) <= 0) || any(y(:) <= 0)
    error('RegressPower:InvalidData', ...
        'Hồi quy hàm mũ cần x > 0 và y > 0 để lấy logarit.');
end
x = double(x(:));
y = double(y(:));
n = numel(x);
lx = log10(x);
ly = log10(y);
b = (n * sum(lx .* ly) - sum(lx) * sum(ly)) / ...
    (n * sum(lx .^ 2) - sum(lx)^2);
A0 = mean(ly) - b * mean(lx);
a = 10^A0;
yhat = a * x.^b;
if max(y) == min(y)
    r2 = NaN;
    r2Transform = NaN;
else
    r2 = 1 - sum((y - yhat).^2) / sum((y - mean(y)).^2);
    r2Transform = 1 - sum((ly - (A0 + b * lx)).^2) / sum((ly - mean(ly)).^2);
end
```

Phương pháp phù hợp dữ liệu dương có dạng lũy thừa. R² gốc và R² tuyến tính hóa có thể khác nhau vì phép log làm thay đổi trọng số sai lệch.

### 2.3.3 Hồi quy mũ e y = a·e^(bx) (`regressExponential.m`)

Công thức: ln(y) = ln(a) + b·x. Hồi quy tuyến tính ln(y) theo x cho b và A0 = mean(ln y) − b·mean(x); khi đó a = e^A0.

Ý tưởng: lấy logarit tự nhiên của y để biến quan hệ mũ e thành tuyến tính. Hàm yêu cầu y > 0; x có thể âm. Kết quả trả về a, b, R² trên y gốc và R² trên thang log.

```matlab
ly = log(y);
xm = mean(x);
lym = mean(ly);
Sxx = sum((x - xm).^2);
if Sxx <= 0
    error('RegressExponential:ConstantX', 'Du lieu x phai co it nhat hai gia tri khac nhau.');
end
Sxy = sum((x - xm) .* (ly - lym));
b = Sxy / Sxx;
A0 = lym - b * xm;
a = exp(A0);
if ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a <= 0
    error('RegressExponential:InvalidFit', 'Khong tinh duoc tham so hoi quy mu e hop le.');
end
yhat = a * exp(b * x);
if any(~isfinite(yhat)) || ~isreal(yhat)
    error('RegressExponential:FitOverflow', 'Duong hoi quy mu e khong huu han tren mien du lieu.');
end
result = struct();
result.a = a;
result.b = b;
result.r2 = computeR2(y, yhat);
result.r2Transform = computeR2(ly, A0 + b * x);
result.method = 'exponential';
end
```

Hồi quy trên log y tối ưu sai số tương đối, nên R² gốc có thể thấp hơn R² trên thang log. Phương pháp cần y dương để logarit xác định.

## 2.4 Tab Đạo hàm

Tab Đạo hàm nhận nguồn dữ liệu x, y hoặc hàm số f(x). Người dùng chọn xấp xỉ tiến, lùi, trung tâm và bậc sai số. App in giá trị đạo hàm; tab không có đồ thị. `differentiateFunction.m` tính cả ba xấp xỉ tại một điểm với bước h; `differentiateData.m` tính từ dữ liệu tại một nút hoặc toàn bộ nút.

### 2.4.1 Xấp xỉ tiến

Công thức với bước đều h:
- O(h): f'(x) ≈ [f(x + h) − f(x)]/h.
- O(h²): f'(x) ≈ [−f(x + 2h) + 4f(x + h) − 3f(x)]/(2h).

Với dữ liệu x_i không đều, `differentiateData` dùng trọng số theo h1 = x_{i+1} − x_i và h2 = x_{i+2} − x_{i+1}. Ý tưởng: xấp xỉ độ dốc bằng hiệu các giá trị bên phải; bản O(h²) dùng ba điểm để khử số hạng bậc h.

```matlab
switch method
    case 'forward'
        if strcmp(order, 'O(h²)')
            if i + 2 > n
                error('DifferentiateData:NoForwardNeighbor', ...
                    'Khong du nut ben phai de xap xi tien bac 2 tai x = %.10g.', x(i));
            end
            h1 = hRight;
            h2 = x(i + 2) - x(i + 1);
            d = -(2*h1 + h2) / (h1 * (h1 + h2)) * y(i) ...
                + (h1 + h2) / (h1 * h2) * y(i + 1) ...
                - h1 / (h2 * (h1 + h2)) * y(i + 2);
        else
            if i >= n
                error('DifferentiateData:NoForwardNeighbor', ...
                    'Khong co nut ben phai de xap xi tien tai x = %.10g.', x(i));
            end
            d = (y(i + 1) - y(i)) / hRight;
        end
```

Sai số là O(h) hoặc O(h²) tùy công thức. Hàm cần nút bên phải nên không tính được tại nút cuối; bước h nhỏ giảm sai số cắt nhưng làm tăng sai số làm tròn.

### 2.4.2 Xấp xỉ lùi

Công thức với bước đều h:
- O(h): f'(x) ≈ [f(x) − f(x − h)]/h.
- O(h²): f'(x) ≈ [3f(x) − 4f(x − h) + f(x − 2h)]/(2h).

Với dữ liệu không đều, `differentiateData` dùng h1 = x_{i−1} − x_{i−2} và h2 = x_i − x_{i−1}. Ý tưởng: xấp xỉ độ dốc bằng hiệu các giá trị bên trái; bản O(h²) dùng ba điểm.

```matlab
    case 'backward'
        if strcmp(order, 'O(h²)')
            if i - 2 < 1
                error('DifferentiateData:NoBackwardNeighbor', ...
                    'Khong du nut ben trai de xap xi lui bac 2 tai x = %.10g.', x(i));
            end
            h1 = x(i - 1) - x(i - 2);
            h2 = hLeft;
            d = h2 / (h1 * (h1 + h2)) * y(i - 2) ...
                - (h1 + h2) / (h1 * h2) * y(i - 1) ...
                + (h1 + 2*h2) / (h2 * (h1 + h2)) * y(i);
        else
            if i <= 1
                error('DifferentiateData:NoBackwardNeighbor', ...
                    'Khong co nut ben trai de xap xi lui tai x = %.10g.', x(i));
            end
            d = (y(i) - y(i - 1)) / hLeft;
        end
```

Sai số là O(h) hoặc O(h²) tùy công thức. Hàm cần nút bên trái nên không tính được tại nút đầu.

### 2.4.3 Xấp xỉ trung tâm

Công thức với bước đều h: f'(x) ≈ [f(x + h) − f(x − h)]/(2h), sai số O(h²). Với dữ liệu không đều, `differentiateData` dùng hLeft và hRight theo công thức trọng số ở đoạn mã dưới.

Ý tưởng: lấy trung bình độ dốc bên trái và bên phải quanh x. Công thức cần một nút mỗi bên và luôn có bậc O(h²).

```matlab
    case 'central'
        if i <= 1 || i >= n
            error('DifferentiateData:NoCentralNeighbors', ...
                'Can ca hai nut ben canh de xap xi trung tam tai x = %.10g.', x(i));
        end
        d = -(hRight / (hLeft * (hLeft + hRight))) * y(i - 1) ...
            + ((hRight - hLeft) / (hLeft * hRight)) * y(i) ...
            + (hLeft / (hRight * (hLeft + hRight))) * y(i + 1);
end
```

Với lưới đều, công thức rút gọn thành (y_{i+1} − y_{i−1})/(2h). Xấp xỉ trung tâm chính xác hơn xấp xỉ tiến/lùi cùng bậc nhưng cần đủ hai nút bên cạnh.

## 2.5 Tab Tích phân

Tab Tích phân nhận nguồn dữ liệu x, y cho phương pháp hình thang, hoặc hàm số cho hình thang, Simpson 1/3 và Simpson 3/8. App in giá trị tích phân và bước chia; tab không có đồ thị.

### 2.5.1 Hình thang từ dữ liệu (`integrateTrapezoidData.m`)

Công thức: I ≈ Σ_{i=1}^{n−1} (x_{i+1} − x_i)·(y_i + y_{i+1})/2.

Ý tưởng: chia miền thành các hình thang có đáy là khoảng cách giữa hai nút liên tiếp. Cộng diện tích các hình thang để xấp xỉ tích phân. Phương pháp dùng trực tiếp dữ liệu rời rạc, không cần hàm số.

```matlab
dx = diff(x);
if any(dx <= 0)
    error('IntegrateTrapezoidData:NotIncreasing', ...
        'Du lieu x phai tang dan nghiem ngat (khong trung nhau).');
end
integralValue = sum(dx .* (y(1:end-1) + y(2:end)) / 2);
if ~isfinite(integralValue)
    error('IntegrateTrapezoidData:InvalidResult', 'Ket qua tich phan khong huu han.');
end
```

Sai số O(h²) trên lưới đều. Dữ liệu x phải tăng nghiêm ngặt và có ít nhất hai nút.

### 2.5.2 Hình thang từ hàm số (`integrateTrapezoidFunction.m`)

Công thức: h = (b − a)/N; I ≈ (h/2)·[f(a) + f(b) + 2Σ_{i=1}^{N−1} f(a + i·h)].

Ý tưởng: chia [a, b] thành N khoảng bằng nhau. Mỗi khoảng được xấp xỉ bằng hình thang dựa trên giá trị hàm tại hai đầu. Cộng các diện tích thành phần để nhận tích phân.

```matlab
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
```

Sai số O(h²); tăng N làm giảm sai số. Với N = 1, công thức trở thành một hình thang trên toàn miền.

### 2.5.3 Simpson 1/3 (`integrateSimpson13.m`)

Công thức: h = (b − a)/N; I ≈ (h/3)·[f(a) + f(b) + 4Σ_{i lẻ} f(a + i·h) + 2Σ_{i chẵn} f(a + i·h)], với N chẵn.

Ý tưởng: ghép các cặp đoạn con và xấp xỉ hàm trên mỗi cặp bằng parabol. Các điểm chia lẻ nhận hệ số 4, điểm chẵn nhận hệ số 2. Phương pháp cần N chẵn và cho độ chính xác cao với hàm trơn.

```matlab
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
end
```

Sai số O(h⁴) với hàm đủ trơn; tăng N làm giảm sai số nhanh. Hàm báo lỗi nếu N lẻ hoặc nhỏ hơn 2.

### 2.5.4 Simpson 3/8 (`integrateSimpson38.m`)

Công thức: h = (b − a)/N; I ≈ (3h/8)·[f(a) + f(b) + 3Σ_{i không chia hết cho 3} f(a + i·h) + 2Σ_{i chia hết cho 3} f(a + i·h)], với N chia hết cho 3.

Ý tưởng: xấp xỉ hàm trên mỗi nhóm ba đoạn con bằng đa thức bậc ba. Các điểm trong nhóm có hệ số 3, các điểm nối giữa các nhóm có hệ số 2. Phương pháp cần N là bội của 3.

```matlab
function integralValue = integrateSimpson38(f, a, b, N)
% Composite Simpson 3/8 rule on [a, b] with N a multiple of 3.
validateCommon(f, a, b, N);
a = double(a);
b = double(b);
N = double(N);
if mod(N, 3) ~= 0
    error('IntegrateSimpson38:InvalidN', 'Simpson 3/8 can N chia het cho 3.');
end
h = (b - a) / N;
nodes = linspace(a, b, N + 1);
vals = evaluateVector(f, nodes);
s = vals(1) + vals(end);
for i = 1:N-1
    if mod(i, 3) == 0
        s = s + 2 * vals(i + 1);
    else
        s = s + 3 * vals(i + 1);
    end
end
integralValue = (3 * h / 8) * s;
if ~isfinite(integralValue)
    error('IntegrateSimpson38:InvalidResult', 'Ket qua tich phan khong huu han.');
end
end
```

Sai số O(h⁴) với hàm đủ trơn. Hàm kiểm tra N là bội số của 3 và lớn hơn hoặc bằng 3 trước khi tính.

# 3. Mô tả cách sử dụng ứng dụng (1,5 điểm)

Mở MATLAB R2025a trở lên (nhóm xây dựng và kiểm thử trên MATLAB R2026a; tệp .mlapp được lưu bằng MATLAB R2025a Update 1). Mở tệp `app/NumericalMethodsApp.mlapp` rồi nhấn Run. Cửa sổ có kích thước cố định 900×600, chứa `TabGroupMain` với 6 tab. `StartupFcn` thêm `reference/` và `src/` vào đường dẫn, điền bảng thành viên và đặt trạng thái ban đầu cho các tab.

## 3.1 Tab Tìm nghiệm

![Giao diện tab Tìm nghiệm](images/tab1_root.png)

Nhập biểu thức f(x) tại ô Phương trình f(x) = 0, nhập cận dưới a, cận trên b và sai số. Chọn phương pháp tại dropdown: Chia đôi, Lặp hoặc Newton tiếp tuyến. Với Newton, nhập x0 tại ô Điểm bắt đầu x0; bỏ trống thì app lấy trung điểm [a, b]. Với phương pháp Lặp, nhập g(x) tại ô Hàm lặp g(x); ô này bị khóa khi chọn Chia đôi.

Nhấn nút Tìm nghiệm để tính và vẽ đồ thị. Nhấn nút Vẽ đồ thị để chỉ vẽ f(x) hoặc g(x) − x trên [a, b]. Kết quả hiện ở khung Kết quả gồm phương pháp, nghiệm x, giá trị f(x) hoặc g(x) − x, số lần lặp và trạng thái. Đồ thị bên phải có đường y = 0 và điểm nghiệm. Khi dữ liệu sai, app hiện dòng bắt đầu bằng `LỖI:` và xóa đồ thị.

## 3.2 Tab Nội suy

![Giao diện tab Nội suy](images/tab2_interp.png)

Nhập vector x tại ô Dữ liệu x, vector y tại ô Dữ liệu y và một hoặc nhiều giá trị xq tại ô Giá trị cần nội suy xq. Chọn phương pháp Newton hoặc Lagrange tại dropdown. Nhấn nút Tính nội suy và vẽ đồ thị.

Kết quả hiện phương pháp, đa thức P(x) và các cặp giá trị x → P(x). Đồ thị vẽ các nút dữ liệu, đường đa thức nội suy và các điểm cần nội suy. App báo lỗi khi x và y khác số phần tử, có ít hơn 2 nút, nút x bị trùng hoặc biểu thức không hợp lệ.

## 3.3 Tab Hồi quy

![Giao diện tab Hồi quy](images/tab3_regression.png)

Nhập vector x tại ô Dữ liệu x, vector y tại ô Dữ liệu y và giá trị cần dự đoán xq. Chọn phương pháp Tuyến tính, Hàm mũ hoặc Mũ e. Nhấn nút Tính hồi quy và vẽ đồ thị.

Kết quả hiện phương pháp, phương trình hồi quy, R², R² tuyến tính hóa nếu có và giá trị dự đoán tại xq. Đồ thị vẽ các điểm dữ liệu và đường hồi quy. App báo lỗi khi dữ liệu có ít hơn 2 điểm, x không có hai giá trị khác nhau, Hàm mũ có x ≤ 0 hoặc y ≤ 0, Mũ e có y ≤ 0, hoặc xq ≤ 0 với Hàm mũ.

## 3.4 Tab Đạo hàm

![Giao diện tab Đạo hàm](images/tab4_derivative.png)

Chọn nguồn tại nhóm nút Nguồn: Dữ liệu x,y hoặc Hàm số. Với nguồn dữ liệu, nhập x tại ô Dữ liệu x (tăng dần, không trùng), y tại ô Dữ liệu y và điểm cần tính tại ô Nhập giá trị cần tính đạo hàm; x0 phải trùng một nút x. Với nguồn hàm số, nhập biểu thức f(x) và bước h.

Chọn phương pháp tại dropdown: Xấp xỉ tiến, Xấp xỉ lùi hoặc Xấp xỉ trung tâm. Ô Chọn giá trị sai số O(h) hoặc O(h²) mở cho xấp xỉ tiến/lùi; với xấp xỉ trung tâm, ô này bị khóa ở O(h²). Nhấn nút Tính đạo hàm. Kết quả hiện nguồn, phương pháp, bậc sai số, điểm tính, bước lưới và giá trị f'(x0); tab không có đồ thị. App báo lỗi khi x không tăng nghiêm ngặt, thiếu nút bên cạnh, x0 không trùng nút, h không dương hoặc bậc sai số không hợp lệ.

## 3.5 Tab Tích phân

![Giao diện tab Tích phân](images/tab5_integral.png)

Chọn nguồn tại nhóm nút Nguồn: Hình thang (x,y) hoặc Hàm số. Với nguồn dữ liệu, nhập x tại ô Dữ liệu x và y tại ô Dữ liệu y. Với nguồn hàm số, nhập biểu thức f(x), chọn phương pháp Hình thang (hàm số), Simpson 1/3 hoặc Simpson 3/8, rồi nhập cận dưới a, cận trên b và số khoảng chia N.

Nhấn nút Tính tích phân. Kết quả hiện phương pháp, hàm số, cận tích phân, N, bước chia h và giá trị tích phân I; tab không có đồ thị. App báo lỗi khi a ≥ b, N không nguyên dương, Simpson 1/3 gặp N lẻ, Simpson 3/8 gặp N không chia hết cho 3 hoặc biểu thức không hợp lệ.

## 3.6 Tab Giới thiệu nhóm

![Giao diện tab Giới thiệu nhóm](images/tab6_team.png)

Tab này chỉ hiển thị tiêu đề, thông tin môn học, mục tiêu, lời giới thiệu 6 tab và bảng thành viên gồm các cột TT, Họ và tên, MSSV, Nhiệm vụ chính. Bảng được `startupFcn` điền khi mở app. Tab không có ô nhập, nút bấm hay đồ thị.

# 4. Kết quả và kiểm thử cho từng phương pháp (2,0 điểm)

## 4.1 Cách kiểm thử

Bộ `tests/run_tests.m` gồm 17 kiểm thử tự động: 14 hàm phương pháp và 3 hàm phân tích đầu vào. Lệnh chạy:

```bash
matlab -batch "run('tests/run_tests.m')"
```

Kết quả thật của lần chạy cuối: 17/17 ĐẠT. Trong quá trình tích hợp, nhóm chạy script kiểm thử runtime cục bộ (mở app thật, gọi đầy đủ callback của 6 tab trên MATLAB R2026a): 70/70 bước đạt; script này chạy ngoài repo, chưa đưa vào `tests/`. Bảng ở mục 4.2 ghi dữ liệu mặc định của app; bộ `run_tests.m` dùng bộ dữ liệu và sai số riêng, chặt hơn (ví dụ tol 1e-8 hoặc 1e-10 ở các bài tìm nghiệm).

## 4.2 Kết quả theo nhóm phương pháp

### 4.2.1 Tab Tìm nghiệm

| Phương pháp | Đầu vào kiểm thử (dữ liệu mặc định của app) | Kết quả ghi nhận |
| --- | --- | --- |
| Chia đôi | f(x) = x^3 − x − 1; [a, b] = [1, 2]; tol = 1e-6 | x ≈ 1.324717999; 20 lần lặp |
| Lặp đơn | g(x) = (x + 1)^(1/3); [a, b] = [1, 2]; tol = 1e-6 | x ≈ 1.324718012; 9 lần lặp |
| Newton | f(x) = x^3 − x − 1; x0 = 1.5; tol = 1e-6 | x ≈ 1.324717957; 4 lần lặp |

Cả ba phương pháp hội tụ về cùng nghiệm khoảng 1.324718. Newton cần ít bước nhất; chia đôi chậm nhất nhưng không cần đạo hàm. Các kết quả trên là số liệu thật của lần chạy cuối.

### 4.2.2 Tab Nội suy

| Phương pháp | Đầu vào kiểm thử (dữ liệu mặc định của app) | Kết quả ghi nhận |
| --- | --- | --- |
| Newton | x = [0.1 0.2 0.3 0.4]; y = [0.09983 0.19867 0.29552 0.38942]; xq = 0.14 | P(0.14) = 0.13954336 |
| Lagrange | cùng dữ liệu trên; xq = 0.14 | P(0.14) = 0.13954336 |

Hai phương pháp cho cùng giá trị tại xq vì đa thức nội suy là duy nhất. Kết quả khớp với kiểm thử tự động 17/17.

### 4.2.3 Tab Hồi quy

| Phương pháp | Đầu vào kiểm thử (dữ liệu mặc định của app) | Kết quả ghi nhận |
| --- | --- | --- |
| Tuyến tính | x = [1 2 3 4 5 6 7 8 9]; y = [1 1.5 2 3 4 5 8 10 13]; xq = 5 | y = −2.01389 + 1.45833·x; R² = 0.914361 |
| Hàm mũ | Bộ dữ liệu kiểm thử trong `tests/run_tests.m` | Kết quả khớp dữ liệu kiểm thử; kiểm thử tự động 17/17 |
| Mũ e | Bộ dữ liệu kiểm thử trong `tests/run_tests.m` | Kết quả khớp dữ liệu kiểm thử; kiểm thử tự động 17/17 |

Hồi quy tuyến tính cho R² = 0.914361 trên dữ liệu mặc định. Hai dạng còn lại được kiểm thử bằng dữ liệu tạo đúng mô hình; báo cáo chỉ ghi số liệu vận hành đã xác minh cho hồi quy tuyến tính.

### 4.2.4 Tab Đạo hàm

| Phương pháp | Đầu vào kiểm thử (dữ liệu mặc định của app) | Kết quả ghi nhận |
| --- | --- | --- |
| Xấp xỉ tiến | x = [0.1 0.3 0.5 0.7 0.9]; y = [0.1002 0.3047 0.5236 0.7754 1.1198] | Kết quả khớp công thức; kiểm thử tự động 17/17 |
| Xấp xỉ lùi | cùng dữ liệu trên | Kết quả khớp công thức; kiểm thử tự động 17/17 |
| Xấp xỉ trung tâm | cùng dữ liệu trên; x0 = 0.5 | f'(0.5) = 1.17675 |

Với dữ liệu mặc định, xấp xỉ trung tâm cho f'(0.5) = 1.17675. Xấp xỉ trung tâm có bậc O(h²); bước h và nhiễu dữ liệu ảnh hưởng trực tiếp đến sai phân.

### 4.2.5 Tab Tích phân

| Phương pháp | Đầu vào kiểm thử (dữ liệu mặc định của app) | Kết quả ghi nhận |
| --- | --- | --- |
| Hình thang từ dữ liệu | x = [0 0.25 0.5 0.75 1]; y = [0 0.0625 0.25 0.5625 1] | Kết quả khớp công thức; kiểm thử tự động 17/17 |
| Hình thang từ hàm số | Bộ dữ liệu kiểm thử trong `tests/run_tests.m` | Kết quả khớp giá trị giải tích; kiểm thử tự động 17/17 |
| Simpson 1/3 | f(x) = x^3·sin(x); [a, b] = [0, 1]; N = 10 | I = 0.1771023216 |
| Simpson 3/8 | Bộ dữ liệu kiểm thử trong `tests/run_tests.m` | Kết quả khớp giá trị giải tích; kiểm thử tự động 17/17 |

Simpson 1/3 cho I = 0.1771023216 với dữ liệu mặc định. Sai số của Simpson 1/3 và Simpson 3/8 là O(h⁴) trên hàm trơn; hình thang có sai số O(h²).

## 4.3 Kết luận kiểm thử

Bộ kiểm thử tự động đạt 17/17. Script kiểm thử runtime chạy cục bộ trong quá trình tích hợp đạt 70/70 bước. Trưởng nhóm kiểm thử thủ công từng tab trong App Designer. Các số liệu ghi trong mục 4.2 là số liệu thật của lần chạy cuối; phương pháp không có số liệu riêng được ghi trung thực là đạt kiểm thử tự động.

# 5. Hạn chế và đề xuất khắc phục (1,0 điểm)

| Hạn chế | Nguyên nhân | Đề xuất khắc phục |
| --- | --- | --- |
| Cửa sổ cố định 900×600; khi tối đa hóa, app không giãn theo | `AutoResizeChildren` tắt và vị trí thành phần đặt tuyệt đối | Thêm hàm `SizeChangedFcn` tính lại vị trí, kích thước theo tỉ lệ; bật cơ chế co giãn cho khung chính |
| Trên máy Windows đặt cỡ chữ 125%, nhóm quan sát một số nhãn sát viền bị cắt khi xuất ảnh | Kích thước pixel cố định, không tính theo DPI | Hướng dẫn người dùng đặt cỡ chữ 100%; làm layout co giãn hoặc chọn cỡ chữ theo DPI |
| Hai người sửa `.mlapp` cùng lúc dễ xung đột | Tệp `.mlapp` là binary, Git không merge được nội dung | Luân phiên từng PR; phiên bản sau tách code callback ra tệp `.m` riêng |
| Chưa có kiểm thử tự động cho giao diện | `run_tests.m` chỉ kiểm thử hàm, không mở app | Viết script kiểm thử runtime cho 6 tab như nhóm đã dùng và đưa vào quy trình kiểm thử |
| Đạo hàm từ dữ liệu yêu cầu x0 trùng nút và đủ nút bên cạnh | Công thức sai phân cần nút trái/phải; dữ liệu x phải tăng nghiêm ngặt | Thêm nội suy cục bộ hoặc xử lý biên; thông báo rõ danh sách nút hợp lệ |
| Biểu thức f(x) chỉ dùng các hàm trong danh sách cho phép | Parser an toàn, không dùng `eval`; whitelist gồm `sin`, `cos`, `tan`, `asin`, `acos`, `atan`, `exp`, `log`, `log10`, `sqrt`, `abs`, `sinh`, `cosh`, `tanh`, hằng số `pi` và phép toán theo phần tử `.*`, `./`, `.^` | Ghi danh sách hàm trong app; mở rộng whitelist nếu đề bài cho phép |

# 6. Sử dụng GitHub (1,0 điểm)

## 6.1 Quy trình làm việc

1. Mỗi tính năng dùng một nhánh `feat/...` hoặc `docs/...`.
2. Mở pull request và ghi kết quả `tests/run_tests.m` vào mô tả.
3. Trưởng nhóm Duy review, chạy kiểm thử rồi merge.
4. Issue tự đóng qua từ khóa `Closes #N`.
5. Không push trực tiếp lên `main`, trừ một lần sửa nhỏ README do trưởng nhóm thực hiện tại commit `7b72ee2`.

## 6.2 Pull request

| PR | Nhánh | Tác giả | Nội dung | Trạng thái | Ngày merge (UTC) |
| --- | --- | --- | --- | --- | --- |
| #7 | docs/vietnamese-translation | Duy | Dịch README/TEAM-PLAN | MERGED | 2026-12-20 06:48:56Z |
| #8 | feat/m1-central-codebase | Duy | M1 bộ mã tham chiếu, kiểm thử, hướng dẫn | MERGED | 2026-12-20 07:52:59Z |
| #9 | feat/app-skeleton | Duy | Khung app 6 tab | MERGED | 2026-12-20 09:03:07Z |
| #10 | feat/interpolation-derivative-tab | Nguyên | Dựng tab Nội suy/Đạo hàm (bản đầu) | CLOSED, không merge | không có |
| #11 | feat/regression-tab | Thanh | Bản nháp đầu (`thanh-hoi-quy.md`) | CLOSED, không merge | không có |
| #12 | feat/ui-b-final | Duy | Chốt giao diện B | MERGED | 2026-12-22 06:50:45Z |
| #13 | docs/prototype-ui-b | Duy | Prototype giao diện B | MERGED | 2026-12-22 07:08:52Z |
| #14 | feat/ui-b-interp-der | Duy | Tab Nội suy và Đạo hàm theo giao diện B | MERGED | 2026-12-22 09:12:07Z |
| #15 | feat/ui-b-regression | Thanh | Tab Hồi quy | MERGED | 2026-12-23 02:49:42Z |
| #16 | feat/ui-b-root-team | Duy | Tab Tìm nghiệm và Giới thiệu nhóm | MERGED | 2026-12-23 05:49:30Z |
| #17 | feat/ui-b-integral | Kiên | Tab Tích phân | MERGED | 2026-12-23 10:27:37Z |

## 6.3 Issue

| Issue | Nội dung | Người phụ trách | Trạng thái |
| --- | --- | --- | --- |
| #1 | Tab Tìm nghiệm và Giới thiệu nhóm | Duy | CLOSED 2026-12-23 |
| #2 | Tab Nội suy và Đạo hàm | Nguyên | CLOSED 2026-12-22 |
| #3 | Tab Hồi quy | Thanh | CLOSED 2026-12-23 |
| #4 | Tab Tích phân | Kiên | CLOSED 2026-12-23 |
| #5 | M1 bộ mã tham chiếu | Duy | CLOSED 2026-12-20 |
| #6 | M4 + M5 báo cáo và đánh giá nhóm | Duy | Đang mở |

Tất cả issue do Duy mở. Repo có 30 commit từ 2026-12-20 (commit đầu `67d9575`) đến 2026-12-23 (commit cuối `0d34841`).

## 6.4 Review và nhận xét

Trưởng nhóm review từng PR trước khi merge. Ví dụ tại PR #15, review kiểm tra tĩnh theo `TAB_RECIPES` (đủ 14 component `Reg*`, callback khớp `regressionCallbacks.m`), soi diff `.mlapp` và chạy `run_tests.m` đạt 17/17 trước khi merge.

Quy trình nhánh → PR → review → merge giúp tệp `.mlapp` dạng binary không bị xung đột. Issue được dùng để phân công theo từng thành viên. Nhờ vậy, lịch sử commit cho biết ai làm tab nào và thời điểm merge.

# 7. Đánh giá nhóm (1,0 điểm)

Trạng thái: bản dự thảo, chờ cả 4 thành viên xác nhận.

## 7.1 Phân công nhiệm vụ theo TEAM-PLAN.md

| Thành viên | Tab và phần việc | Nội dung báo cáo |
| --- | --- | --- |
| Lê Phúc Duy | Tab Tìm nghiệm (chia đôi, lặp đơn, Newton, đồ thị); tab Giới thiệu nhóm; điều phối, review và merge | Thuật toán và kết quả cho 3 phương pháp; mô tả sử dụng hai tab; bìa, giới thiệu đề tài, danh sách thành viên; sử dụng GitHub; đánh giá nhóm |
| Đoàn Xuân Nguyên | Tab Nội suy (Newton, Lagrange, dự đoán); tab Đạo hàm (tiến, lùi, trung tâm, dữ liệu và hàm số) | Thuật toán và kết quả cho 5 phương pháp; mô tả sử dụng hai tab |
| Nguyễn Nhật Thanh | Tab Hồi quy (tuyến tính, hàm mũ, mũ e) | Thuật toán và kết quả cho 3 phương pháp; mô tả sử dụng tab; hạn chế và đề xuất khắc phục |
| Đặng Hữu Trung Kiên | Tab Tích phân (hình thang dữ liệu, hình thang hàm số, Simpson 1/3, Simpson 3/8) | Thuật toán và kết quả cho 4 phương pháp; mô tả sử dụng tab |

## 7.2 Công việc thực tế theo lịch sử GitHub

| Thành viên | Công việc đã thực hiện |
| --- | --- |
| Lê Phúc Duy | M1 bộ mã tham chiếu, kiểm thử và hướng dẫn (PR #8); khung app 6 tab (PR #9); chốt giao diện B (PR #12, #13); tab Nội suy và Đạo hàm (PR #14); tab Tìm nghiệm và Giới thiệu nhóm (PR #16); review và merge mọi PR; dịch README/TEAM-PLAN (PR #7); sửa README trực tiếp (commit `7b72ee2`) |
| Đoàn Xuân Nguyên | Bản dựng đầu tab Nội suy/Đạo hàm (PR #10, CLOSED, không merge); tham gia xây dựng giao diện |
| Nguyễn Nhật Thanh | Tab Hồi quy (PR #15, MERGED); bản nháp đầu (PR #11, CLOSED, không merge) |
| Đặng Hữu Trung Kiên | Tab Tích phân (PR #17, MERGED) |

## 7.3 Điểm tự đánh giá dự thảo

Bảng dưới đây là dự thảo, chờ cả 4 thành viên xác nhận.

| Thành viên | Điểm tự đánh giá |
| --- | --- |
| Lê Phúc Duy | 40% |
| Đoàn Xuân Nguyên | 15% |
| Nguyễn Nhật Thanh | 22% |
| Đặng Hữu Trung Kiên | 23% |
| Tổng | 100% |

Mức điểm dựa trên đóng góp merge thật. Nguyên đóng góp phiên bản đầu chưa merge và cùng tham gia xây dựng giao diện. Mức cuối được chốt khi cả 4 thành viên đồng ý theo điều kiện hoàn thành issue #6.

## 7.4 Tự đánh giá nhóm

Điểm mạnh: nhóm hoàn thành đủ 6 tab đúng hạn, kiểm thử tự động đạt 17/17 và quy trình Git có nhánh, pull request, review, merge rõ ràng. Điểm yếu: phân bố công việc lệch vì tệp `.mlapp` dạng binary chỉ cho phép một người sửa tại một thời điểm. Một pull request bị đóng phải dựng lại, làm tăng thời gian phối hợp. Nhóm rút kinh nghiệm tách callback ra tệp `.m` riêng ở phiên bản sau để giảm xung đột.
