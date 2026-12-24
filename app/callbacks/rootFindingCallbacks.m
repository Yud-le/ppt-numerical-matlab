% Callback cho tab "Tìm nghiệm" — dán từng hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function RootBtnRunPushed(app, event)
    try
        a = app.RootEditA.Value;
        b = app.RootEditB.Value;
        tol = app.RootEditTol.Value;
        if ~isnumeric(a) || ~isnumeric(b) || ~isscalar(a) || ~isscalar(b) || ...
                ~isreal(a) || ~isreal(b) || ~isfinite(a) || ~isfinite(b) || ~(a < b)
            error('UngDung:InvalidInterval', ...
                'Khoảng [a, b] không hợp lệ: cần a < b và các số hữu hạn.');
        end
        if ~isnumeric(tol) || ~isscalar(tol) || ~isreal(tol) || ...
                ~isfinite(tol) || ~(tol > 0)
            error('UngDung:InvalidTol', ...
                'Sai số tol phải là số thực dương hữu hạn.');
        end
        method = app.RootDropMethod.Value;
        switch method
            case 'Chia đôi'
                f = parseFunctionExpression(app.RootEditFunc.Value);
                [root, iterations, converged] = rootBisection(f, a, b, tol, 200);
                fun = f;
                curveLabel = 'f(x)';
            case 'Lặp'
                f = parseFunctionExpression(app.RootEditFunc.Value);
                g = parseFunctionExpression(app.RootEditG.Value);
                [root, iterations, converged] = rootFixedPoint(f, g, a, b, tol);
                fun = @(x) g(x) - x;
                curveLabel = 'g(x) - x';
            case 'Newton tiếp tuyến'
                f = parseFunctionExpression(app.RootEditFunc.Value);
                x0Text = strtrim(char(app.RootEditX0.Value));
                if isempty(x0Text)
                    x0 = a + (b - a) / 2;
                else
                    x0 = parseNumericScalar(x0Text, 'x0');
                end
                [root, iterations, converged] = rootNewton(f, x0, tol, 100);
                fun = f;
                curveLabel = 'f(x)';
            otherwise
                error('UngDung:InvalidMethod', 'Phương pháp không hợp lệ.');
        end

        if ~isnumeric(root) || ~isscalar(root) || ~isreal(root) || ~isfinite(root)
            error('UngDung:InvalidResult', 'Không tính được nghiệm thực hữu hạn.');
        end
        root = double(root);
        residual = fun(root);
        if ~isnumeric(residual) || ~isscalar(residual) || ~isreal(residual) || ~isfinite(residual)
            residual = NaN;
        else
            residual = double(residual);
        end

        if converged
            status = 'Hội tụ';
            rootLabel = 'Nghiệm x';
        else
            status = 'Chưa hội tụ (đạt giới hạn lặp)';
            rootLabel = 'Giá trị cuối x';
        end
        lines = { ...
            ['Phương pháp: ' method], ...
            sprintf('%s = %.10g', rootLabel, root), ...
            sprintf('%s = %.6e', curveLabel, residual), ...
            sprintf('Số lần lặp: %d', iterations), ...
            ['Trạng thái: ' status]};
    catch err
        app.RootAreaResult.Value = {['LỖI: ' err.message]};
        try
            cla(app.RootAxes);
        catch
        end
        return;
    end

    app.RootAreaResult.Value = lines;
    try
        if converged && isfinite(root)
            lo = min(a, root);
            hi = max(b, root);
            if root < a || root > b
                pad = 0.02 * (hi - lo);
                lo = lo - pad;
                hi = hi + pad;
            end
        else
            lo = a;
            hi = b;
        end
        x = linspace(lo, hi, 400);
        y = fun(x);
        if ~isnumeric(y) || ~isreal(y) || numel(y) ~= numel(x)
            error('UngDung:InvalidPlotValue', ...
                'Hàm số không cho giá trị thực trên miền vẽ đồ thị.');
        end
        y = double(y(:).');
        bad = ~isfinite(y);
        if all(bad)
            error('UngDung:InvalidPlotValue', ...
                'Hàm không cho giá trị hữu hạn nào trên đoạn [a, b].');
        end
        if any(bad)
            y(bad) = NaN;
            lines = [{sprintf('Lưu ý: %d điểm không hữu hạn bị bỏ qua khi vẽ.', sum(bad))}, lines];
            app.RootAreaResult.Value = lines;
        end
        ax = app.RootAxes;
        cla(ax);
        plot(ax, x, y, 'LineWidth', 1.6, 'Color', [0 0.447 0.741]);
        hold(ax, 'on');
        plot(ax, [lo hi], [0 0], 'k:', 'LineWidth', 1.0);
        if converged && isfinite(root)
            plot(ax, root, 0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
            legend(ax, {curveLabel, 'y = 0', 'Nghiệm'}, 'Location', 'best');
            title(ax, sprintf('Đồ thị %s và nghiệm x = %.8g', curveLabel, root));
        else
            legend(ax, {curveLabel, 'y = 0'}, 'Location', 'best');
            title(ax, ['Đồ thị ' curveLabel]);
        end
        hold(ax, 'off');
        grid(ax, 'on');
        xlim(ax, [lo hi]);
        xlabel(ax, 'x');
        ylabel(ax, curveLabel);
    catch plotErr
        lines{end + 1} = ['CẢNH BÁO: Không vẽ được đồ thị: ' plotErr.message];
        app.RootAreaResult.Value = lines;
        try
            cla(app.RootAxes);
        catch
        end
    end
end

function RootBtnPlotPushed(app, event)
    try
        a = app.RootEditA.Value;
        b = app.RootEditB.Value;
        if ~isnumeric(a) || ~isnumeric(b) || ~isscalar(a) || ~isscalar(b) || ...
                ~isreal(a) || ~isreal(b) || ~isfinite(a) || ~isfinite(b) || ~(a < b)
            error('UngDung:InvalidInterval', ...
                'Khoảng [a, b] không hợp lệ: cần a < b và các số hữu hạn.');
        end
        method = app.RootDropMethod.Value;
        switch method
            case 'Lặp'
                g = parseFunctionExpression(app.RootEditG.Value);
                fun = @(x) g(x) - x;
                curveLabel = 'g(x) - x';
            case {'Chia đôi', 'Newton tiếp tuyến'}
                fun = parseFunctionExpression(app.RootEditFunc.Value);
                curveLabel = 'f(x)';
            otherwise
                error('UngDung:InvalidMethod', 'Phương pháp không hợp lệ.');
        end

        lo = a;
        hi = b;
        x = linspace(lo, hi, 400);
        y = fun(x);
        if ~isnumeric(y) || ~isreal(y) || numel(y) ~= numel(x)
            error('UngDung:InvalidPlotValue', ...
                'Hàm số không cho giá trị thực trên miền vẽ đồ thị.');
        end
        y = double(y(:).');
        bad = ~isfinite(y);
        if all(bad)
            error('UngDung:InvalidPlotValue', ...
                'Hàm không cho giá trị hữu hạn nào trên đoạn [a, b].');
        end
        notice = {};
        if any(bad)
            y(bad) = NaN;
            notice = {sprintf('Lưu ý: %d điểm không hữu hạn bị bỏ qua khi vẽ.', sum(bad))};
        end
        ax = app.RootAxes;
        cla(ax);
        plot(ax, x, y, 'LineWidth', 1.6, 'Color', [0 0.447 0.741]);
        hold(ax, 'on');
        plot(ax, [lo hi], [0 0], 'k:', 'LineWidth', 1.0);
        hold(ax, 'off');
        legend(ax, {curveLabel, 'y = 0'}, 'Location', 'best');
        grid(ax, 'on');
        xlim(ax, [lo hi]);
        xlabel(ax, 'x');
        ylabel(ax, curveLabel);
        title(ax, ['Đồ thị ' curveLabel]);
        app.RootAreaResult.Value = ...
            [notice, {['Đã vẽ đồ thị ' curveLabel ' trên [a, b].']}];
    catch err
        app.RootAreaResult.Value = {['LỖI: ' err.message]};
        try
            cla(app.RootAxes);
        catch
        end
    end
end

function RootDropMethodValueChanged(app, event)
    method = app.RootDropMethod.Value;
    if strcmp(method, 'Lặp')
        gState = 'on';
        x0State = 'off';
    elseif strcmp(method, 'Newton tiếp tuyến')
        gState = 'off';
        x0State = 'on';
    else
        gState = 'off';
        x0State = 'off';
    end
    app.RootLabelG.Enable = gState;
    app.RootEditG.Enable = gState;
    app.RootEditG.Editable = gState;
    app.RootLabelX0.Enable = x0State;
    app.RootEditX0.Enable = x0State;
    app.RootEditX0.Editable = x0State;
end
