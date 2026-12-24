% Callback cho tab "Nội suy" — dán hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function InterpBtnRunButtonPushed(app, event)
    try
        x = parseNumericVector(app.InterpEditX.Value);
        y = parseNumericVector(app.InterpEditY.Value);
        xq = parseNumericVector(app.InterpEditXq.Value);
        method = app.InterpDropMethod.Value;

        if numel(x) ~= numel(y)
            error('UngDung:SizeMismatch', 'Dữ liệu x và y phải có cùng số phần tử.');
        end
        if numel(x) < 2
            error('UngDung:NotEnoughNodes', 'Cần ít nhất 2 nút nội suy.');
        end
        if numel(unique(x)) ~= numel(x)
            error('UngDung:DuplicateNodes', 'Các nút x phải đôi một khác nhau.');
        end

        switch method
            case 'Newton'
                res = interpolateNewton(x, y, xq);
            case 'Lagrange'
                res = interpolateLagrange(x, y, xq);
            otherwise
                error('UngDung:InvalidMethod', 'Phương pháp nội suy không hợp lệ.');
        end

        lines = { ...
            ['Phương pháp: ' method], ...
            ['Đa thức nội suy: P(x) = ' res.polyText], ...
            'Giá trị nội suy:'};
        values = res.value(:).';
        for k = 1:numel(xq)
            lines{end + 1} = sprintf('  x = %.10g  ->  P(x) = %.10g', xq(k), values(k));
        end
    catch err
        app.InterpAreaResult.Value = {['LỖI: ' err.message]};
        try
            cla(app.InterpAxes);
        catch
        end
        return;
    end

    app.InterpAreaResult.Value = lines;
    try
        xp = linspace(min(x), max(x), 250);
        yp = polyval(res.polyCoeffs, xp);
        if ~isnumeric(yp) || ~isreal(yp) || numel(yp) ~= numel(xp) || any(~isfinite(yp(:)))
            error('UngDung:InvalidPlotValue', ...
                'Đa thức nội suy không cho giá trị thực hữu hạn trên miền dữ liệu.');
        end
        if ~isnumeric(values) || ~isreal(values) || any(~isfinite(values(:)))
            error('UngDung:InvalidPlotValue', ...
                'Giá trị nội suy không cho giá trị thực hữu hạn để vẽ đồ thị.');
        end
        ax = app.InterpAxes;
        cla(ax);
        plot(ax, x, y, 'o', 'MarkerSize', 7, ...
            'MarkerFaceColor', [0 0.447 0.741], 'MarkerEdgeColor', [0 0.447 0.741]);
        hold(ax, 'on');
        plot(ax, xp, yp, '-', 'LineWidth', 1.6, 'Color', [0.85 0.325 0.098]);
        plot(ax, xq, values, 's', 'MarkerSize', 7, ...
            'MarkerFaceColor', [0.929 0.694 0.125], 'MarkerEdgeColor', 'k');
        hold(ax, 'off');
        grid(ax, 'on');
        xlabel(ax, 'x');
        ylabel(ax, 'y');
        title(ax, ['Nội suy ' method]);
        legend(ax, {'Dữ liệu thực', 'Đa thức nội suy', 'Giá trị cần nội suy'}, ...
            'Location', 'best');
    catch plotErr
        lines{end + 1} = ['CẢNH BÁO: Không vẽ được đồ thị: ' plotErr.message];
        app.InterpAreaResult.Value = lines;
        try
            cla(app.InterpAxes);
        catch
        end
    end
end
