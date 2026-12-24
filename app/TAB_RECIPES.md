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

6. Trong **Design View**, chọn tab `Tìm nghiệm` làm tab hiển thị đầu tiên (hoặc thêm `app.TabGroupMain.SelectedTab = app.TabRoot;` vào `startupFcn` nếu muốn đặt bằng mã).

### Quy tắc đặt tên thành phần (quan trọng)

- Mọi tên trong cột **Tên chính xác** của các bảng bên dưới là tên thành phần trong **Component Browser**.
- Đổi tên thành phần (double-click tên mặc định như `EditField`, `Button`, `Axes`, `DropDown`, `TextArea`, `Label`, `Panel`, `ButtonGroup`, `RadioButton`) **trước khi** thêm callback.
- Mã callback truy cập thành phần bằng `app.<Tên>`. Nếu tên trong App Designer lệch dù một ký tự, MATLAB báo lỗi kiểu `Unrecognized property 'RootEditFunc' for class 'NumericalMethodsApp'`.
- Vị trí `[x y width height]` tính bằng pixel, gốc toạ độ ở **góc dưới bên trái** của thành phần cha (tab hoặc panel). Các bảng ghi vị trí con theo gốc của panel cha; có thể chỉnh nhẹ vị trí nhưng giữ nguyên tên.

### Đưa các hàm phương pháp vào đường dẫn

Callback gọi các hàm trong `reference/` (`rootBisection`, `parseFunctionExpression`, ...). Có hai cách:

- **Khuyến nghị:** dán `startupFcn` trong `app/callbacks/introCallbacks.m` vào callback `StartupFcn` của app. Hàm này tự thêm `../reference` và `../src` (nếu tồn tại) cùng các thư mục con vào đường dẫn MATLAB bằng `genpath`, tính từ thư mục chứa tệp `.mlapp`. Khi nhóm chuyển sang dùng mã riêng trong `src/` (M2/M3), không cần sửa callback.
- **Thay thế:** chép các tệp `.m` cần dùng vào thư mục `app/` hoặc thêm chúng làm hàm của app trong App Designer.

Lưu ý: các tệp trong `app/callbacks/` là tệp văn bản để sao chép, **không chạy trực tiếp** và không đặt chúng trong đường dẫn MATLAB.

### Cách dán callback

1. Trong **Design View**, chọn thành phần (ví dụ nút `RootBtnRun`).
2. Mở tab **Callbacks** (hoặc chuột phải → **Callbacks**) → chọn `ButtonPushedFcn` → **Add ButtonPushedFcn callback**. Với `DropDown`, chọn `ValueChangedFcn`; với `ButtonGroup`, chọn `SelectionChangedFcn`.
3. App Designer tạo hàm tên `<Tên>ButtonPushed(app, event)` (với `ValueChangedFcn` là `<Tên>ValueChanged(app, event)`, với `SelectionChangedFcn` là `<Tên>SelectionChanged(app, event)`). Nếu đã đặt tên thành phần đúng, tên hàm trùng với tên trong tệp callback.
4. Xoá thân hàm mẫu và dán toàn bộ thân hàm tương ứng từ `app/callbacks/*.m`.
5. Với `StartupFcn`: trong **Code View** → **Callbacks** → `StartupFcn` → **Add StartupFcn callback**, dán thân hàm `startupFcn` từ `introCallbacks.m`.

### Nút chọn nguồn (ButtonGroup + RadioButton)

Tab `Đạo hàm` và tab `Tích phân` dùng nhóm nút chọn nguồn thay cho DropDown:

1. Kéo một **Button Group** vào panel, đổi tên (`DerSourceGroup` hoặc `IntSourceGroup`), đặt `Title` = `''`, `BorderType` = `none`, `BackgroundColor` = `[0.94 0.94 0.94]` (trùng nền panel) và `Position` theo bảng.
2. Kéo hai **Radio Button** vào bên trong Button Group, đổi tên (`DerRadioData`/`DerRadioFunc` hoặc `IntRadioData`/`IntRadioFunc`), đặt `Text` theo bảng. Vị trí RadioButton tính theo gốc của Button Group.
3. Chọn Button Group, mở **Callbacks** → `SelectionChangedFcn` → thêm callback và dán hàm `...SourceGroupSelectionChanged` tương ứng từ `app/callbacks/`.
4. `startupFcn` đặt `SelectedObject` ban đầu rồi gọi `...SourceGroupSelectionChanged` với `[]` (trong `try/catch`) để áp dụng trạng thái khóa/mờ của hai khối nguồn.

### Quy tắc khóa/mờ ô nhập (Enable/Editable)

- **EditField** (ô nhập): khóa và làm xám bằng `Enable = 'off'` **và** `Editable = 'off'`; mở lại bằng `Enable = 'on'` và `Editable = 'on'`.
- **DropDown** và **Label**: làm xám bằng `Enable = 'off'`; mở lại bằng `Enable = 'on'`.
- **RadioButton**: luôn `Enable = 'on'` để người dùng đổi nguồn được.

### Bảng callback

| Thành phần | Callback | Hàm | Tệp |
| --- | --- | --- | --- |
| `RootBtnRun` | `ButtonPushedFcn` | `RootBtnRunPushed` | `rootFindingCallbacks.m` |
| `RootBtnPlot` | `ButtonPushedFcn` | `RootBtnPlotPushed` | `rootFindingCallbacks.m` |
| `RootDropMethod` | `ValueChangedFcn` | `RootDropMethodValueChanged` | `rootFindingCallbacks.m` |
| `InterpBtnRun` | `ButtonPushedFcn` | `InterpBtnRunButtonPushed` | `interpolationCallbacks.m` |
| `RegBtnRun` | `ButtonPushedFcn` | `RegBtnRunButtonPushed` | `regressionCallbacks.m` |
| `DerSourceGroup` | `SelectionChangedFcn` | `DerSourceGroupSelectionChanged` | `derivativeCallbacks.m` |
| `DerDropMethod` | `ValueChangedFcn` | `DerDropMethodValueChanged` | `derivativeCallbacks.m` |
| `DerBtnRun` | `ButtonPushedFcn` | `DerBtnRunButtonPushed` | `derivativeCallbacks.m` |
| `IntSourceGroup` | `SelectionChangedFcn` | `IntSourceGroupSelectionChanged` | `integralCallbacks.m` |
| `IntBtnRun` | `ButtonPushedFcn` | `IntBtnRunButtonPushed` | `integralCallbacks.m` |
| App | `StartupFcn` | `startupFcn` | `introCallbacks.m` |

`startupFcn` thêm đường dẫn, điền `TeamTable.Data` nếu `TeamTable` tồn tại, rồi đặt giá trị mặc định cho các DropDown (`RootDropMethod = 'Chia đôi'`, `DerDropMethod = 'Xấp xỉ trung tâm'`, `IntDropMethod = 'Simpson 1/3'`) và `SelectedObject` của hai nhóm nguồn (`DerSourceGroup.SelectedObject = DerRadioData`, `IntSourceGroup.SelectedObject = IntRadioFunc`). Sau đó nó gọi các callback thành phần `RootDropMethodValueChanged`, `DerSourceGroupSelectionChanged`, `DerDropMethodValueChanged`, `IntSourceGroupSelectionChanged` với tham số `[]` để áp dụng trạng thái khóa/mờ (trong đó `DerDropMethodValueChanged` đặt `DerDropOrder = 'O(h²)'` và khóa ô này khi phương pháp là `Xấp xỉ trung tâm`). Các bước này được bọc bằng kiểm tra `isprop` để bỏ qua tab chưa dựng, và mỗi lần gọi callback thành phần nằm trong `try/catch` riêng để một tab thiếu hoặc lỗi không chặn các tab sau. Kết quả ban đầu: tab Tìm nghiệm khóa cả ô `g(x)` lẫn `x0` (phương pháp `Chia đôi`); tab Đạo hàm chọn nguồn `Dữ liệu x,y`, phương pháp `Xấp xỉ trung tâm`, khóa `DerDropOrder` ở `O(h²)`; tab Tích phân chọn nguồn `Hàm số`, phương pháp `Simpson 1/3`.

## 2. Tab `Tìm nghiệm` — `Root*`

Callback: `app/callbacks/rootFindingCallbacks.m` (`RootBtnRunPushed`, `RootBtnPlotPushed`, `RootDropMethodValueChanged`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `RootPanelInput` | `[10 10 355 545]` | Title: `Nhập liệu`, FontSize 12 | Khung nhập liệu bên trái |
| Panel | `RootPanelPlot` | `[375 10 495 545]` | Title: `Đồ thị hàm số`, FontSize 12 | Khung đồ thị bên phải |
| Label | `RootLabelFunc` | `[15 510 325 20]` | Text: `Phương trình f(x) = 0:`, FontWeight bold | Nhãn ô nhập f(x) |
| EditField (text) | `RootEditFunc` | `[15 482 325 28]` | Value: `x^3 - x - 1`, FontName Consolas | Biểu thức f(x) — dùng cho cả Chia đôi, Newton và Lặp |
| Label | `RootLabelG` | `[15 450 325 20]` | Text: `Hàm lặp g(x) (cho phương pháp Lặp):`, FontWeight bold; chỉ bật khi phương pháp `Lặp` | Nhãn ô nhập g(x) |
| EditField (text) | `RootEditG` | `[15 422 325 28]` | Value: `(x + 1)^(1/3)`, FontName Consolas; `Enable`/`Editable` = `on` chỉ khi phương pháp `Lặp` | Hàm lặp g(x) cho phương pháp Lặp |
| Label | `RootLabelA` | `[15 390 90 20]` | Text: `Cận dưới a:` | Nhãn cận dưới |
| EditField (numeric) | `RootEditA` | `[15 362 90 26]` | Value: `1` | Cận dưới a của khoảng |
| Label | `RootLabelB` | `[120 390 90 20]` | Text: `Cận trên b:` | Nhãn cận trên |
| EditField (numeric) | `RootEditB` | `[120 362 90 26]` | Value: `2` | Cận trên b của khoảng |
| Label | `RootLabelTol` | `[225 390 115 20]` | Text: `Sai số:` | Nhãn sai số |
| EditField (numeric) | `RootEditTol` | `[225 362 115 26]` | Value: `1e-6` | Sai số cho phép tol |
| Label | `RootLabelX0` | `[15 330 325 20]` | Text: `Điểm bắt đầu x0 (bỏ trống = trung điểm [a,b]):`, FontWeight bold | Nhãn điểm bắt đầu |
| EditField (text) | `RootEditX0` | `[15 302 130 28]` | Value: `''` | x0 chỉ dùng cho Newton tiếp tuyến (chỉ bật khi chọn phương pháp này); bỏ trống thì lấy trung điểm [a,b]. Phương pháp Lặp và Chia đôi khóa và bỏ qua ô này. |
| Label | `RootLabelMethod` | `[15 270 220 20]` | Text: `Phương pháp tìm nghiệm:`, FontWeight bold | Nhãn chọn phương pháp |
| DropDown | `RootDropMethod` | `[15 242 180 30]` | Items: `{'Chia đôi', 'Lặp', 'Newton tiếp tuyến'}`, Value: `Chia đôi`, ValueChangedFcn: `RootDropMethodValueChanged` | Chọn phương pháp tìm nghiệm |
| Button | `RootBtnRun` | `[15 190 150 34]` | Text: `Tìm nghiệm`, ButtonPushedFcn: `RootBtnRunPushed` | Tính nghiệm và vẽ đồ thị |
| Button | `RootBtnPlot` | `[190 190 150 34]` | Text: `Vẽ đồ thị`, ButtonPushedFcn: `RootBtnPlotPushed` | Vẽ đồ thị hàm số trên [a,b] |
| Label | `RootLabelResult` | `[15 160 325 20]` | Text: `Kết quả:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `RootAreaResult` | `[15 20 325 130]` | Editable: off, FontName Consolas, FontSize 10 | Hiển thị kết quả hoặc lỗi |
| UIAxes | `RootAxes` | `[15 15 465 510]` *(trong `RootPanelPlot`)* | XLabel `x`, YLabel `f(x)`, grid on | Vẽ đồ thị f(x), g(x)-x, đường y=0 và nghiệm |

`startupFcn` và `RootDropMethodValueChanged` áp dụng ma trận khóa theo phương pháp: `Chia đôi` khóa cả `g(x)` lẫn `x0` (`RootLabelG`, `RootEditG`, `RootLabelX0`, `RootEditX0` đều `'off'`); `Lặp` chỉ bật `g(x)` (`RootLabelG`/`RootEditG` `Enable = 'on'`, `RootEditG.Editable = 'on'`) và khóa `x0`; `Newton tiếp tuyến` chỉ bật `x0` (`RootLabelX0`/`RootEditX0` `Enable = 'on'`, `RootEditX0.Editable = 'on'`) và khóa `g(x)`.

## 3. Tab `Nội suy` — `Interp*`

Callback: `app/callbacks/interpolationCallbacks.m` (`InterpBtnRunButtonPushed`).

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
| Button | `InterpBtnRun` | `[15 250 325 34]` | Text: `Tính nội suy và vẽ đồ thị`, ButtonPushedFcn: `InterpBtnRunButtonPushed` | Tính nội suy và vẽ đồ thị |
| Label | `InterpLabelResult` | `[15 220 325 20]` | Text: `Kết quả:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `InterpAreaResult` | `[15 20 325 190]` | Editable: off, FontName Consolas, FontSize 10 | Hiển thị đa thức, giá trị nội suy hoặc lỗi |
| UIAxes | `InterpAxes` | `[15 15 465 510]` *(trong `InterpPanelPlot`)* | XLabel `x`, YLabel `y`, grid on | Vẽ dữ liệu, đa thức nội suy và điểm xq |

## 4. Tab `Hồi quy` — `Reg*`

Callback: `app/callbacks/regressionCallbacks.m` (`RegBtnRunButtonPushed`).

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
| Button | `RegBtnRun` | `[15 250 325 34]` | Text: `Tính hồi quy và vẽ đồ thị`, ButtonPushedFcn: `RegBtnRunButtonPushed` | Tính hồi quy và vẽ đồ thị |
| Label | `RegLabelResult` | `[15 220 325 20]` | Text: `Kết quả:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `RegAreaResult` | `[15 20 325 190]` | Editable: off, FontName Consolas, FontSize 10 | Hiển thị phương trình, R², dự đoán hoặc lỗi |
| UIAxes | `RegAxes` | `[15 15 465 510]` *(trong `RegPanelPlot`)* | XLabel `x`, YLabel `y`, grid on | Vẽ dữ liệu và đường hồi quy |

## 5. Tab `Đạo hàm` — `Der*`

Callback: `app/callbacks/derivativeCallbacks.m` (`DerBtnRunButtonPushed`, `DerSourceGroupSelectionChanged`, `DerDropMethodValueChanged`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `DerPanelInput` | `[10 10 360 545]` | Title: `Nhập liệu đạo hàm`, FontSize 12 | Khung nhập liệu |
| Panel | `DerPanelResult` | `[375 10 495 545]` | Title: `Kết quả`, FontSize 12 | Khung kết quả |
| Label | `DerLabelSource` | `[15 500 80 20]` | Text: `Nguồn:`, FontWeight bold | Nhãn chọn nguồn |
| ButtonGroup | `DerSourceGroup` | `[95 494 250 28]` | Title: `''`, BorderType: `none`, BackgroundColor: `[0.94 0.94 0.94]`, SelectionChangedFcn: `DerSourceGroupSelectionChanged` | Nhóm nút chọn nguồn |
| RadioButton | `DerRadioData` | `[5 2 110 24]` *(trong `DerSourceGroup`)* | Text: `Dữ liệu x,y`, Value: `true` (mặc định chọn) | Chọn nguồn dữ liệu x,y |
| RadioButton | `DerRadioFunc` | `[125 2 100 24]` *(trong `DerSourceGroup`)* | Text: `Hàm số`, Value: `false` | Chọn nguồn hàm số |
| Label | `DerLabelX` | `[15 472 330 20]` | Text: `Dữ liệu x (tăng dần, không trùng):`, FontWeight bold | Nhãn dữ liệu x |
| EditField (text) | `DerEditX` | `[15 444 330 28]` | Value: `[0.1 0.3 0.5 0.7 0.9]`, FontName Consolas | Các nút x tăng dần |
| Label | `DerLabelY` | `[15 412 330 20]` | Text: `Dữ liệu y:`, FontWeight bold | Nhãn dữ liệu y |
| EditField (text) | `DerEditY` | `[15 384 330 28]` | Value: `[0.1002 0.3047 0.5236 0.7754 1.1198]`, FontName Consolas | Giá trị y tương ứng |
| Label | `DerLabelFunc` | `[15 352 330 20]` | Text: `Hàm số f(x):`, FontWeight bold | Nhãn biểu thức hàm số |
| EditField (text) | `DerEditFunc` | `[15 324 330 28]` | Value: `sin(x)`, FontName Consolas | Biểu thức f(x) khi nguồn là Hàm số |
| Label | `DerLabelH` | `[15 292 120 20]` | Text: `Bước h:`, FontWeight bold | Nhãn bước h |
| EditField (numeric) | `DerEditH` | `[15 264 120 26]` | Value: `1e-3` | Bước h cho nguồn Hàm số |
| Label | `DerLabelOrder` | `[15 232 330 20]` | Text: `Chọn giá trị sai số O(h) hoặc O(h²):`, FontWeight bold | Nhãn chọn bậc sai số |
| DropDown | `DerDropOrder` | `[15 200 160 30]` | Items: `{'O(h)', 'O(h²)'}`, Value: `O(h²)`; `Enable = 'off'` khi phương pháp là `Xấp xỉ trung tâm` | Chọn bậc sai số |
| Label | `DerLabelX0` | `[15 168 330 20]` | Text: `Nhập giá trị cần tính đạo hàm:`, FontWeight bold | Nhãn điểm tính đạo hàm |
| EditField (text) | `DerEditX0` | `[15 138 330 28]` | Value: `0.5`, FontName Consolas | x0; với dữ liệu x,y phải trùng một nút x |
| Label | `DerLabelMethod` | `[15 104 330 20]` | Text: `Chọn phương pháp đạo hàm:`, FontWeight bold | Nhãn chọn công thức sai phân |
| DropDown | `DerDropMethod` | `[15 68 170 30]` | Items: `{'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm'}`, Value: `Xấp xỉ trung tâm`, ValueChangedFcn: `DerDropMethodValueChanged` | Chọn công thức tiến/lùi/trung tâm |
| Button | `DerBtnRun` | `[195 66 150 34]` | Text: `Tính đạo hàm`, ButtonPushedFcn: `DerBtnRunButtonPushed` | Tính đạo hàm |
| Label | `DerLabelResult` | `[15 508 465 22]` *(trong `DerPanelResult`)* | Text: `Kết quả tính toán:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `DerAreaResult` | `[15 15 465 485]` *(trong `DerPanelResult`)* | Editable: off, FontName Consolas, FontSize 11 | Hiển thị kết quả hoặc lỗi |

Tab `Đạo hàm` không có TextArea hướng dẫn và không có UIAxes. Khối nguồn: khi chọn `DerRadioData`, khối dữ liệu (`DerLabelX`, `DerEditX`, `DerLabelY`, `DerEditY`) bật và khối hàm số (`DerLabelFunc`, `DerEditFunc`, `DerLabelH`, `DerEditH`) mờ/khóa; khi chọn `DerRadioFunc` thì ngược lại. `DerSourceGroupSelectionChanged` và `startupFcn` áp dụng trạng thái này; `DerEditX0`, `DerDropMethod`, `DerBtnRun` không bị khóa bởi việc chọn nguồn. `DerDropOrder` bị khóa (`Enable = 'off'`) khi phương pháp là `Xấp xỉ trung tâm` và bật khi phương pháp là `Xấp xỉ tiến` hoặc `Xấp xỉ lùi` (xem quy tắc bên dưới).

Quy tắc `DerDropOrder`: khi `DerDropMethod` = `Xấp xỉ trung tâm`, `DerDropMethodValueChanged` đặt `DerDropOrder.Value = 'O(h²)'` và `DerDropOrder.Enable = 'off'` (xấp xỉ trung tâm luôn là O(h²)). Với `Xấp xỉ tiến` hoặc `Xấp xỉ lùi`, `DerDropOrder.Enable = 'on'` và người dùng chọn được `O(h)` hoặc `O(h²)`. `startupFcn` đặt sẵn trạng thái khóa này.

## 6. Tab `Tích phân` — `Int*`

Callback: `app/callbacks/integralCallbacks.m` (`IntBtnRunButtonPushed`, `IntSourceGroupSelectionChanged`).

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Panel | `IntPanelInput` | `[10 10 360 545]` | Title: `Nhập liệu tích phân`, FontSize 12 | Khung nhập liệu |
| Panel | `IntPanelResult` | `[375 10 495 545]` | Title: `Kết quả`, FontSize 12 | Khung kết quả |
| Label | `IntLabelSource` | `[15 500 80 20]` | Text: `Nguồn:`, FontWeight bold | Nhãn chọn nguồn |
| ButtonGroup | `IntSourceGroup` | `[95 494 250 28]` | Title: `''`, BorderType: `none`, BackgroundColor: `[0.94 0.94 0.94]`, SelectionChangedFcn: `IntSourceGroupSelectionChanged` | Nhóm nút chọn nguồn |
| RadioButton | `IntRadioData` | `[5 2 125 24]` *(trong `IntSourceGroup`)* | Text: `Hình thang (x,y)`, Value: `false` | Chọn nguồn dữ liệu x,y |
| RadioButton | `IntRadioFunc` | `[140 2 100 24]` *(trong `IntSourceGroup`)* | Text: `Hàm số`, Value: `true` (mặc định chọn) | Chọn nguồn hàm số |
| Label | `IntLabelX` | `[15 472 330 20]` | Text: `Dữ liệu x (cho Hình thang x,y):`, FontWeight bold | Nhãn dữ liệu x |
| EditField (text) | `IntEditX` | `[15 444 330 28]` | Value: `[0 0.25 0.5 0.75 1]`, FontName Consolas | Các nút x tăng dần |
| Label | `IntLabelY` | `[15 412 330 20]` | Text: `Dữ liệu y (cho Hình thang x,y):`, FontWeight bold | Nhãn dữ liệu y |
| EditField (text) | `IntEditY` | `[15 384 330 28]` | Value: `[0 0.0625 0.25 0.5625 1]`, FontName Consolas | Giá trị y tương ứng |
| Label | `IntLabelFunc` | `[15 352 330 20]` | Text: `Hàm số f(x):`, FontWeight bold | Nhãn biểu thức hàm số |
| EditField (text) | `IntEditFunc` | `[15 324 330 28]` | Value: `x^3*sin(x)`, FontName Consolas | Biểu thức f(x) cho 3 phương pháp hàm số |
| Label | `IntLabelMethod` | `[15 292 330 20]` | Text: `Phương pháp tích phân:`, FontWeight bold | Nhãn chọn phương pháp |
| DropDown | `IntDropMethod` | `[15 260 330 30]` | Items: `{'Hình thang (hàm số)', 'Simpson 1/3', 'Simpson 3/8'}`, Value: `Simpson 1/3` | Chọn phương pháp tích phân hàm số |
| Label | `IntLabelA` | `[15 226 90 20]` | Text: `Cận dưới a:`, FontWeight bold | Nhãn cận dưới |
| EditField (numeric) | `IntEditA` | `[15 198 90 26]` | Value: `0` | Cận dưới a |
| Label | `IntLabelB` | `[120 226 90 20]` | Text: `Cận trên b:`, FontWeight bold | Nhãn cận trên |
| EditField (numeric) | `IntEditB` | `[120 198 90 26]` | Value: `1` | Cận trên b |
| Label | `IntLabelN` | `[225 226 120 20]` | Text: `Số khoảng chia N:`, FontWeight bold | Nhãn số khoảng chia |
| EditField (numeric) | `IntEditN` | `[225 198 120 26]` | Value: `10` | N khoảng chia (Simpson 1/3 cần N chẵn, 3/8 cần N chia hết cho 3) |
| Button | `IntBtnRun` | `[15 150 330 34]` | Text: `Tính tích phân`, ButtonPushedFcn: `IntBtnRunButtonPushed` | Tính tích phân |
| Label | `IntLabelResult` | `[15 502 465 20]` *(trong `IntPanelResult`)* | Text: `Kết quả tính toán:`, FontWeight bold | Nhãn khung kết quả |
| TextArea | `IntAreaResult` | `[15 15 465 485]` *(trong `IntPanelResult`)* | Editable: off, FontName Consolas, FontSize 11 | Hiển thị kết quả hoặc lỗi |

Tab `Tích phân` không có TextArea hướng dẫn và không có UIAxes. Khối nguồn: khi chọn `IntRadioFunc` (mặc định), khối hàm số (`IntLabelFunc`, `IntEditFunc`, `IntLabelMethod`, `IntDropMethod`, `IntLabelA`, `IntEditA`, `IntLabelB`, `IntEditB`, `IntLabelN`, `IntEditN`) bật và khối dữ liệu (`IntLabelX`, `IntEditX`, `IntLabelY`, `IntEditY`) mờ/khóa; khi chọn `IntRadioData` thì ngược lại. `IntSourceGroupSelectionChanged` và `startupFcn` áp dụng trạng thái này; `IntBtnRun` luôn bật.

## 7. Tab `Giới thiệu nhóm` — `Team*`

Callback: `app/callbacks/introCallbacks.m` (`startupFcn`). Thành phần đặt trực tiếp trên tab, không có panel.

| Thành phần (Loại) | Tên chính xác | Position | Thuộc tính chính | Ý nghĩa |
| --- | --- | --- | --- | --- |
| Label | `TeamLabelTitle` | `[40 389 820 34]` | Text: `GIỚI THIỆU NHÓM`, FontSize 22, FontWeight bold, HorizontalAlignment center | Tiêu đề tab |
| Label | `TeamLabelCourse` | `[40 357 820 24]` | Text: `Môn học: Thực hành Phương pháp tính và MATLAB  \|  Lớp: 24DTV_DKD3`, FontSize 13, HorizontalAlignment center | Thông tin môn học, lớp |
| Label | `TeamLabelGoal` | `[40 329 820 22]` | Text: `Mục tiêu: xây dựng ứng dụng MATLAB giải các bài toán Phương pháp tính gồm tìm nghiệm, nội suy, hồi quy, đạo hàm và tích phân.`, FontSize 12, HorizontalAlignment center | Mục tiêu nhóm |
| Label | `TeamLabelIntro` | `[40 303 820 22]` | Text: `Ứng dụng gồm 6 tab: Tìm nghiệm, Nội suy, Hồi quy, Đạo hàm, Tích phân, Giới thiệu nhóm.`, FontSize 12, HorizontalAlignment center | Giới thiệu ứng dụng |
| Label | `TeamLabelMembers` | `[40 275 820 22]` | Text: `Danh sách thành viên và nhiệm vụ:`, FontSize 13, FontWeight bold | Nhãn bảng thành viên |
| UITable | `TeamTable` | `[40 153 820 118]` | ColumnName: `{'TT', 'Họ và tên', 'MSSV', 'Nhiệm vụ chính'}`; ColumnWidth: `{36, 308, 88, 382}`; RowName: `{}` (không hiện cột số dòng); FontSize 11; Data: điền giống bảng trong `startupFcn` (sẽ được ghi lại khi chạy) | Bảng 4 thành viên và phân công |

Khối nội dung rộng 820 (x=40) và được canh giữa theo chiều dọc trong vùng tab 900×577 (lề trên/dưới khoảng 153 px), theo `docs/prototype-ui-redesign.html` (`.vb-team`, `.b-table`). Bảng không có cột số dòng, cột `TT` và `MSSV` hẹp, chiều cao bảng vừa khít tiêu đề và 4 dòng dữ liệu. Dữ liệu bảng được gán trong `startupFcn` (xem `app/callbacks/introCallbacks.m`). Tab không còn khung `Thông tin nhóm`. App đặt `app.UIFigure.AutoResizeChildren = 'off'` trong `createComponents` để bố cục giữ cố định 900×600 khi cửa sổ đổi kích thước (bảng không bị giãn khung trong khi `ColumnWidth` giữ nguyên).

## 8. Ghi chú chung

- Không dùng `eval`, `str2num` hay Symbolic Math Toolbox trong bất kỳ callback nào; mọi biểu thức đi qua `parseFunctionExpression`, mọi vector số đi qua `parseNumericVector`.
- Các ô nhập số dùng EditField numeric; `RootEditX0` và `DerEditX0` là EditField text để chấp nhận chuỗi rỗng hoặc số thực.
- Tab `Đạo hàm` và `Tích phân` không có đồ thị và không có TextArea hướng dẫn; kết quả chỉ hiển thị trong `DerAreaResult` / `IntAreaResult`.
- `DerDropOrder` chỉ chọn được khi phương pháp là `Xấp xỉ tiến` hoặc `Xấp xỉ lùi`; với `Xấp xỉ trung tâm`, ô bị khóa ở `O(h²)`. Các hàm `differentiateFunction` và `differentiateData` nhận tham số `order` tùy chọn (`'O(h)'` hoặc `'O(h²)'`; `differentiateFunction` mặc định `'O(h²)'`, `differentiateData` mặc định `'O(h)'`), xấp xỉ trung tâm luôn là O(h²), và báo lỗi nếu `order` không phải một trong hai giá trị này.
- Các kiểm thử cho tham số `order` của `differentiateFunction` và `differentiateData` nằm trong `tests/run_tests.m`.
- `startupFcn` thêm đường dẫn, điền `TeamTable.Data` nếu `TeamTable` tồn tại, đặt giá trị mặc định cho các DropDown và `SelectedObject` của hai nhóm nguồn, rồi gọi các callback thành phần với `[]` để áp dụng trạng thái khóa/mờ; các bước này dùng kiểm tra `isprop` để bỏ qua tab chưa dựng và mỗi lần gọi callback thành phần được bọc trong `try/catch` riêng.
- Nếu đổi tên thành phần, phải sửa cả bảng trong tài liệu này, mã trong `app/callbacks/` và tên callback trong App Designer cho khớp.
