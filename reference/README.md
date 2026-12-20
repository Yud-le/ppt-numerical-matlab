# Bản tham chiếu (`reference/`)

Đây là **bản tham chiếu** gồm 18 tệp `.m` của nhóm: 14 hàm phương pháp, 1 hàm định dạng và 3 bộ phân tích đầu vào. Các hàm chỉ dùng MATLAB cơ bản (R2021a trở lên), không cần toolbox, không dùng `eval` hay `str2num` trên dữ liệu người dùng nhập.

**Quy tắc:** mỗi thành viên tự viết lại các hàm phương pháp của tab mình vào `src/`, rồi so kết quả (và kết quả `tests/run_tests.m`) với bản tham chiếu này. Không nộp bản tham chiếu thay cho mã của mình.

## Danh sách tệp

| Tệp | Phương pháp / chức năng | Tab | Thành viên phụ trách |
| --- | --- | --- | --- |
| `rootBisection.m` | Tìm nghiệm bằng phương pháp chia đôi | Tìm nghiệm | Duy |
| `rootFixedPoint.m` | Tìm nghiệm bằng phương pháp lặp đơn `x = g(x)` | Tìm nghiệm | Duy |
| `rootNewton.m` | Tìm nghiệm bằng phương pháp Newton (đạo hàm sai phân trung tâm) | Tìm nghiệm | Duy |
| `interpolateNewton.m` | Nội suy Newton (tỉ sai phân, đa thức dạng khai triển) | Nội suy | Nguyên |
| `interpolateLagrange.m` | Nội suy Lagrange (đa thức dạng khai triển) | Nội suy | Nguyên |
| `formatPolynomial.m` | Định dạng đa thức thành chuỗi (không cần Symbolic Math Toolbox) — **dùng chung** | Nội suy | Nguyên |
| `differentiateData.m` | Đạo hàm từ dữ liệu `x,y` (tiến, lùi, trung tâm) | Đạo hàm | Nguyên |
| `differentiateFunction.m` | Đạo hàm từ hàm số `f(x)` với bước `h` (tiến, lùi, trung tâm) | Đạo hàm | Nguyên |
| `regressLinear.m` | Hồi quy tuyến tính `y = a0 + a1*x` | Hồi quy | Thanh |
| `regressPower.m` | Hồi quy hàm mũ `y = a*x^b` (log-log) | Hồi quy | Thanh |
| `regressExponential.m` | Hồi quy mũ e `y = a*e^(bx)` (log một phía) | Hồi quy | Thanh |
| `integrateTrapezoidData.m` | Tích phân hình thang từ dữ liệu `x,y` | Tích phân | Kiên |
| `integrateTrapezoidFunction.m` | Tích phân hình thang từ hàm số (N khoảng chia) | Tích phân | Kiên |
| `integrateSimpson13.m` | Simpson 1/3 (N chẵn) | Tích phân | Kiên |
| `integrateSimpson38.m` | Simpson 3/8 (N chia hết cho 3) | Tích phân | Kiên |
| `parseNumericVector.m` | Phân tích vector số từ chuỗi — **dùng chung** | Tất cả tab | Dùng chung |
| `parseNumericScalar.m` | Phân tích đúng một số hữu hạn từ chuỗi — **dùng chung** | Tất cả tab | Dùng chung |
| `parseFunctionExpression.m` | Phân tích biểu thức `f(x)` theo danh sách hàm cho phép — **dùng chung** | Tìm nghiệm, Đạo hàm, Tích phân | Dùng chung |

## Ghi chú

- `parseNumericVector.m`, `parseNumericScalar.m`, `parseFunctionExpression.m` và `formatPolynomial.m` là mã dùng chung. Các hàm phương pháp gọi đến chúng, nên khi chép vào thư mục làm việc phải chép đủ cả nhóm này.
- `interpolateNewton.m` và `interpolateLagrange.m` gọi `formatPolynomial.m`.
- Các hàm phương pháp báo lỗi bằng `error(mã_lỗi, thông_điệp)`; giao diện bắt lỗi bằng `try/catch` và hiển thị `err.message`.
