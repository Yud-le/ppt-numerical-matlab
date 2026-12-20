# Bản tham chiếu (`reference/`)

Đây là bộ mã tham chiếu gồm 18 tệp `.m`: 14 hàm phương pháp, 1 hàm định dạng và 3 bộ phân tích đầu vào. Các hàm chỉ dùng MATLAB cơ bản (R2021a trở lên), không cần toolbox, không dùng `eval` hay `str2num` trên dữ liệu người dùng nhập.

**Nguồn gốc:** 10 hàm dựa trên mã ôn thi của trưởng nhóm (Duy), hiệu chỉnh để chạy trong app (bỏ Symbolic Toolbox, thêm đầu ra hiển thị, chặn lỗi tiếng Việt); 4 hàm còn lại (mũ e, đạo hàm từ dữ liệu, hình thang từ dữ liệu, Simpson 3/8) và các hàm parse giữ từ bản trước.

**Quy trình làm việc:** mỗi thành viên dùng và hiệu chỉnh các hàm trong `reference/` cho tab của mình: tích hợp vào `.mlapp`, sửa lỗi khi kiểm thử, viết báo cáo.

## Danh sách tệp

Các tệp trong thư mục con ghi kèm đường dẫn thư mục con; các tệp parse nằm trực tiếp ở gốc `reference/`.

| Tệp | Phương pháp / chức năng | Tab | Thành viên phụ trách | Nguồn |
| --- | --- | --- | --- | --- |
| `rootFinding/rootBisection.m` | Tìm nghiệm bằng phương pháp chia đôi (chấp nhận nghiệm đúng tại đầu mút) | Tìm nghiệm | Duy | Mã ôn thi của Duy (hiệu chỉnh) |
| `rootFinding/rootFixedPoint.m` | Lặp đơn `x = g(x)` trên `[a, b]`, chọn `x0` theo dấu `f(a)·f(b)` | Tìm nghiệm | Duy | Mã ôn thi của Duy (hiệu chỉnh) |
| `rootFinding/rootNewton.m` | Newton tiếp tuyến với đạo hàm sai phân trung tâm | Tìm nghiệm | Duy | Mã ôn thi của Duy (hiệu chỉnh: bỏ `syms`) |
| `interpolation/interpolateNewton.m` | Nội suy Newton (tỉ sai phân), trả giá trị, hệ số đa thức, chuỗi hiển thị | Nội suy | Nguyên | Mã ôn thi của Duy (hiệu chỉnh) |
| `interpolation/interpolateLagrange.m` | Nội suy Lagrange, trả giá trị, hệ số đa thức, chuỗi hiển thị | Nội suy | Nguyên | Mã ôn thi của Duy (hiệu chỉnh) |
| `interpolation/formatPolynomial.m` | Định dạng đa thức thành chuỗi — **dùng chung** | Nội suy | Nguyên | Giữ từ bản trước |
| `derivative/differentiateData.m` | Đạo hàm từ dữ liệu `x,y` (tiến, lùi, trung tâm) | Đạo hàm | Nguyên | Giữ từ bản trước |
| `derivative/differentiateFunction.m` | Đạo hàm hàm số `f(x)` tại `x`, trả về xấp xỉ tiến, lùi, trung tâm | Đạo hàm | Nguyên | Mã ôn thi của Duy (hiệu chỉnh) |
| `regression/regressLinear.m` | Hồi quy tuyến tính `y = a0 + a1*x`, trả thêm `R^2` | Hồi quy | Thanh | Mã ôn thi của Duy (hiệu chỉnh) |
| `regression/regressPower.m` | Hồi quy hàm mũ `y = a*x^b` (log10), trả thêm `R^2`; báo lỗi khi `x <= 0` hoặc `y <= 0` | Hồi quy | Thanh | Mã ôn thi của Duy (hiệu chỉnh) |
| `regression/regressExponential.m` | Hồi quy mũ e `y = a*e^(bx)` (log một phía) | Hồi quy | Thanh | Giữ từ bản trước |
| `integral/integrateTrapezoidData.m` | Tích phân hình thang từ dữ liệu `x,y` | Tích phân | Kiên | Giữ từ bản trước |
| `integral/integrateTrapezoidFunction.m` | Tích phân hình thang từ hàm số (`N` khoảng chia) | Tích phân | Kiên | Mã ôn thi của Duy (hiệu chỉnh) |
| `integral/integrateSimpson13.m` | Simpson 1/3 (`N` chẵn) | Tích phân | Kiên | Mã ôn thi của Duy (hiệu chỉnh) |
| `integral/integrateSimpson38.m` | Simpson 3/8 (`N` chia hết cho 3) | Tích phân | Kiên | Giữ từ bản trước |
| `parseNumericVector.m` | Phân tích vector số từ chuỗi — **dùng chung** | Tất cả tab | Dùng chung | Giữ từ bản trước |
| `parseNumericScalar.m` | Phân tích đúng một số hữu hạn từ chuỗi — **dùng chung** | Tất cả tab | Dùng chung | Giữ từ bản trước |
| `parseFunctionExpression.m` | Phân tích biểu thức `f(x)` theo danh sách hàm cho phép — **dùng chung** | Tìm nghiệm, Đạo hàm, Tích phân | Dùng chung | Giữ từ bản trước |

## Ghi chú

- 10 hàm dựa trên mã ôn thi của trưởng nhóm: `rootBisection`, `rootFixedPoint`, `rootNewton`, `interpolateNewton`, `interpolateLagrange`, `regressLinear`, `regressPower`, `differentiateFunction`, `integrateTrapezoidFunction`, `integrateSimpson13`.
- `parseNumericVector.m`, `parseNumericScalar.m`, `parseFunctionExpression.m` và `formatPolynomial.m` là mã dùng chung. Các hàm phương pháp gọi đến chúng, nên khi chép vào thư mục làm việc phải chép đủ cả nhóm này.
- `interpolateNewton.m` và `interpolateLagrange.m` trả về struct gồm `value`, `polyCoeffs`, `polyText` (dùng `formatPolynomial`); `regressLinear.m` và `regressPower.m` trả về struct có `r2`.
- `differentiateFunction(f, x, h)` trả về ba giá trị `[df_tien, df_lui, df_trungtam]`; `rootFixedPoint(f, g, a, b, tol)` trả về `[root, iterations, converged]`.
- Các hàm phương pháp báo lỗi bằng `error(mã_lỗi, thông_điệp)`; giao diện bắt lỗi bằng `try/catch` và hiển thị `err.message`.

Lưu ý: các hàm không tự kiểm tra dữ liệu đầu vào — việc kiểm tra nằm ở callback của app; gọi trực tiếp cần dữ liệu hợp lệ.
