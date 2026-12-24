% Callback cho tab "Tích phân" — dán từng hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function IntSourceGroupSelectionChanged(app, event)
    try
        selected = app.IntSourceGroup.SelectedObject;
        if isempty(selected)
            return;
        end
        isData = selected == app.IntRadioData;
        isFunc = selected == app.IntRadioFunc;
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
        app.IntLabelX.Enable = dataState;
        app.IntEditX.Enable = dataState;
        app.IntEditX.Editable = dataState;
        app.IntLabelY.Enable = dataState;
        app.IntEditY.Enable = dataState;
        app.IntEditY.Editable = dataState;
        app.IntLabelFunc.Enable = funcState;
        app.IntEditFunc.Enable = funcState;
        app.IntEditFunc.Editable = funcState;
        app.IntLabelMethod.Enable = funcState;
        app.IntDropMethod.Enable = funcState;
        app.IntLabelA.Enable = funcState;
        app.IntEditA.Enable = funcState;
        app.IntEditA.Editable = funcState;
        app.IntLabelB.Enable = funcState;
        app.IntEditB.Enable = funcState;
        app.IntEditB.Editable = funcState;
        app.IntLabelN.Enable = funcState;
        app.IntEditN.Enable = funcState;
        app.IntEditN.Editable = funcState;
    catch err
        if isprop(app, 'IntAreaResult')
            app.IntAreaResult.Value = {['LỖI: ' err.message]};
        end
    end
end

function IntBtnRunButtonPushed(app, event)
    try
        if app.IntSourceGroup.SelectedObject == app.IntRadioData
            x = parseNumericVector(app.IntEditX.Value);
            y = parseNumericVector(app.IntEditY.Value);
            I = integrateTrapezoidData(x, y);
            if ~isnumeric(I) || ~isscalar(I) || ~isreal(I) || ~isfinite(I)
                error('UngDung:InvalidResult', ...
                    'Kết quả tích phân không phải là số thực hữu hạn.');
            end
            lines = { ...
                'Phương pháp: Hình thang từ dữ liệu x,y', ...
                sprintf('Số nút dữ liệu: %d', numel(x)), ...
                sprintf('Miền tích phân: [%.10g, %.10g]', x(1), x(end)), ...
                sprintf('Tích phân I = %.10g', I)};
        elseif app.IntSourceGroup.SelectedObject == app.IntRadioFunc
            method = app.IntDropMethod.Value;
            f = parseFunctionExpression(app.IntEditFunc.Value);
            a = app.IntEditA.Value;
            b = app.IntEditB.Value;
            N = app.IntEditN.Value;
            if ~isnumeric(a) || ~isnumeric(b) || ~isscalar(a) || ~isscalar(b) || ...
                    ~isreal(a) || ~isreal(b) || ~isfinite(a) || ~isfinite(b) || ~(a < b)
                error('UngDung:InvalidInterval', ...
                    'Khoảng [a, b] không hợp lệ: cần a < b và các số hữu hạn.');
            end
            switch method
                case 'Hình thang (hàm số)'
                    I = integrateTrapezoidFunction(f, a, b, N);
                case 'Simpson 1/3'
                    I = integrateSimpson13(f, a, b, N);
                case 'Simpson 3/8'
                    I = integrateSimpson38(f, a, b, N);
                otherwise
                    error('UngDung:InvalidMethod', 'Phương pháp tích phân không hợp lệ.');
            end
            if ~isnumeric(I) || ~isscalar(I) || ~isreal(I) || ~isfinite(I)
                error('UngDung:InvalidResult', ...
                    'Kết quả tích phân không phải là số thực hữu hạn.');
            end
            hstep = (b - a) / N;
            lines = { ...
                ['Phương pháp: ' method], ...
                ['Hàm số: f(x) = ' char(app.IntEditFunc.Value)], ...
                sprintf('Cận tích phân: a = %.10g, b = %.10g', a, b), ...
                sprintf('Số khoảng chia N = %d', N), ...
                sprintf('Bước chia h = %.10g', hstep), ...
                sprintf('Tích phân I = %.10g', I)};
        else
            error('UngDung:InvalidSource', 'Nguồn dữ liệu không hợp lệ.');
        end
        app.IntAreaResult.Value = lines;
    catch err
        app.IntAreaResult.Value = {['LỖI: ' err.message]};
    end
end
