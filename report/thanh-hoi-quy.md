# Phần báo cáo — Tab Hồi quy (Nguyễn Nhật Thanh)

## 1. Thuật toán

Cho n điểm dữ liệu (xᵢ, yᵢ). Mọi mô hình đều dựa trên bình phương tối thiểu (least squares). Hệ số xác định:
R² = 1 − Σ(yᵢ − ŷᵢ)² / Σ(yᵢ − ȳ)². (Nếu mọi yᵢ bằng nhau thì R² không xác định.)

### 1.1 Hồi quy tuyến tính y = a₀ + a₁x (`regressLinear`)

- a₁ = (n·Σxᵢyᵢ − Σxᵢ·Σyᵢ) / (n·Σxᵢ² − (Σxᵢ)²)
- a₀ = ȳ − a₁·x̄

### 1.2 Hồi quy hàm mũ y = a·x^b (`regressPower`)

Lấy log₁₀ hai vế: log y = log a + b·log x. Đặt X = log x, Y = log y, ta được bài toán tuyến tính Y = A₀ + b·X.

- b = (n·ΣXY − ΣX·ΣY) / (n·ΣX² − (ΣX)²)
- A₀ = Ȳ − b·X̄, a = 10^A₀
- Điều kiện: x > 0 và y > 0.

### 1.3 Hồi quy mũ e y = a·e^(bx) (`regressExponential`)

Lấy ln hai vế: ln y = ln a + b·x. Đặt Y = ln y, hồi quy tuyến tính Y theo x.

- b = Σ(xᵢ − x̄)(Yᵢ − Ȳ) / Σ(xᵢ − x̄)²
- A₀ = Ȳ − b·x̄, a = e^A₀
- Điều kiện: y > 0.

## 2. Cách sử dụng tab Hồi quy

1. Nhập **Dữ liệu x** và **Dữ liệu y** dạng vector, ví dụ `[1 2 3 4 5 6 7 8 9]` (x và y phải cùng số phần tử, ít nhất 2 điểm, x có ≥ 2 giá trị khác nhau).
2. Chọn **Phương pháp hồi quy**: `Tuyến tính`, `Hàm mũ` hoặc `Mũ e`.
3. Nhập **Giá trị cần dự đoán xq** (một hoặc nhiều giá trị).
4. Nhấn **Tính hồi quy và vẽ đồ thị**.
5. Khung **Kết quả** hiển thị phương trình, R² và các giá trị dự đoán; đồ thị hiển thị điểm dữ liệu và đường hồi quy. Dữ liệu không hợp lệ sẽ hiện thông báo `LỖI: ...`.

## 3. Kết quả và kiểm thử

Dữ liệu: x = [1 2 3 4 5 6 7 8 9], y = [1 1.5 2 3 4 5 8 10 13], xq = 5 (chạy bằng MATLAB R2025b).

| Phương pháp | Phương trình | R² | Dự đoán y(5) |
| --- | --- | --- | --- |
| Tuyến tính | y = −2.01389 + 1.45833·x | 0.914361 | 5.27778 |
| Hàm mũ | y = 0.719503·x^1.17973 | 0.875148 (tuyến tính hóa: 0.930018) | 4.80427 |
| Mũ e | y = 0.775692·e^(0.320576·x) | 0.989737 (tuyến tính hóa: 0.995581) | 3.85311 |

Nhận xét: dữ liệu tăng nhanh dần nên mô hình mũ e khớp nhất (R² cao nhất).

Kiểm thử: `matlab -batch "run('tests/run_tests.m')"` → `regressLinear`, `regressPower`, `regressExponential` đều PASS (17/17). Các test lỗi: x ≤ 0 hoặc y ≤ 0 với hồi quy hàm mũ; y ≤ 0 với hồi quy mũ e.

## 4. Hạn chế và đề xuất khắc phục

| Hạn chế | Đề xuất |
| --- | --- |
| Hàm mũ cần x > 0, y > 0; mũ e cần y > 0 (do lấy logarit) | Dịch dữ liệu (cộng hằng số) hoặc dùng hồi quy phi tuyến trực tiếp (`fminsearch`, `lsqcurvefit`) |
| Hồi quy tuyến tính hóa tối thiểu sai số trên log y, không phải trên y, nên R² trên dữ liệu gốc có thể thấp hơn R² tuyến tính hóa | Hiển thị cả hai R² (đã làm) và dùng hồi quy phi tuyến để tối ưu sai số trên y |
| Nhạy với điểm ngoại lai | Loại ngoại lai hoặc dùng hồi quy bền vững (robust) |
| Chỉ có 3 mô hình; không có đa thức bậc cao | Bổ sung hồi quy đa thức (`polyfit`) và chọn mô hình theo R² |
| Dự đoán ngoài miền dữ liệu (ngoại suy) kém tin cậy | Cảnh báo khi xq nằm ngoài [min x, max x] |
| Nhập dữ liệu thủ công bằng chuỗi | Cho phép nhập từ tệp Excel/CSV |
