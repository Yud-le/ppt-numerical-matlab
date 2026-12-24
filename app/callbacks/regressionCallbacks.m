% Callback cho tab "Hồi quy" — dán hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function RegBtnRunButtonPushed(app, event)
    try
        x = parseNumericVector(app.RegEditX.Value);
        y = parseNumericVector(app.RegEditY.Value);
        xq = parseNumericVector(app.RegEditXq.Value);
        method = app.RegDropMethod.Value;

        if numel(x) ~= numel(y)
            error('UngDung:SizeMismatch', 'Dữ liệu x và y phải có cùng số phần tử.');
        end
        if numel(x) < 2
            error('UngDung:NotEnoughPoints', 'Cần ít nhất 2 điểm dữ liệu.');
        end
        if numel(unique(x)) < 2
            error('UngDung:ConstantX', 'Dữ liệu x phải có ít nhất hai giá trị khác nhau.');
        end

        switch method
            case 'Tuyến tính'
                model = regressLinear(x, y);
                if model.a1 >= 0
                    equation = sprintf('y = %.6g + %.6g*x', model.a0, model.a1);
                else
                    equation = sprintf('y = %.6g - %.6g*x', model.a0, abs(model.a1));
                end
                prediction = model.a0 + model.a1 * xq;
                label = 'y = a0 + a1*x';
            case 'Hàm mũ'
                model = regressPower(x, y);
                if any(xq <= 0)
                    error('UngDung:InvalidPredictionDomain', ...
                        'Dự đoán hồi quy hàm mũ cần xq > 0.');
                end
                equation = sprintf('y = %.6g*x^(%.6g)', model.a, model.b);
                prediction = model.a * (xq .^ model.b);
                label = 'y = a*x^b';
            case 'Mũ e'
                model = regressExponential(x, y);
                equation = sprintf('y = %.6g*exp(%.6g*x)', model.a, model.b);
                prediction = model.a * exp(model.b * xq);
                label = 'y = a*exp(b*x)';
            otherwise
                error('UngDung:InvalidMethod', 'Phương pháp hồi quy không hợp lệ.');
        end

        if ~isnumeric(prediction) || ~isreal(prediction) || any(~isfinite(prediction(:)))
            error('UngDung:InvalidPrediction', ...
                'Không tính được giá trị dự đoán thực hữu hạn.');
        end

        if isnan(model.r2)
            r2Line = 'R^2 = không xác định (dữ liệu không đổi)';
        else
            r2Line = sprintf('R^2 = %.6f', model.r2);
        end
        lines = { ...
            ['Phương pháp: ' method ' (' label ')'], ...
            ['Phương trình hồi quy: ' equation], ...
            r2Line};
        if isfield(model, 'r2Transform')
            if isnan(model.r2Transform)
                lines{end + 1} = 'R^2 (tuyến tính hóa) = không xác định';
            else
                lines{end + 1} = sprintf('R^2 (tuyến tính hóa) = %.6f', model.r2Transform);
            end
        end
        lines{end + 1} = 'Dự đoán:';
        prediction = prediction(:).';
        for k = 1:numel(xq)
            lines{end + 1} = sprintf('  x = %.10g  ->  y = %.10g', xq(k), prediction(k));
        end
    catch err
        app.RegAreaResult.Value = {['LỖI: ' err.message]};
        try
            cla(app.RegAxes);
        catch
        end
        return;
    end

    app.RegAreaResult.Value = lines;
    try
        xp = linspace(min(x), max(x), 250);
        switch method
            case 'Tuyến tính'
                yp = model.a0 + model.a1 * xp;
            case 'Hàm mũ'
                yp = model.a * (xp .^ model.b);
            case 'Mũ e'
                yp = model.a * exp(model.b * xp);
        end
        if ~isnumeric(yp) || ~isreal(yp) || any(~isfinite(yp(:)))
            error('UngDung:InvalidFitCurve', ...
                'Đường hồi quy không cho giá trị thực hữu hạn trên miền dữ liệu.');
        end
        ax = app.RegAxes;
        cla(ax);
        plot(ax, x, y, 'o', 'MarkerSize', 7, ...
            'MarkerFaceColor', [0 0.447 0.741], 'MarkerEdgeColor', [0 0.447 0.741]);
        hold(ax, 'on');
        plot(ax, xp, yp, '-', 'LineWidth', 1.6, 'Color', [0.85 0.325 0.098]);
        hold(ax, 'off');
        grid(ax, 'on');
        xlabel(ax, 'x');
        ylabel(ax, 'y');
        title(ax, ['Hồi quy ' method]);
        legend(ax, {'Dữ liệu thực', 'Đường hồi quy'}, 'Location', 'best');
    catch plotErr
        lines{end + 1} = ['CẢNH BÁO: Không vẽ được đồ thị: ' plotErr.message];
        app.RegAreaResult.Value = lines;
        try
            cla(app.RegAxes);
        catch
        end
    end
end
