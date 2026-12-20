# Hướng dẫn dựng các tab trong App Designer

Tài liệu này mô tả cách dựng ứng dụng `.mlapp` gồm 6 tab, tên thành phần, vị trí và thuộc tính. Mã callback hoàn chỉnh nằm trong `app/callbacks/`; mỗi hàm trong đó dán vào đúng callback trong Code View.

## 1. Tạo app mới và TabGroup

1. Mở MATLAB R2021a trở lên → **App Designer** → **Blank App**.
2. Lưu app vào `app/`, ví dụ `app/NumericalMethodsApp.mlapp` (tên tệp do nhóm chọn, giữ trong thư mục `app/`).
3. Trong **Component Browser**, chọn `app.UIFigure`, đặt:
   - `Name`: `Ứng dụng Phương pháp tính - Lớp 24DTV_DKD3`
   - `Position`: `[100 100 900 600]`
4. Kéo một **Tab Group** vào canvas, đổi tên thành `TabGroupMain`, đặt `Position` = `[0 0 900 600]`.
5. Tạo đúng 6 tab con trong `TabGroupMain`. Đổi `Title` của từng tab chính xác như sau (tên đối tượng tab có thể để mặc định hoặc đặt như cột "Tên gợi ý"):

| Thứ tự | Title (bắt buộc đúng) | Tên gợi ý |
| --- | --- | --- |
| 1 | `Tìm nghiệm` | `TabRoot` |
| 2 | `Nội suy` | `TabInterp` |
| 3 | `Hồi quy` | `TabReg` |
| 4 | `Đạo hàm` | `TabDer` |
| 5 | `Tích phân` | `TabInt` |
| 6 | `Giới thiệu nhóm` | `TabTeam` |

6. Chọn tab hiển thị đầu tiên là tab `Tìm nghiệm` (`TabGroupMain.SelectedTab = app.TabRoot`).

### Quy tắc đặt tên thành phần (quan trọng)

- Mọi tên trong cột **Tên chính xác** của các bảng bên dưới là tên thành phần trong **Component Browser**.
- Đổi tên thành phần (double-click tên mặc định như `EditField`, `Button`, `Axes`, `DropDown`, `TextArea`, `Label`, `Panel`) **trước khi** thêm callback.
- Mã callback truy cập thành phần bằng `app.<Tên>`. Nếu tên trong App Designer lệch dù một ký tự, MATLAB báo lỗi kiểu `Unrecognized property 'RootEditFunc' for class 'NumericalMethodsApp'`.
- Vị trí `[x y width height]` tính bằng pixel, gốc toạ độ ở **góc dưới bên trái** của thành phần cha (tab hoặc panel). Các bảng ghi vị trí con theo gốc của panel cha; có thể chỉnh nhẹ vị trí nhưng giữ nguyên tên.

### Đưa các hàm phương pháp vào đường dẫn

Callback gọi các hàm trong `reference/` (`rootBisection`, `parseFunctionExpression`, ...). Có hai cách:

- **Khuyến nghị:** dán `startupFcn` trong `app/callbacks/introCallbacks.m` vào callback `StartupFcn` của app. Hàm này tự thêm `../reference` và `../src` (nếu tồn tại) cùng các thư mục con vào đường dẫn MATLAB bằng `genpath`, tính từ thư mục chứa tệp `.mlapp`. Khi nhóm chuyển sang dùng mã riêng trong `src/` (M2/M3), không cần sửa callback.
- **Thay thế:** chép các tệp `.m` cần dùng vào thư mục `app/` hoặc thêm chúng làm hàm của app trong App Designer.

Lưu ý: các tệp trong `app/callbacks/` là tệp văn bản để sao chép, **không chạy trực tiếp** và không đặt chúng trong đường dẫn MATLAB.

### Cách dán callback

1. Trong **Design View**, chọn thành phần (ví dụ nút `RootBtnRun`).
2. Mở tab **Callbacks** (hoặc chuột phải → **Callbacks**) → chọn `ButtonPushedFcn` → **Add ButtonPushedFcn callback**.
3. App Designer tạo hàm tên `<Tên>Pushed(app, event)`. Nếu đã đặt tên thành phần đúng, tên hàm trùng với tên trong tệp callback.
4. Xoá thân hàm mẫu và dán toàn bộ thân hàm tương ứng từ `app/callbacks/*.m`.
5. Với `StartupFcn`: trong **Code View** → **Callbacks** → `StartupFcn` → **Add StartupFcn callback**, dán thân hàm `startupFcn` từ `introCallbacks.m`.

## 2. Tab `Tìm nghiệm` — `Root*`

Callback: `app/callbacks/rootFindingCallbacks.m` (`RootBtnRunPushed`, `RootBtnPlotPushed`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `RootPanelInput` | `[10 10 355 545]` | Title: `Nhập liệu`, FontSize 12 | Khung nhập liệu bên trái |
| Panel | `RootPanelPlot` | `[375 10 495 545]` | Title: `Đồ thị hàm số`, FontSize 12 | Khung đồ thị bên phải |
| Label | `RootLabelFunc` | `[15 510 325 20]` | Text: `Phương trình f(x) = 0:`, FontWeight bold | Nhãn ô nhập f(x) |
| EditField (text) | `RootEditFunc` | `[15 482 325 28]` | Value: `x^3 - x - 1`, FontName Consolas | Biểu thức f(x) — dùng cho cả Chia đôi, Newton và Lặp |
| Label | `RootLabelG` | `[15 450 325 20]` | Text: `Hàm lặp g(x) (cho phương pháp Lặp):`, FontWeight bold | Nhãn ô nhập g(x) |
| EditField (text) | `RootEditG` | `[15 422 325 28]` | Value: `(x + 1)^(1/3)`, FontName Consolas | Hàm lặp g(x) cho phương pháp Lặp |
| Label | `RootLabelA` | `[15 390 90 20]` | Text: `Cận dưới a:` | Nhãn cận dưới |
| EditField (numeric) | `RootEditA` | `[15 362 90 26]` | Value: `1` | Cận dưới a của khoảng |
| Label | `RootLabelB` | `[120 390 90 20]` | Text: `Cận trên b:` | Nhãn cận trên |
| EditField (numeric) | `RootEditB` | `[120 362 90 26]` | Value: `2` | Cận trên b của khoảng |
| Label | `RootLabelTol` | `[225 390 115 20]` | Text: `Sai số:` | Nhãn sai số |
| EditField (numeric) | `RootEditTol` | `[225 362 115 26]` | Value: `1e-6` | Sai số cho phép tol |
| Label | `RootLabelX0` | `[15 330 325 20]` | Text: `Điểm bắt đầu x0 (bỏ trống = trung điểm [a,b]):`, FontWeight bold | Nhãn điểm bắt đầu |
| EditField (text) | `RootEditX0` | `[15 302 130 28]` | Value: `''` | x0 cho Lặp/Newton; bỏ trống thì lấy trung điểm [a,b] |
| Label | `RootLabelMethod` | `[15 270 220 20]` | Text: `Phương pháp tìm nghiệm:`, FontWeight bold | Nhãn chọn phương pháp |
| DropDown | `RootDropMethod` | `[15 242 180 30]` | Items: `{'Chia đôi', 'Lặp', 'Newton tiếp tuyến'}`, Value: `Chia đôi` | Chọn phương pháp tìm nghiệm |
| Button | `RootBtnRun` | `[15 190 150 34]` | Text: `Tìm nghiệm`, ButtonPushedFcn: `RootBtnRunPushed` | Tính nghiệm và vẽ đồ thị |
| Button | `RootBtnPlot` | `[190 190 150 34]` | Text: `Vẽ đồ thị`, ButtonPushedFcn: `RootBtnPlotPushed` | Vẽ đồ thị hàm số trên [a,b] |
| Label | `RootLabelResult` | `[15 160 325 20]` | Text: `Kết quả:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `RootAreaResult` | `[15 20 325 130]` | Editable: off, FontName Consolas, FontSize 10 | Hiển thị kết quả hoặc lỗi |
| UIAxes | `RootAxes` | `[15 15 465 510]` *(trong `RootPanelPlot`)* | XLabel `x`, YLabel `f(x)`, grid on | Vẽ đồ thị f(x), g(x)-x, đường y=0 và nghiệm |

## 3. Tab `Nội suy` — `Interp*`

Callback: `app/callbacks/interpolationCallbacks.m` (`InterpBtnRunPushed`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `InterpPanelInput` | `[10 10 355 545]` | Title: `Nhập liệu nội suy`, FontSize 12 | Khung nhập liệu |
| Panel | `InterpPanelPlot` | `[375 10 495 545]` | Title: `Đồ thị nội suy`, FontSize 12 | Khung đồ thị |
| Label | `InterpLabelX` | `[15 510 325 20]` | Text: `Dữ liệu x:`, FontWeight bold | Nhãn dữ liệu x |
| EditField (text) | `InterpEditX` | `[15 482 325 28]` | Value: `[0.1 0.2 0.3 0.4]`, FontName Consolas | Danh sách nút x |
| Label | `InterpLabelY` | `[15 450 325 20]` | Text: `Dữ liệu y:`, FontWeight bold | Nhãn dữ liệu y |
| EditField (text) | `InterpEditY` | `[15 422 325 28]` | Value: `[0.09983 0.19867 0.29552 0.38942]`, FontName Consolas | Giá trị y tại các nút x |
| Label | `InterpLabelMethod` | `[15 390 220 20]` | Text: `Phương pháp nội suy:`, FontWeight bold | Nhãn chọn phương pháp |
| DropDown | `InterpDropMethod` | `[15 362 180 30]` | Items: `{'Newton', 'Lagrange'}`, Value: `Newton` | Chọn phương pháp nội suy |
| Label | `InterpLabelXq` | `[15 330 325 20]` | Text: `Giá trị cần nội suy xq:`, FontWeight bold | Nhãn điểm cần nội suy |
| EditField (text) | `InterpEditXq` | `[15 302 325 28]` | Value: `0.14`, FontName Consolas | Một hoặc nhiều giá trị xq |
| Button | `InterpBtnRun` | `[15 250 325 34]` | Text: `Tính nội suy và vẽ đồ thị`, ButtonPushedFcn: `InterpBtnRunPushed` | Tính nội suy và vẽ đồ thị |
| Label | `InterpLabelResult` | `[15 220 325 20]` | Text: `Kết quả:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `InterpAreaResult` | `[15 20 325 190]` | Editable: off, FontName Consolas, FontSize 10 | Hiển thị đa thức, giá trị nội suy hoặc lỗi |
| UIAxes | `InterpAxes` | `[15 15 465 510]` *(trong `InterpPanelPlot`)* | XLabel `x`, YLabel `y`, grid on | Vẽ dữ liệu, đa thức nội suy và điểm xq |

## 4. Tab `Hồi quy` — `Reg*`

Callback: `app/callbacks/regressionCallbacks.m` (`RegBtnRunPushed`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `RegPanelInput` | `[10 10 355 545]` | Title: `Nhập liệu hồi quy`, FontSize 12 | Khung nhập liệu |
| Panel | `RegPanelPlot` | `[375 10 495 545]` | Title: `Đồ thị hồi quy`, FontSize 12 | Khung đồ thị |
| Label | `RegLabelX` | `[15 510 325 20]` | Text: `Dữ liệu x:`, FontWeight bold | Nhãn dữ liệu x |
| EditField (text) | `RegEditX` | `[15 482 325 28]` | Value: `[1 2 3 4 5 6 7 8 9]`, FontName Consolas | Danh sách x |
| Label | `RegLabelY` | `[15 450 325 20]` | Text: `Dữ liệu y:`, FontWeight bold | Nhãn dữ liệu y |
| EditField (text) | `RegEditY` | `[15 422 325 28]` | Value: `[1 1.5 2 3 4 5 8 10 13]`, FontName Consolas | Danh sách y |
| Label | `RegLabelMethod` | `[15 390 220 20]` | Text: `Phương pháp hồi quy:`, FontWeight bold | Nhãn chọn phương pháp |
| DropDown | `RegDropMethod` | `[15 362 180 30]` | Items: `{'Tuyến tính', 'Hàm mũ', 'Mũ e'}`, Value: `Tuyến tính` | Chọn phương pháp hồi quy |
| Label | `RegLabelXq` | `[15 330 325 20]` | Text: `Giá trị cần dự đoán xq:`, FontWeight bold | Nhãn điểm dự đoán |
| EditField (text) | `RegEditXq` | `[15 302 325 28]` | Value: `5`, FontName Consolas | Một hoặc nhiều giá trị xq cần dự đoán |
| Button | `RegBtnRun` | `[15 250 325 34]` | Text: `Tính hồi quy và vẽ đồ thị`, ButtonPushedFcn: `RegBtnRunPushed` | Tính hồi quy và vẽ đồ thị |
| Label | `RegLabelResult` | `[15 220 325 20]` | Text: `Kết quả:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `RegAreaResult` | `[15 20 325 190]` | Editable: off, FontName Consolas, FontSize 10 | Hiển thị phương trình, R², dự đoán hoặc lỗi |
| UIAxes | `RegAxes` | `[15 15 465 510]` *(trong `RegPanelPlot`)* | XLabel `x`, YLabel `y`, grid on | Vẽ dữ liệu và đường hồi quy |

## 5. Tab `Đạo hàm` — `Der*`

Callback: `app/callbacks/derivativeCallbacks.m` (`DerBtnRunPushed`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `DerPanelInput` | `[10 10 360 545]` | Title: `Nhập liệu đạo hàm`, FontSize 12 | Khung nhập liệu |
| Panel | `DerPanelResult` | `[375 10 495 545]` | Title: `Kết quả`, FontSize 12 | Khung kết quả và đồ thị |
| Label | `DerLabelSource` | `[15 510 330 20]` | Text: `Nguồn dữ liệu:`, FontWeight bold | Nhãn chọn nguồn |
| DropDown | `DerDropSource` | `[15 482 220 30]` | Items: `{'Dữ liệu x,y', 'Hàm số'}`, Value: `Dữ liệu x,y` | Chọn dữ liệu bảng hay hàm số |
| Label | `DerLabelX` | `[15 448 330 20]` | Text: `Dữ liệu x (tăng dần, không trùng):`, FontWeight bold | Nhãn dữ liệu x |
| EditField (text) | `DerEditX` | `[15 420 330 28]` | Value: `[0.1 0.3 0.5 0.7 0.9]`, FontName Consolas | Các nút x tăng dần |
| Label | `DerLabelY` | `[15 386 330 20]` | Text: `Dữ liệu y:`, FontWeight bold | Nhãn dữ liệu y |
| EditField (text) | `DerEditY` | `[15 358 330 28]` | Value: `[0.1002 0.3047 0.5236 0.7754 1.1198]`, FontName Consolas | Giá trị y tương ứng |
| Label | `DerLabelFunc` | `[15 324 330 20]` | Text: `Hoặc hàm số f(x):`, FontWeight bold | Nhãn biểu thức hàm số |
| EditField (text) | `DerEditFunc` | `[15 296 330 28]` | Value: `sin(x)`, FontName Consolas | Biểu thức f(x) khi nguồn là Hàm số |
| Label | `DerLabelH` | `[15 262 110 20]` | Text: `Bước h:`, FontWeight bold | Nhãn bước h |
| EditField (numeric) | `DerEditH` | `[15 234 110 26]` | Value: `1e-3` | Bước h cho nguồn Hàm số |
| Label | `DerLabelX0` | `[180 262 160 20]` | Text: `Điểm x0:`, FontWeight bold | Nhãn điểm tính đạo hàm |
| EditField (text) | `DerEditX0` | `[180 234 160 28]` | Value: `0.5`, FontName Consolas | x0; với dữ liệu x,y phải trùng một nút x |
| Label | `DerLabelMethod` | `[15 203 330 20]` | Text: `Phương pháp (forward=tới, backward=lùi, central=trung tâm):`, FontWeight bold | Nhãn chọn công thức sai phân |
| DropDown | `DerDropMethod` | `[15 168 170 30]` | Items: `{'forward', 'backward', 'central'}`, Value: `central` | Chọn công thức tiến/lùi/trung tâm |
| Button | `DerBtnRun` | `[195 166 150 34]` | Text: `Tính đạo hàm`, ButtonPushedFcn: `DerBtnRunPushed` | Tính đạo hàm và vẽ đồ thị |
| TextArea | `DerAreaHelp` | `[15 20 330 138]` | Editable: off, FontName Consolas, FontSize 10, Value: hướng dẫn ngắn | Hướng dẫn sử dụng |
| Label | `DerLabelResult` | `[15 510 465 20]` *(trong `DerPanelResult`)* | Text: `Kết quả tính toán:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `DerAreaResult` | `[15 265 465 235]` *(trong `DerPanelResult`)* | Editable: off, FontName Consolas, FontSize 11 | Hiển thị kết quả hoặc lỗi |
| UIAxes | `DerAxes` | `[15 15 465 240]` *(trong `DerPanelResult`)* | XLabel `x`, YLabel `y`, grid on | Vẽ dữ liệu/hàm số, tiếp tuyến và điểm tính |

## 6. Tab `Tích phân` — `Int*`

Callback: `app/callbacks/integralCallbacks.m` (`IntBtnRunPushed`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `IntPanelInput` | `[10 10 360 545]` | Title: `Nhập liệu tích phân`, FontSize 12 | Khung nhập liệu |
| Panel | `IntPanelResult` | `[375 10 495 545]` | Title: `Kết quả`, FontSize 12 | Khung kết quả và đồ thị |
| Label | `IntLabelMethod` | `[15 510 330 20]` | Text: `Phương pháp tích phân:`, FontWeight bold | Nhãn chọn phương pháp |
| DropDown | `IntDropMethod` | `[15 478 330 30]` | Items: `{'Hình thang (x,y)', 'Hình thang (hàm số)', 'Simpson 1/3', 'Simpson 3/8'}`, Value: `Simpson 1/3` | Chọn phương pháp tích phân |
| Label | `IntLabelX` | `[15 442 330 20]` | Text: `Dữ liệu x (cho Hình thang x,y):`, FontWeight bold | Nhãn dữ liệu x |
| EditField (text) | `IntEditX` | `[15 414 330 28]` | Value: `[0 0.25 0.5 0.75 1]`, FontName Consolas | Các nút x tăng dần |
| Label | `IntLabelY` | `[15 378 330 20]` | Text: `Dữ liệu y (cho Hình thang x,y):`, FontWeight bold | Nhãn dữ liệu y |
| EditField (text) | `IntEditY` | `[15 350 330 28]` | Value: `[0 0.0625 0.25 0.5625 1]`, FontName Consolas | Giá trị y tương ứng |
| Label | `IntLabelFunc` | `[15 314 330 20]` | Text: `Hoặc hàm số f(x):`, FontWeight bold | Nhãn biểu thức hàm số |
| EditField (text) | `IntEditFunc` | `[15 286 330 28]` | Value: `x^3*sin(x)`, FontName Consolas | Biểu thức f(x) cho 3 phương pháp hàm số |
| Label | `IntLabelA` | `[15 250 90 20]` | Text: `Cận dưới a:`, FontWeight bold | Nhãn cận dưới |
| EditField (numeric) | `IntEditA` | `[15 222 90 26]` | Value: `0` | Cận dưới a |
| Label | `IntLabelB` | `[120 250 90 20]` | Text: `Cận trên b:`, FontWeight bold | Nhãn cận trên |
| EditField (numeric) | `IntEditB` | `[120 222 90 26]` | Value: `1` | Cận trên b |
| Label | `IntLabelN` | `[225 250 120 20]` | Text: `Số khoảng chia N:`, FontWeight bold | Nhãn số khoảng chia |
| EditField (numeric) | `IntEditN` | `[225 222 120 26]` | Value: `10` | N khoảng chia (Simpson 1/3 cần N chẵn, 3/8 cần N chia hết cho 3) |
| Button | `IntBtnRun` | `[15 172 330 34]` | Text: `Tính tích phân`, ButtonPushedFcn: `IntBtnRunPushed` | Tính tích phân và vẽ đồ thị |
| TextArea | `IntAreaHelp` | `[15 20 330 142]` | Editable: off, FontName Consolas, FontSize 10, Value: hướng dẫn ngắn | Hướng dẫn sử dụng |
| Label | `IntLabelResult` | `[15 510 465 20]` *(trong `IntPanelResult`)* | Text: `Kết quả tính toán:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `IntAreaResult` | `[15 265 465 235]` *(trong `IntPanelResult`)* | Editable: off, FontName Consolas, FontSize 11 | Hiển thị kết quả hoặc lỗi |
| UIAxes | `IntAxes` | `[15 15 465 240]` *(trong `IntPanelResult`)* | XLabel `x`, YLabel `y`, grid on | Vẽ hàm số/dữ liệu và các điểm chia |

## 7. Tab `Giới thiệu nhóm` — `Team*`

Callback: `app/callbacks/introCallbacks.m` (`startupFcn`). Thành phần đặt trực tiếp trên tab, không có panel.

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Label | `TeamLabelTitle` | `[110 510 680 34]` | Text: `GIỚI THIỆU NHÓM`, FontSize 22, FontWeight bold, HorizontalAlignment center | Tiêu đề tab |
| Label | `TeamLabelCourse` | `[110 478 680 24]` | Text: `Môn học: Phương pháp tính và MATLAB  \|  Lớp: 24DTV_DKD3  \|  Học kỳ 7`, FontSize 14, HorizontalAlignment center | Thông tin môn học, lớp |
| Label | `TeamLabelIntro` | `[110 450 680 22]` | Text: `Ứng dụng gồm 6 tab: Tìm nghiệm, Nội suy, Hồi quy, Đạo hàm, Tích phân, Giới thiệu nhóm.`, FontSize 12, HorizontalAlignment center | Giới thiệu ứng dụng |
| Label | `TeamLabelMembers` | `[110 415 680 22]` | Text: `Danh sách thành viên và nhiệm vụ:`, FontSize 14, FontWeight bold | Nhãn bảng thành viên |
| UITable | `TeamTable` | `[110 265 680 145]` | ColumnName: `{'TT', 'Họ và tên', 'MSSV', 'Nhiệm vụ chính'}`; Data: điền giống bảng trong `startupFcn` (sẽ được ghi lại khi chạy) | Bảng 4 thành viên và phân công |
| Label | `TeamLabelInfo` | `[110 235 680 22]` | Text: `Thông tin nhóm:`, FontSize 14, FontWeight bold | Nhãn khung thông tin |
| TextArea | `TeamAreaInfo` | `[110 30 680 195]` | Editable: off, FontName Consolas, FontSize 11 (Value được `startupFcn` điền) | Thông tin nhóm và phân công chi tiết |

Dữ liệu bảng và thông tin nhóm được gán trong `startupFcn` (xem `app/callbacks/introCallbacks.m`).

## 8. Ghi chú chung

- Không dùng `eval`, `str2num` hay Symbolic Math Toolbox trong bất kỳ callback nào; mọi biểu thức đi qua `parseFunctionExpression`, mọi vector số đi qua `parseNumericVector`.
- Các ô nhập số dùng EditField numeric; `RootEditX0` và `DerEditX0` là EditField text để chấp nhận chuỗi rỗng hoặc số thực.
- Nếu đổi tên thành phần, phải sửa cả bảng trong tài liệu này, mã trong `app/callbacks/` và tên callback trong App Designer cho khớp.
