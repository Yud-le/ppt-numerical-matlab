% Callback cho tab "Giới thiệu nhóm" — dán hàm vào Code View của App Designer.
% Tệp này để tham khảo/dán, không chạy trực tiếp.
% Gán startupFcn này cho app (App Designer: Code View > callbacks > StartupFcn).
% Tên thành phần app.* phải khớp đúng bảng trong app/TAB_RECIPES.md.

function startupFcn(app)
    appDir = fileparts(mfilename('fullpath'));
    folders = {fullfile(appDir, '..', 'reference'), fullfile(appDir, '..', 'src')};
    for k = 1:numel(folders)
        if isfolder(folders{k})
            addpath(genpath(folders{k}));
        end
    end

    % Điền bảng thành viên nếu tab đã được dựng.
    if isprop(app, 'TeamTable')
        app.TeamTable.Data = { ...
            '1', 'Lê Phúc Duy', '24207072', 'Trưởng nhóm — tab Tìm nghiệm, tab Giới thiệu nhóm'; ...
            '2', 'Đoàn Xuân Nguyên', '24207077', 'Tab Nội suy, tab Đạo hàm'; ...
            '3', 'Nguyễn Nhật Thanh', '24207083', 'Tab Hồi quy'; ...
            '4', 'Đặng Hữu Trung Kiên', '24207055', 'Tab Tích phân'};
    end

    % Trạng thái ban đầu tab Tìm nghiệm: Chia đôi khóa ô g(x) và x0.
    if isprop(app, 'RootDropMethod') && isprop(app, 'RootLabelG') && ...
            isprop(app, 'RootEditG') && isprop(app, 'RootLabelX0') && ...
            isprop(app, 'RootEditX0')
        app.RootDropMethod.Value = 'Chia đôi';
        try
            app.RootDropMethodValueChanged([]);
        catch
        end
    end

    % Trạng thái ban đầu tab Đạo hàm: nguồn Dữ liệu x,y.
    if isprop(app, 'DerSourceGroup') && isprop(app, 'DerRadioData') && ...
            isprop(app, 'DerRadioFunc') && isprop(app, 'DerLabelX') && ...
            isprop(app, 'DerEditX') && isprop(app, 'DerLabelY') && ...
            isprop(app, 'DerEditY') && isprop(app, 'DerLabelFunc') && ...
            isprop(app, 'DerEditFunc') && isprop(app, 'DerLabelH') && ...
            isprop(app, 'DerEditH')
        app.DerSourceGroup.SelectedObject = app.DerRadioData;
        try
            app.DerSourceGroupSelectionChanged([]);
        catch
        end
    end

    % Trạng thái ban đầu tab Đạo hàm: phương pháp trung tâm, O(h²) khóa.
    if isprop(app, 'DerDropMethod') && isprop(app, 'DerDropOrder')
        app.DerDropMethod.Value = 'Xấp xỉ trung tâm';
        try
            app.DerDropMethodValueChanged([]);
        catch
        end
    end

    % Trạng thái ban đầu tab Tích phân: nguồn Hàm số, phương pháp Simpson 1/3.
    if isprop(app, 'IntSourceGroup') && isprop(app, 'IntRadioFunc') && ...
            isprop(app, 'IntRadioData') && isprop(app, 'IntLabelX') && ...
            isprop(app, 'IntEditX') && isprop(app, 'IntLabelY') && ...
            isprop(app, 'IntEditY') && isprop(app, 'IntLabelFunc') && ...
            isprop(app, 'IntEditFunc') && isprop(app, 'IntLabelMethod') && ...
            isprop(app, 'IntDropMethod') && isprop(app, 'IntLabelA') && ...
            isprop(app, 'IntEditA') && isprop(app, 'IntLabelB') && ...
            isprop(app, 'IntEditB') && isprop(app, 'IntLabelN') && ...
            isprop(app, 'IntEditN')
        app.IntSourceGroup.SelectedObject = app.IntRadioFunc;
        app.IntDropMethod.Value = 'Simpson 1/3';
        try
            app.IntSourceGroupSelectionChanged([]);
        catch
        end
    end
end
