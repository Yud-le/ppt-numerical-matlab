# Kế hoạch nhóm

## Tóm tắt dự án

Dự án này xây dựng một ứng dụng MATLAB App Designer cho các phương pháp số. Ứng dụng có sáu tab: Tìm nghiệm, Nội suy, Hồi quy, Đạo hàm, Tích phân và tab Giới thiệu nhóm. Đề bài: [DoAnPPT_Matlab 2023.pdf](docs/DoAnPPT_Matlab%202023.pdf).

## Sản phẩm bàn giao và cách chấm điểm

Ứng dụng chiếm 70% điểm. Báo cáo Word chiếm 30%.


| Sản phẩm bàn giao            | Cách chấm điểm                                                                                                             |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| Ứng dụng MATLAB App Designer | 25 tiêu chí, mỗi tiêu chí 0,4 điểm. Mỗi phương pháp phải nằm trong một hàm riêng (tiêu chí 25). Cả sáu tab phải hoạt động. |
| Báo cáo Word                 | Tổng 10 điểm, theo bảng dưới đây.                                                                                          |



| Phần báo cáo                                                                                                         | Điểm |
| -------------------------------------------------------------------------------------------------------------------- | ---- |
| Bìa, giới thiệu đề tài và danh sách thành viên                                                                       | 1,0  |
| Trình bày thuật toán cho từng phương pháp                                                                            | 2,5  |
| Mô tả cách sử dụng ứng dụng                                                                                          | 1,5  |
| Kết quả và kiểm thử cho từng phương pháp                                                                             | 2,0  |
| Hạn chế và đề xuất khắc phục                                                                                         | 1,0  |
| Sử dụng GitHub                                                                                                       | 1,0  |
| Đánh giá nhóm: phân công nhiệm vụ, công việc của từng thành viên, điểm tự đánh giá và tự đánh giá nhóm với tổng 100% | 1,0  |


## Phân công công việc

Tất cả thành viên viết phần thuật toán và kết quả cho các phương pháp của mình. Tất cả thành viên cũng viết phần mô tả cách sử dụng ứng dụng cho các tab của mình. Duy có 3 phương pháp, Nguyên có 5, Thanh có 3 và Kiên có 4. Duy đảm nhận điều phối, phần bìa, mục sử dụng GitHub và phụ trách đánh giá nhóm. Khối lượng công việc xấp xỉ bằng nhau. Mỗi thành viên dùng và hiệu chỉnh các hàm trong `reference/` cho tab của mình: tích hợp vào `.mlapp`, sửa lỗi khi kiểm thử, viết báo cáo. Trưởng nhóm cung cấp bộ mã tham chiếu (dựa trên mã ôn thi của mình). 


| Thành viên                | Các tab và phần việc ứng dụng được phụ trách                                                                                                                                                   | Các phần báo cáo                                                                                                                                                                                  | Điều phối và công việc khác                                                                  |
| ------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| Lê Phúc Duy (Trưởng nhóm) | Tab Tìm nghiệm: phương pháp chia đôi, phương pháp lặp đơn, phương pháp Newton và đồ thị hàm số. Tab Giới thiệu nhóm.                                                                           | Thuật toán và kết quả cho 3 phương pháp; mô tả cách sử dụng ứng dụng cho cả hai tab; bìa, giới thiệu đề tài, danh sách thành viên; sử dụng GitHub; phụ trách đánh giá nhóm với tất cả thành viên. | Thiết lập khung repo và trình chạy kiểm thử. Tích hợp các đóng góp. Xem xét và merge các PR. |
| Đoàn Xuân Nguyên          | Tab Nội suy: đa thức nội suy Newton và đa thức nội suy Lagrange, mỗi đa thức có dự đoán giá trị. Tab Đạo hàm: các xấp xỉ tiến, xấp xỉ lùi và xấp xỉ trung tâm từ dữ liệu x,y và từ một hàm số. | Thuật toán và kết quả cho 5 phương pháp; mô tả cách sử dụng ứng dụng cho cả hai tab.                                                                                                              | Không.                                                                                       |
| Nguyễn Nhật Thanh         | Tab Hồi quy: hồi quy tuyến tính, hàm mũ (y = a·x^b) và mũ e (y = a·e^(bx)).                                                                                                                    | Thuật toán và kết quả cho 3 phương pháp; mô tả cách sử dụng ứng dụng cho tab Hồi quy; hạn chế và đề xuất khắc phục.                                                                               | Không.                                                                                       |
| Đặng Hữu Trung Kiên       | Tab Tích phân: phương pháp hình thang từ dữ liệu, phương pháp hình thang từ một hàm số, Simpson 1/3 và Simpson 3/8.                                                                            | Thuật toán và kết quả cho 4 phương pháp; mô tả cách sử dụng ứng dụng cho tab Tích phân.                                                                                                           | Không.                                                                                       |


## Các mốc

Không đặt mốc thời gian. Các mốc được thực hiện theo thứ tự.


| Mốc                                                                 | Phụ trách                                          | Hoàn thành khi                                                                                                                                                                                                                                                          |
| ------------------------------------------------------------------- | -------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| M1: Mã nguồn trung tâm và hướng dẫn bố trí tab sẵn sàng             | Trưởng nhóm tích hợp. Tất cả thành viên đóng góp.  | Thư mục `reference/` có bản tham chiếu: một hàm cho mỗi phương pháp. `app/callbacks/` có mã callback cho tất cả các tab. `app/TAB_RECIPES.md` cung cấp bố cục, tên thành phần, kiểu và vị trí cho từng tab. `tests/run_tests.m` có một nhóm assert cho mỗi phương pháp và tất cả kiểm thử đạt trên `main`. |
| M2: Mỗi thành viên dựng các tab được phụ trách và vượt qua kiểm thử | Tất cả thành viên                                  | Mỗi thành viên dùng các hàm trong `reference/` cho tab của mình, hiệu chỉnh khi cần, rồi dựng tab trong `.mlapp` theo bố cục trong hướng dẫn và các callback đã dán. Thành viên kiểm thử tab trong App Designer, chạy `tests/run_tests.m` và dán kết quả vào pull request của tab. Điều phối viên merge từng pull request của tab.       |
| M3: `.mlapp` tích hợp                                               | Trưởng nhóm                                        | Cả sáu tab nằm trong một tệp `app/*.mlapp` duy nhất trên `main`. `tests/run_tests.m` đạt. Kiểm thử thủ công mọi tab đều hoạt động.                                                                                                                                      |
| M4: Các phần báo cáo được merge                                     | Tất cả thành viên viết. Trưởng nhóm merge.         | Bản nháp báo cáo có bìa, giới thiệu đề tài, danh sách thành viên, các phần thuật toán và kết quả, cách sử dụng ứng dụng, hạn chế và sử dụng GitHub. Các thành viên xác nhận phần của mình.                                                                              |
| M5: Hoàn tất đánh giá nhóm                                          | Trưởng nhóm phụ trách. Tất cả thành viên xác nhận. | Phần đánh giá liệt kê phân công nhiệm vụ, công việc của từng thành viên, điểm tự đánh giá của cả 4 thành viên và phần tự đánh giá nhóm với tổng các thành viên là 100%. Tất cả thành viên đồng ý với các mức điểm. Trưởng nhóm thêm phần này vào báo cáo.              |


## Quy trình làm việc với Git

1. Làm việc trong kho GitHub công khai `ppt-numerical-matlab`. Nhánh `main` được bảo vệ theo quy ước. Không push trực tiếp lên `main`.
2. Pull nhánh `main` mới nhất trước khi tạo branch. Dùng một branch cho mỗi tab, ví dụ `feat/root-finding-tab` hoặc `feat/integral-tab`. Dùng `docs/<section>` cho công việc chỉ sửa báo cáo.
3. Dùng `feat:` cho hàm, callback hoặc tab mới, `fix:` cho sửa lỗi và `docs:` cho thay đổi báo cáo hoặc Markdown.
4. Mở một pull request (PR) khi tab hoặc phần báo cáo sẵn sàng. Dán kết quả của `tests/run_tests.m` vào phần mô tả PR.
5. Trưởng nhóm xem xét từng PR và merge vào `main` sau khi các kiểm thử đạt. Các thành viên khác không tự merge PR của mình.
6. Tại mỗi thời điểm, chỉ một PR đang mở được phép sửa tệp `.mlapp`. Git không thể merge hai chỉnh sửa trên tệp này. Pull `main` trước mỗi lần sửa và commit tệp `.mlapp` trong cùng branch. Chờ điều phối viên merge PR đang mở trước khi thành viên tiếp theo sửa tệp.
7. Nếu Git báo xung đột trên tệp `.mlapp`, không tự merge thủ công. Yêu cầu điều phối viên giữ phiên bản đã merge. Sau đó thực hiện lại các chỉnh sửa giao diện của bạn trên một branch mới từ `main`.

## Quy trình kiểm thử

Chạy lệnh này từ thư mục gốc của kho mã trong một terminal có MATLAB trên PATH:

```bash
matlab -batch "run('tests/run_tests.m')"
```

Script thêm thư mục `reference/` vào đường dẫn MATLAB (đổi sang `src/` khi nhóm đã có mã riêng). Mỗi nhóm kiểm thử tương ứng với một phương pháp.

- Nếu tất cả kiểm thử đạt, dán kết quả lệnh vào phần mô tả PR.
- Nếu một kiểm thử không đạt, sửa phương pháp trên cùng branch. Chạy lại lệnh và dán kết quả mới.
- Không yêu cầu merge khi vẫn còn kiểm thử không đạt.
- Script không kiểm thử các thành phần điều khiển của App Designer. Kiểm thử tab được phụ trách trong App Designer trước khi mở PR.

## Bố cục kho mã dự kiến

```text
ppt-numerical-matlab/
├── reference/            # bản tham chiếu dựa trên mã ôn thi của trưởng nhóm; thành viên dùng và hiệu chỉnh cho tab của mình
│   ├── rootFinding/      # chia đôi, lặp đơn, Newton
│   ├── interpolation/    # nội suy Newton, Lagrange và formatPolynomial
│   ├── regression/       # hồi quy tuyến tính, hàm mũ, mũ e
│   ├── derivative/       # đạo hàm từ dữ liệu và từ hàm số
│   ├── integral/         # hình thang (dữ liệu, hàm số), Simpson 1/3 và 3/8
│   ├── parseNumericVector.m
│   ├── parseNumericScalar.m
│   └── parseFunctionExpression.m
├── src/
│   ├── rootFinding/      # phương pháp chia đôi, phương pháp lặp đơn, phương pháp Newton
│   ├── interpolation/    # đa thức nội suy Newton và Lagrange
│   ├── regression/       # hồi quy tuyến tính, hàm mũ, mũ e
│   ├── derivative/       # xấp xỉ tiến, xấp xỉ lùi, xấp xỉ trung tâm
│   └── integral/         # phương pháp hình thang từ dữ liệu và hàm số, Simpson 1/3 và 3/8
├── app/
│   ├── TAB_RECIPES.md    # hướng dẫn bố trí từng tab, tên thành phần, callback
│   ├── callbacks/        # mã callback cho từng tab, sẵn sàng để dán
│   └── *.mlapp           # tệp App Designer
├── tests/
│   └── run_tests.m       # một nhóm assert cho mỗi phương pháp
├── report/               # bản nháp Word cho các phần báo cáo và báo cáo cuối cùng
├── docs/
│   └── DoAnPPT_Matlab 2023.pdf
├── TEAM-PLAN.md
└── README.md
```
