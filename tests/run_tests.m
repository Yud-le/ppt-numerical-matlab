% Kiểm thử bản tham chiếu trong reference/.
% Chạy từ thư mục gốc của kho mã:
%   matlab -batch "run('tests/run_tests.m')"
% Khi nhóm đã có mã riêng trong src/, đổi addpath bên dưới sang src/.

addpath(genpath(fullfile(fileparts(mfilename('fullpath')), '..', 'reference')));

tests = { ...
    'rootBisection', @checkRootBisection; ...
    'rootFixedPoint', @checkRootFixedPoint; ...
    'rootNewton', @checkRootNewton; ...
    'interpolateNewton', @checkInterpolateNewton; ...
    'interpolateLagrange', @checkInterpolateLagrange; ...
    'regressLinear', @checkRegressLinear; ...
    'regressPower', @checkRegressPower; ...
    'regressExponential', @checkRegressExponential; ...
    'differentiateData', @checkDifferentiateData; ...
    'differentiateFunction', @checkDifferentiateFunction; ...
    'integrateTrapezoidData', @checkIntegrateTrapezoidData; ...
    'integrateTrapezoidFunction', @checkIntegrateTrapezoidFunction; ...
    'integrateSimpson13', @checkIntegrateSimpson13; ...
    'integrateSimpson38', @checkIntegrateSimpson38; ...
    'parseNumericVector', @checkParseNumericVector; ...
    'parseNumericScalar', @checkParseNumericScalar; ...
    'parseFunctionExpression', @checkParseFunctionExpression};

passed = 0;
total = size(tests, 1);
for k = 1:total
    name = tests{k, 1};
    fn = tests{k, 2};
    try
        fn();
        fprintf('PASS: %s\n', name);
        passed = passed + 1;
    catch err
        fprintf('FAIL: %s — %s\n', name, err.message);
    end
end
fprintf('KẾT QUẢ: %d/%d ĐẠT\n', passed, total);
if passed < total
    error('RunTests:Failed', 'Có %d kiểm thử không đạt.', total - passed);
end

function checkRootBisection()
f = @(x) x.^3 - x - 1;
[root, iterations, converged] = rootBisection(f, 1, 2, 1e-8, 100);
assertTrue(converged, 'Phải hội tụ.');
assertClose(root, 1.324717957244746, 1e-7, 'Nghiệm chia đôi');
assertTrue(iterations <= 50, 'Số lần lặp phải <= 50.');
assertTrue(abs(f(root)) < 1e-6, '|f(root)| phải < 1e-6.');
[root, iterations, converged] = rootBisection(@(x) x, 0, 2, 1e-6, 20);
assertTrue(converged, 'Nghiệm ở đầu mút phải hội tụ.');
assertClose(root, 0, 1e-12, 'Nghiệm đúng tại a = 0');
assertTrue(iterations == 0, 'Nghiệm ở đầu mút cần 0 lần lặp.');
[root, iterations, converged] = rootBisection(f, 1, 2, 1e-12, 2);
assertTrue(~converged, 'Phải báo chưa hội tụ khi hết giới hạn lặp.');
assertTrue(iterations == 2, 'Số lần lặp phải bằng maxIter.');
assertError(@() rootBisection(@(x) x.^2 + 1, -1, 1, 1e-6, 50), ...
    'RootBisection:NoSignChange');
assertError(@() rootBisection(f, 1, 2, 0, 50), 'RootBisection:InvalidTol');
end

function checkRootFixedPoint()
f = @(x) cos(x) - x;
g = @(x) cos(x);
[root, iterations, converged] = rootFixedPoint(f, g, 0, 1, 1e-10);
assertTrue(converged, 'Phải hội tụ.');
assertClose(root, 0.7390851332151607, 1e-7, 'Nghiệm lặp đơn');
assertTrue(iterations > 0, 'Số lần lặp phải > 0.');
assertTrue(abs(f(root)) < 1e-7, '|f(root)| phải < 1e-7.');
assertError(@() rootFixedPoint(f, g, 0, 1, 0), 'RootFixedPoint:InvalidTol');
assertError(@() rootFixedPoint(@(x) cos(x) - x, @(x) x.^2/2 + 1, 0, 1, 1e-6), ...
    'RootFixedPoint:Diverged');
end

function checkRootNewton()
f = @(x) x.^3 - x - 1;
[root, iterations, converged] = rootNewton(f, 1.5, 1e-10, 100);
assertTrue(converged, 'Phải hội tụ.');
assertClose(root, 1.324717957244746, 1e-8, 'Nghiệm Newton');
assertTrue(iterations <= 15, 'Số lần lặp phải <= 15.');
assertClose(rootNewton(@(x) cos(x), 1, 1e-10, 50), pi / 2, 1e-8, ...
    'Nghiệm Newton của cos(x)');
assertError(@() rootNewton(@(x) x.^2 + 1, 0, 1e-6, 50), ...
    'RootNewton:ZeroDerivative');
assertError(@() rootNewton(@(x) exp(x), 800, 1e-6, 100), ...
    'RootNewton:NonFiniteDerivative');
assertError(@() rootNewton(@(x) 1e308 + 1e-10 * x, 1e308, 1e-6, 100), ...
    'RootNewton:Diverged');
end

function checkInterpolateNewton()
x = [0.1 0.2 0.3 0.4];
y = [0.09983 0.19867 0.29552 0.38942];
xq = [0.14 0.46];
res = interpolateNewton(x, y, xq);
assertClose(res.value(1), sin(0.14), 1e-4, 'Giá trị nội suy Newton');
assertClose(polyval(res.polyCoeffs, x), y, 1e-10, 'Đa thức khớp các nút');
assertClose(polyval(res.polyCoeffs, xq), res.value, 1e-9, 'polyval khớp result.value');
lin = interpolateNewton([0 1 2], [1 3 5], 1.5);
assertClose(lin.value, 4, 1e-12, 'Dữ liệu tuyến tính');
assertTrue(strcmp(lin.polyText, '2*x + 1'), 'polyText phải là 2*x + 1.');
assertError(@() interpolateNewton([0 1 1], [1 2 3], 0.5), ...
    'InterpolateNewton:DuplicateNodes');
assertError(@() interpolateNewton([0 1], [1 2 3], 0.5), ...
    'InterpolateNewton:SizeMismatch');
assertError(@() interpolateNewton([NaN NaN 1], [1 2 3], 0.5), ...
    'InterpolateNewton:DuplicateNodes');
end

function checkInterpolateLagrange()
x = [0.1 0.2 0.3 0.4];
y = [0.09983 0.19867 0.29552 0.38942];
xq = [0.14 0.46];
res = interpolateLagrange(x, y, xq);
assertClose(res.value(1), sin(0.14), 1e-4, 'Giá trị nội suy Lagrange');
assertClose(polyval(res.polyCoeffs, x), y, 1e-10, 'Đa thức khớp các nút');
assertClose(polyval(res.polyCoeffs, xq), res.value, 1e-9, 'polyval khớp result.value');
assertClose(res.value, interpolateNewton(x, y, xq).value, 1e-9, ...
    'Lagrange khớp Newton');
lin = interpolateLagrange([0 1 2], [1 3 5], 1.5);
assertClose(lin.value, 4, 1e-12, 'Dữ liệu tuyến tính');
assertTrue(strcmp(lin.polyText, '2*x + 1'), 'polyText phải là 2*x + 1.');
assertError(@() interpolateLagrange([0 1 1], [1 2 3], 0.5), ...
    'InterpolateLagrange:DuplicateNodes');
assertError(@() interpolateLagrange([0 1], [1 2 3], 0.5), ...
    'InterpolateLagrange:SizeMismatch');
assertError(@() interpolateLagrange([NaN NaN 1], [1 2 3], 0.5), ...
    'InterpolateLagrange:DuplicateNodes');
end

function checkRegressLinear()
res = regressLinear([1 2 3], [2 4 6]);
assertClose(res.a0, 0, 1e-12, 'a0');
assertClose(res.a1, 2, 1e-12, 'a1');
assertClose(res.r2, 1, 1e-12, 'R^2');
noisy = regressLinear([1 2 3 4], [2.1 3.9 6.2 7.8]);
assertTrue(noisy.r2 > 0 && noisy.r2 <= 1, 'R^2 phải nằm trong (0, 1].');
assertError(@() regressLinear([2 2 2], [1 2 3]), 'RegressLinear:ConstantX');
end

function checkRegressPower()
xp = [1 2 4 5];
yp = 2 * xp.^3;
res = regressPower(xp, yp);
assertClose(res.a, 2, 1e-9, 'a');
assertClose(res.b, 3, 1e-9, 'b');
assertClose(res.r2, 1, 1e-9, 'R^2');
assertClose(res.r2Transform, 1, 1e-9, 'R^2 tuyến tính hóa');
assertError(@() regressPower([0 1 2], [1 2 3]), 'RegressPower:InvalidData');
assertError(@() regressPower([1 2 3], [1 -2 3]), 'RegressPower:InvalidData');
assertError(@() regressPower([2 2 2], [1 2 3]), 'RegressPower:ConstantX');
end

function checkRegressExponential()
xe = [-1 0 1 2];
ye = 3 * exp(0.5 * xe);
res = regressExponential(xe, ye);
assertClose(res.a, 3, 1e-9, 'a');
assertClose(res.b, 0.5, 1e-9, 'b');
assertClose(res.r2, 1, 1e-9, 'R^2');
assertClose(res.r2Transform, 1, 1e-9, 'R^2 tuyến tính hóa');
end

function checkDifferentiateData()
x = [0.1 0.3 0.5 0.7 0.9];
y = [0.1002 0.3047 0.5236 0.7754 1.1198];
resC = differentiateData(x, y, 'central', 0.5);
assertClose(resC.derivative, (y(4) - y(2)) / 0.4, 1e-12, 'Trung tâm');
assertClose(resC.x, 0.5, 1e-12, 'Điểm tính trung tâm');
assertClose(resC.hLeft, 0.2, 1e-12, 'Bước trái');
assertClose(resC.hRight, 0.2, 1e-12, 'Bước phải');
resF = differentiateData(x, y, 'forward', 0.3);
assertClose(resF.derivative, (y(3) - y(2)) / 0.2, 1e-12, 'Tiến');
resB = differentiateData(x, y, 'backward', 0.3);
assertClose(resB.derivative, (y(2) - y(1)) / 0.2, 1e-12, 'Lùi');
% Bậc O(h²) trên lưới không đều với y = x.^2 (công thức 3 điểm chính xác với đa thức bậc 2).
xn = [0 0.1 0.4 1.0 1.5];
yn = xn.^2;
resF2 = differentiateData(xn, yn, 'forward', 0.4, 'O(h²)');
assertClose(resF2.derivative, 0.8, 1e-9, 'Tiến O(h²) lưới không đều');
resB2 = differentiateData(xn, yn, 'backward', 0.4, 'O(h²)');
assertClose(resB2.derivative, 0.8, 1e-9, 'Lùi O(h²) lưới không đều');
allF2 = differentiateData(xn, yn, 'forward', [], 'O(h²)');
assertClose(allF2.derivative, 2 * allF2.x, 1e-9, 'Tiến O(h²) toàn bộ nút');
assertClose(allF2.x, xn(1:end-2), 1e-12, 'Chỉ số tiến O(h²)');
allB2 = differentiateData(xn, yn, 'backward', [], 'O(h²)');
assertClose(allB2.derivative, 2 * allB2.x, 1e-9, 'Lùi O(h²) toàn bộ nút');
assertClose(allB2.x, xn(3:end), 1e-12, 'Chỉ số lùi O(h²)');
resC1 = differentiateData(xn, yn, 'central', 0.4, 'O(h)');
assertClose(resC1.derivative, 0.8, 1e-9, 'Trung tâm luôn O(h²)');
assertError(@() differentiateData(xn, yn, 'forward', 1.0, 'O(h²)'), ...
    'DifferentiateData:NoForwardNeighbor');
assertError(@() differentiateData(xn, yn, 'backward', 0.1, 'O(h²)'), ...
    'DifferentiateData:NoBackwardNeighbor');
assertError(@() differentiateData(xn, yn, 'forward', 0.4, 'O(h^3)'), ...
    'DifferentiateData:InvalidOrder');
% Lưới 2 nút: O(h²) tiến/lùi toàn bộ nút phải báo thiếu nút.
x2 = [0 1];
y2 = x2.^2;
assertError(@() differentiateData(x2, y2, 'forward', [], 'O(h²)'), ...
    'DifferentiateData:NotEnoughNodes');
assertError(@() differentiateData(x2, y2, 'backward', [], 'O(h²)'), ...
    'DifferentiateData:NotEnoughNodes');
end

function checkDifferentiateFunction()
f = @(x) x.^2;
[tien, lui, trungtam] = differentiateFunction(f, 2, 1e-4);
assertClose(tien, 4, 1e-7, 'Tiến x^2 tại x=2');
assertClose(lui, 4, 1e-7, 'Lùi x^2 tại x=2');
assertClose(trungtam, 4, 1e-7, 'Trung tâm x^2 tại x=2');
[tien, lui, trungtam] = differentiateFunction(@(x) sin(x), 0.5, 1e-4);
assertClose(tien, cos(0.5), 1e-5, 'Tiến sin tại x=0.5');
assertClose(lui, cos(0.5), 1e-5, 'Lùi sin tại x=0.5');
assertClose(trungtam, cos(0.5), 1e-7, 'Trung tâm sin tại x=0.5');
% Bậc O(h) và O(h²) tường minh.
[tien, lui, trungtam] = differentiateFunction(f, 2, 1e-4, 'O(h)');
assertClose(tien, 4 + 1e-4, 1e-8, 'Tiến O(h) x^2 tại x=2');
assertClose(lui, 4 - 1e-4, 1e-8, 'Lùi O(h) x^2 tại x=2');
assertClose(trungtam, 4, 1e-8, 'Trung tâm O(h) vẫn là O(h²)');
[tien, lui, trungtam] = differentiateFunction(f, 2, 1e-4, 'O(h²)');
assertClose(tien, 4, 1e-8, 'Tiến O(h²) x^2 tại x=2');
assertClose(lui, 4, 1e-8, 'Lùi O(h²) x^2 tại x=2');
assertClose(trungtam, 4, 1e-8, 'Trung tâm O(h²) x^2 tại x=2');
assertError(@() differentiateFunction(f, 2, 1e-4, 'O(h^3)'), ...
    'DifferentiateFunction:InvalidOrder');
assertError(@() differentiateFunction(f, 2, 0), ...
    'DifferentiateFunction:InvalidStep');
end

function checkIntegrateTrapezoidData()
x = [0 0.25 0.5 0.75 1];
assertClose(integrateTrapezoidData(x, x.^2), 0.34375, 1e-12, 'Lưới đều');
xn = [0 0.1 0.5 1];
assertClose(integrateTrapezoidData(xn, xn.^2), 0.365, 1e-12, 'Lưới không đều');
end

function checkIntegrateTrapezoidFunction()
f = @(x) x.^2;
assertClose(integrateTrapezoidFunction(f, 0, 1, 100), 1/3, 1e-4, 'x^2 trên [0,1]');
assertClose(integrateTrapezoidFunction(@(x) 2 * x + 1, 0, 1, 1), 2, 1e-12, ...
    'Hàm bậc nhất với N=1');
assertError(@() integrateTrapezoidFunction(f, 0, 1, 0), ...
    'IntegrateTrapezoidFunction:InvalidN');
assertError(@() integrateTrapezoidFunction(@(x) 1 ./ sqrt(x), 0, 1, 10), ...
    'IntegrateTrapezoidFunction:InvalidResult');
end

function checkIntegrateSimpson13()
f3 = @(x) x.^3;
assertClose(integrateSimpson13(f3, 0, 1, 2), 0.25, 1e-12, 'x^3 trên [0,1]');
assertClose(integrateSimpson13(@(x) sin(x), 0, pi, 100), 2, 1e-7, ...
    'sin trên [0,pi]');
assertError(@() integrateSimpson13(f3, 0, 1, 3), ...
    'IntegrateSimpson13:InvalidN');
assertError(@() integrateSimpson13(@(x) 1 ./ sqrt(x), 0, 1, 10), ...
    'IntegrateSimpson13:InvalidResult');
end

function checkIntegrateSimpson38()
f3 = @(x) x.^3;
assertClose(integrateSimpson38(f3, 0, 1, 3), 0.25, 1e-12, 'x^3 trên [0,1]');
assertClose(integrateSimpson38(@(x) sin(x), 0, pi, 99), 2, 1e-7, ...
    'sin trên [0,pi]');
end

function checkParseNumericVector()
assertClose(parseNumericVector('[1, 2.5 -3e-2; 4]'), [1 2.5 -0.03 4], 0, ...
    'Vector có ngoặc');
assertClose(parseNumericVector('.5, 5.'), [0.5 5], 0, 'Số không có phần nguyên');
assertClose(parseNumericVector('  7  '), 7, 0, 'Một số');
assertError(@() parseNumericVector('1+2'), 'ParseNumericVector:InvalidToken');
assertError(@() parseNumericVector('system("calc")'), ...
    'ParseNumericVector:InvalidToken');
assertError(@() parseNumericVector('[1 2'), 'ParseNumericVector:UnbalancedBracket');
end

function checkParseNumericScalar()
assertClose(parseNumericScalar(' 2.5 '), 2.5, 1e-12, 'Một số thực');
assertError(@() parseNumericScalar('1 2'), 'ParseNumericScalar:NotScalar');
end

function checkParseFunctionExpression()
f = parseFunctionExpression('x^2 + 2*x - 1');
assertClose(f([0 1 2]), [-1 2 7], 1e-12, 'Đa thức bậc hai');
g = parseFunctionExpression('-x^2');
assertClose(g(2), -4, 1e-12, 'Dấu trừ đơn nhất');
h = parseFunctionExpression('sin(pi*x) + exp(x)');
assertClose(h([0 1]), [1 exp(1)], 1e-12, 'Hàm lượng giác và exp');
p = parseFunctionExpression('2^3^2');
assertClose(p(0), 512, 1e-12, 'Luỹ thừa kết hợp phải');
assertError(@() parseFunctionExpression('system(1)'), ...
    'ParseFunctionExpression:UnknownIdentifier');
assertError(@() parseFunctionExpression('eval(x)'), ...
    'ParseFunctionExpression:UnknownIdentifier');
assertError(@() parseFunctionExpression('x; disp(1)'), ...
    'ParseFunctionExpression:InvalidCharacter');
end

function assertClose(actual, expected, tol, label)
if ~isnumeric(actual) || ~isequal(size(actual), size(expected))
    error('KiemTra:SaiKichThuoc', '%s: kích thước kết quả không khớp.', label);
end
diff = abs(double(actual) - double(expected));
if any(~isfinite(diff(:))) || any(diff(:) > tol)
    error('KiemTra:SaiGiaTri', '%s: sai (lệch %.3g > %.3g).', ...
        label, max(diff(:)), tol);
end
end

function assertTrue(cond, msg)
if ~islogical(cond) && ~isnumeric(cond)
    error('KiemTra:KhongPhaiDieuKien', '%s', msg);
end
if ~isscalar(cond) || ~cond
    error('KiemTra:ThatBai', '%s', msg);
end
end

function assertError(fn, id)
try
    fn();
catch err
    if ~strcmp(err.identifier, id)
        error('KiemTra:SaiMaLoi', 'Mong mã lỗi %s, nhận được %s: %s', ...
            id, err.identifier, err.message);
    end
    return;
end
error('KiemTra:KhongCoLoi', 'Không báo lỗi %s như mong đợi.', id);
end
