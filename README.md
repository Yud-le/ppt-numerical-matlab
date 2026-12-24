# Ứng dụng MATLAB Thực hành Phương pháp tính

Ứng dụng MATLAB App Designer cho đồ án môn Thực hành Phương pháp tính. Ứng dụng có sáu tab: Tìm nghiệm, Nội suy, Hồi quy, Đạo hàm, Tích phân và tab Giới thiệu nhóm.

## Mở ứng dụng

Mở tệp `.mlapp` trong `app/` bằng MATLAB R2025a hoặc phiên bản mới hơn. Nhấn Run.

Nếu tải ứng dụng từ mục Releases của GitHub, giải nén tệp zip, giữ nguyên cấu trúc thư mục, rồi mở tệp `app/NumericalMethodsApp.mlapp`. Ứng dụng cần thư mục `reference/` nằm cạnh `app/`, nên không tách riêng tệp `.mlapp`.

Ứng dụng được xây dựng trên MATLAB App Designer và kiểm thử đạt trên MATLAB R2025a Update 1.

## Chạy kiểm thử

Chạy lệnh này trong terminal tại thư mục gốc của kho mã:

```bash
matlab -batch "run('tests/run_tests.m')"
```

Script chạy một nhóm assert cho mỗi phương pháp (gồm cả các trường hợp biên).

## Bố cục kho mã


| Đường dẫn      | Nội dung                                                                        |
| -------------- | ------------------------------------------------------------------------------- |
| `reference/`   | Một hàm MATLAB cho mỗi phương pháp, kèm ba hàm phân tích đầu vào và `formatPolynomial`. |
| `app/`         | Hướng dẫn bố trí tab, mã callback và tệp `.mlapp`.                              |
| `tests/`       | `run_tests.m`, với một nhóm assert cho mỗi phương pháp.                              |
| `report/`      | Bản nháp Word cho báo cáo.                                                      |
| `docs/`        | Đề bài dạng PDF.                                                                |
| `TEAM-PLAN.md` | Phân công công việc, các mốc, quy trình làm việc với Git và quy trình kiểm thử. |


## Nhóm


| Thành viên                | Các tab được phụ trách      | Nội dung báo cáo                                                                                                                |
| ------------------------- | --------------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| Lê Phúc Duy (Trưởng nhóm) | Tìm nghiệm, Giới thiệu nhóm | Thuật toán và kết quả cho tab Tìm nghiệm, phụ trách đánh giá nhóm và viết báo cáo tổng|
| Đoàn Xuân Nguyên          | Nội suy, Đạo hàm            | Thuật toán và kết quả cho cả hai tab Nội suy và Đạo hàm                                                                                            |
| Nguyễn Nhật Thanh         | Hồi quy                     | Thuật toán và kết quả cho tab Hồi quy                                                                           |
| Đặng Hữu Trung Kiên       | Tích phân                   | Thuật toán và kết quả cho tab Tích phân                                                                                                  |


Xem [TEAM-PLAN.md](TEAM-PLAN.md) để biết đầy đủ phân công công việc, các mốc, quy trình làm việc với Git và quy trình kiểm thử.
