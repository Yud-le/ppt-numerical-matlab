% Callback cho tab "Đạo hàm" — dán hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function DerBtnRunPushed(app, event)
    try
        x0 = parseNumericScalar(app.DerEditX0.Value, 'x0');
        method = app.DerDropMethod.Value;
        source = app.DerDropSource.Value;

        switch source
            case 'Dữ liệu x,y'
                x = parseNumericVector(app.DerEditX.Value);
                y = parseNumericVector(app.DerEditY.Value);
                res = differentiateData(x, y, method, x0);
                lines = { ...
                    'Nguồn: Dữ liệu x,y', ...
                    ['Phương pháp: ' method], ...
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
                plotX0 = res.x;
                plotSlope = res.derivative;
                px = x;
                py = y;
                [~, idx0] = min(abs(x - plotX0));
                y0 = y(idx0);
                curveLabel = 'Dữ liệu x,y';
                f = [];
            case 'Hàm số'
                f = parseFunctionExpression(app.DerEditFunc.Value);
                hstep = app.DerEditH.Value;
                if ~isnumeric(hstep) || ~isscalar(hstep) || ~isreal(hstep) || ...
                        ~isfinite(hstep) || ~(hstep > 0)
                    error('UngDung:InvalidStep', 'Bước h phải là số dương hữu hạn.');
                end
                [df_tien, df_lui, df_trungtam] = differentiateFunction(f, x0, hstep);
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
                lines = { ...
                    'Nguồn: Hàm số', ...
                    ['Biểu thức: ' char(app.DerEditFunc.Value)], ...
                    ['Phương pháp: ' method], ...
                    sprintf('Điểm tính: x0 = %.10g', x0), ...
                    sprintf('Bước h = %.10g', hstep), ...
                    sprintf('Đạo hàm xấp xỉ f''(x0) = %.10g', d)};
                plotX0 = x0;
                plotSlope = d;
                curveLabel = 'f(x)';
            otherwise
                error('UngDung:InvalidSource', 'Nguồn dữ liệu không hợp lệ.');
        end
        app.DerAreaResult.Value = lines;
    catch err
        cla(app.DerAxes);
        app.DerAreaResult.Value = {['LỖI: ' err.message]};
        return;
    end

    try
        if strcmp(source, 'Hàm số')
            span = max(1, abs(plotX0));
            px = linspace(plotX0 - 0.5 * span, plotX0 + 0.5 * span, 200);
            py = f(px);
            if ~isnumeric(py) || ~isreal(py) || numel(py) ~= numel(px) || any(~isfinite(py(:)))
                error('UngDung:InvalidPlotValue', ...
                    'Hàm số không cho giá trị thực hữu hạn trên miền vẽ đồ thị.');
            end
            py = double(py(:).');
            y0 = f(plotX0);
            if ~isnumeric(y0) || ~isscalar(y0) || ~isreal(y0) || ~isfinite(y0)
                error('UngDung:InvalidPlotValue', ...
                    'Không tính được giá trị hàm số tại x0 để vẽ đồ thị.');
            end
            y0 = double(y0);
        end
        if ~isnumeric(py) || ~isreal(py) || numel(py) ~= numel(px) || any(~isfinite(py(:)))
            error('UngDung:InvalidPlotValue', ...
                'Dữ liệu không cho giá trị thực hữu hạn để vẽ đồ thị.');
        end

        ax = app.DerAxes;
        cla(ax);
        plot(ax, px, py, '-o', 'LineWidth', 1.6, 'Color', [0 0.447 0.741]);
        hold(ax, 'on');
        tangentX = [min(px), max(px)];
        tangentY = y0 + plotSlope * (tangentX - plotX0);
        plot(ax, tangentX, tangentY, '--', 'LineWidth', 1.4, 'Color', [0.85 0.325 0.098]);
        plot(ax, plotX0, y0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
        hold(ax, 'off');
        grid(ax, 'on');
        xlabel(ax, 'x');
        ylabel(ax, 'y');
        title(ax, sprintf('Đạo hàm tại x0 = %.8g: f''(x0) ≈ %.8g', plotX0, plotSlope));
        legend(ax, {curveLabel, 'Tiếp tuyến', 'Điểm tính'}, 'Location', 'best');
    catch plotErr
        cla(app.DerAxes);
        lines{end + 1} = ['CẢNH BÁO: Không vẽ được đồ thị: ' plotErr.message];
        app.DerAreaResult.Value = lines;
    end
end
