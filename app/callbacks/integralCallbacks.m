% Callback cho tab "Tích phân" — dán hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function IntBtnRunPushed(app, event)
    try
        method = app.IntDropMethod.Value;
        switch method
            case 'Hình thang (x,y)'
                x = parseNumericVector(app.IntEditX.Value);
                y = parseNumericVector(app.IntEditY.Value);
                I = integrateTrapezoidData(x, y);
                lines = { ...
                    'Phương pháp: Hình thang từ dữ liệu x,y', ...
                    sprintf('Số nút dữ liệu: %d', numel(x)), ...
                    sprintf('Miền tích phân: [%.10g, %.10g]', x(1), x(end)), ...
                    sprintf('Tích phân I = %.10g', I)};
                plotKind = 'data';
            case {'Hình thang (hàm số)', 'Simpson 1/3', 'Simpson 3/8'}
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
                end
                hstep = (b - a) / N;
                lines = { ...
                    ['Phương pháp: ' method], ...
                    ['Hàm số: f(x) = ' char(app.IntEditFunc.Value)], ...
                    sprintf('Cận tích phân: a = %.10g, b = %.10g', a, b), ...
                    sprintf('Số khoảng chia N = %d', N), ...
                    sprintf('Bước chia h = %.10g', hstep), ...
                    sprintf('Tích phân I = %.10g', I)};
                plotKind = 'function';
            otherwise
                error('UngDung:InvalidMethod', 'Phương pháp tích phân không hợp lệ.');
        end
        app.IntAreaResult.Value = lines;
    catch err
        cla(app.IntAxes);
        app.IntAreaResult.Value = {['LỖI: ' err.message]};
        return;
    end

    try
        ax = app.IntAxes;
        cla(ax);
        if strcmp(plotKind, 'data')
            plot(ax, x, y, '-o', 'LineWidth', 1.6, 'MarkerSize', 6, ...
                'Color', [0 0.447 0.741], 'MarkerFaceColor', [0 0.447 0.741]);
            title(ax, sprintf('Hình thang từ dữ liệu x,y: I = %.8g', I));
            legend(ax, {'Dữ liệu x,y'}, 'Location', 'best');
        else
            xp = linspace(a, b, 300);
            yp = f(xp);
            if ~isnumeric(yp) || ~isreal(yp) || numel(yp) ~= numel(xp) || any(~isfinite(yp(:)))
                error('UngDung:InvalidPlotValue', ...
                    'Hàm số không cho giá trị thực hữu hạn trên [a, b].');
            end
            yp = double(yp(:).');
            plot(ax, xp, yp, '-', 'LineWidth', 1.6, 'Color', [0 0 0.741]);
            hold(ax, 'on');
            nodes = linspace(a, b, N + 1);
            vals = f(nodes);
            if N <= 500 && isnumeric(vals) && isreal(vals) && numel(vals) == numel(nodes) ...
                    && all(isfinite(vals(:)))
                plot(ax, nodes, double(vals(:).'), 'o', 'MarkerSize', 5, ...
                    'MarkerFaceColor', [0.85 0.325 0.098], ...
                    'MarkerEdgeColor', [0.85 0.325 0.098]);
                legend(ax, {'f(x)', 'Điểm chia'}, 'Location', 'best');
            else
                legend(ax, {'f(x)'}, 'Location', 'best');
            end
            hold(ax, 'off');
            title(ax, sprintf('%s: I = %.8g', method, I));
            xlim(ax, [a b]);
        end
        grid(ax, 'on');
        xlabel(ax, 'x');
        ylabel(ax, 'y');
    catch plotErr
        cla(app.IntAxes);
        lines{end + 1} = ['CẢNH BÁO: Không vẽ được đồ thị: ' plotErr.message];
        app.IntAreaResult.Value = lines;
    end
end
