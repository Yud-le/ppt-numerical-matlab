# Ứng dụng MATLAB Phương pháp số

Ứng dụng MATLAB App Designer cho đồ án môn Phương pháp số. Ứng dụng có sáu tab: Tìm nghiệm, Nội suy, Hồi quy, Đạo hàm, Tích phân và tab Giới thiệu nhóm.

## Mở ứng dụng

Mở tệp `.mlapp` trong `app/` bằng MATLAB R2025a hoặc phiên bản mới hơn. Nhấn Run.

Ứng dụng được xây dựng trên MATLAB App Designer và kiểm thử đạt trên MATLAB R2025a Update 1.

## Chạy kiểm thử

Chạy lệnh này trong terminal tại thư mục gốc của kho mã:

```bash
matlab -batch "run('tests/run_tests.m')"
```

Script chạy một assert cho mỗi phương pháp.

## Bố cục kho mã


| Đường dẫn      | Nội dung                                                                        |
| -------------- | ------------------------------------------------------------------------------- |
| `reference/`   | Một hàm MATLAB cho mỗi phương pháp, kèm ba hàm phân tích đầu vào và `formatPolynomial`. |
| `app/`         | Hướng dẫn bố trí tab, mã callback và tệp `.mlapp`.                              |
| `tests/`       | `run_tests.m`, với một assert cho mỗi phương pháp.                              |
| `report/`      | Bản nháp Word cho báo cáo.                                                      |
| `docs/`        | Đề bài dạng PDF.                                                                |
| `TEAM-PLAN.md` | Phân công công việc, các mốc, quy trình làm việc với Git và quy trình kiểm thử. |


## Nhóm


| Thành viên                | Các tab được phụ trách      | Nội dung báo cáo                                                                                                                |
| ------------------------- | --------------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| Lê Phúc Duy (Trưởng nhóm) | Tìm nghiệm, Giới thiệu nhóm | Bìa, giới thiệu đề tài, danh sách thành viên; thuật toán và kết quả cho tab Tìm nghiệm; sử dụng GitHub; phụ trách đánh giá nhóm |
| Đoàn Xuân Nguyên          | Nội suy, Đạo hàm            | Thuật toán và kết quả cho cả hai tab                                                                                            |
| Nguyễn Nhật Thanh         | Hồi quy                     | Thuật toán và kết quả; hạn chế và đề xuất khắc phục                                                                             |
| Đặng Hữu Trung Kiên       | Tích phân                   | Thuật toán và kết quả cho tab                                                                                                   |


Tất cả thành viên viết phần mô tả cách sử dụng ứng dụng cho các tab của mình. 

Xem [TEAM-PLAN.md](TEAM-PLAN.md) để biết đầy đủ phân công công việc, các mốc, quy trình làm việc với Git và quy trình kiểm thử.
