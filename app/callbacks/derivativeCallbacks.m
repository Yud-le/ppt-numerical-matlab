% Callback cho tab "Đạo hàm" — dán từng hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function DerSourceGroupSelectionChanged(app, event)
    try
        selected = app.DerSourceGroup.SelectedObject;
        if isempty(selected)
            return;
        end
        isData = selected == app.DerRadioData;
        isFunc = selected == app.DerRadioFunc;
        if ~isData && ~isFunc
            error('UngDung:InvalidSource', 'Nguồn dữ liệu không hợp lệ.');
        end
        if isData
            dataState = 'on';
            funcState = 'off';
        else
            dataState = 'off';
            funcState = 'on';
        end
        app.DerLabelX.Enable = dataState;
        app.DerEditX.Enable = dataState;
        app.DerEditX.Editable = dataState;
        app.DerLabelY.Enable = dataState;
        app.DerEditY.Enable = dataState;
        app.DerEditY.Editable = dataState;
        app.DerLabelFunc.Enable = funcState;
        app.DerEditFunc.Enable = funcState;
        app.DerEditFunc.Editable = funcState;
        app.DerLabelH.Enable = funcState;
        app.DerEditH.Enable = funcState;
        app.DerEditH.Editable = funcState;
    catch err
        if isprop(app, 'DerAreaResult')
            app.DerAreaResult.Value = {['LỖI: ' err.message]};
        end
    end
end

function DerDropMethodValueChanged(app, event)
    try
        if strcmp(app.DerDropMethod.Value, 'Xấp xỉ trung tâm')
            app.DerDropOrder.Value = 'O(h²)';
            app.DerDropOrder.Enable = 'off';
        else
            app.DerDropOrder.Enable = 'on';
        end
    catch err
        if isprop(app, 'DerAreaResult')
            app.DerAreaResult.Value = {['LỖI: ' err.message]};
        end
    end
end

function DerBtnRunButtonPushed(app, event)
    try
        x0 = parseNumericScalar(app.DerEditX0.Value, 'x0');
        methodLabel = app.DerDropMethod.Value;
        switch methodLabel
            case 'Xấp xỉ tiến'
                method = 'forward';
            case 'Xấp xỉ lùi'
                method = 'backward';
            case 'Xấp xỉ trung tâm'
                method = 'central';
            otherwise
                error('UngDung:InvalidMethod', 'Phương pháp không hợp lệ.');
        end
        order = app.DerDropOrder.Value;
        if ~any(strcmp(order, {'O(h)', 'O(h²)'}))
            error('UngDung:InvalidOrder', ...
                'Giá trị sai số phải là O(h) hoặc O(h²).');
        end
        if strcmp(method, 'central') && ~strcmp(order, 'O(h²)')
            error('UngDung:InvalidOrder', ...
                'Xấp xỉ trung tâm luôn dùng sai số O(h²); hãy chọn O(h²).');
        end

        if app.DerSourceGroup.SelectedObject == app.DerRadioData
            x = parseNumericVector(app.DerEditX.Value);
            y = parseNumericVector(app.DerEditY.Value);
            res = differentiateData(x, y, method, x0, order);
            if ~isnumeric(res.derivative) || ~isscalar(res.derivative) || ...
                    ~isreal(res.derivative) || ~isfinite(res.derivative)
                error('UngDung:InvalidResult', ...
                    'Đạo hàm xấp xỉ không phải là số thực hữu hạn.');
            end
            lines = { ...
                'Nguồn: Dữ liệu x,y', ...
                ['Phương pháp: ' methodLabel], ...
                ['Sai số: ' order], ...
                sprintf('Điểm tính: x0 = %.10g', res.x)};
            if strcmp(method, 'forward')
                lines{end + 1} = sprintf('Bước lưới bên phải: h = %.10g', res.hRight);
            elseif strcmp(method, 'backward')
                lines{end + 1} = sprintf('Bước lưới bên trái: h = %.10g', res.hLeft);
            else
                lines{end + 1} = sprintf('Bước lưới: h1 = %.10g, h2 = %.10g', ...
                    res.hLeft, res.hRight);
            end
            lines{end + 1} = sprintf('Đạo hàm xấp xỉ f''(x0) = %.10g', res.derivative);
        elseif app.DerSourceGroup.SelectedObject == app.DerRadioFunc
            f = parseFunctionExpression(app.DerEditFunc.Value);
            hstep = app.DerEditH.Value;
            if ~isnumeric(hstep) || ~isscalar(hstep) || ~isreal(hstep) || ...
                    ~isfinite(hstep) || ~(hstep > 0)
                error('UngDung:InvalidStep', 'Bước h phải là số dương hữu hạn.');
            end
            [df_tien, df_lui, df_trungtam] = differentiateFunction(f, x0, hstep, order);
            switch method
                case 'forward'
                    d = df_tien;
                case 'backward'
                    d = df_lui;
                case 'central'
                    d = df_trungtam;
                otherwise
                    error('UngDung:InvalidMethod', 'Phương pháp không hợp lệ.');
            end
            if ~isnumeric(d) || ~isscalar(d) || ~isreal(d) || ~isfinite(d)
                error('UngDung:InvalidResult', ...
                    'Đạo hàm xấp xỉ không phải là số thực hữu hạn.');
            end
            lines = { ...
                'Nguồn: Hàm số', ...
                ['Biểu thức: ' char(app.DerEditFunc.Value)], ...
                ['Phương pháp: ' methodLabel], ...
                ['Sai số: ' order], ...
                sprintf('Điểm tính: x0 = %.10g', x0), ...
                sprintf('Bước h = %.10g', hstep), ...
                sprintf('Đạo hàm xấp xỉ f''(x0) = %.10g', d)};
        else
            error('UngDung:InvalidSource', 'Nguồn dữ liệu không hợp lệ.');
        end
        app.DerAreaResult.Value = lines;
    catch err
        app.DerAreaResult.Value = {['LỖI: ' err.message]};
    end
end
