% TEST_HOIQUY  Kiem tra cac ham cua Tab Hoi quy (Dat).
% Chay: go test_hoiquy trong Command Window.
% Moi dong in: he so tim duoc | dap an | sai so | ket luan

clc;
tol = 1e-9;

fprintf('===== 1. DU LIEU DUNG CHINH XAC MO HINH (dap an biet truoc, R2 = 1) =====\n');

x = [1 2 3 4];  y = [3 5 7 9];
[a, b, R2, f, s] = hoiquy_tuyentinh(x, y);
inKetQua('Tuyen tinh  y = 1 + 2x', s, [a b R2], [1 2 1], tol);

x = [0 1 2 3];  y = 3 * 2.^x;
[a, b, R2, f, s] = hoiquy_mu(x, y);
inKetQua('Ham mu      y = 3*2^x', s, [a b R2], [3 2 1], tol);

x = [0 1 2];  y = [1 exp(1) exp(2)];
[a, b, R2, f, s] = hoiquy_mu_e(x, y);
inKetQua('Mu e        y = e^x', s, [a b R2], [1 1 1], tol);

x = [1 exp(1) exp(2)];  y = 2 + 3*log(x);
[a, b, R2, f, s] = hoiquy_logarit(x, y);
inKetQua('Logarit     y = 2 + 3ln(x)', s, [a b R2], [2 3 1], tol);

fprintf('\n===== 2. DU LIEU CO SAI SO (doi chieu voi polyfit cua MATLAB) =====\n');

x = [1 2 3 4 5];  y = [2.1 3.9 6.2 7.8 10.1];
[a, b, R2, f, s] = hoiquy_tuyentinh(x, y);
p = polyfit(x, y, 1);
inKetQua('Tuyen tinh (du lieu mac dinh cua app)', s, [a b], [p(2) p(1)], 1e-9);
fprintf('    R2 = %.6f | du doan tai x = 6: y = %.6f (dap an 0.05 + 1.99*6 = 11.99)\n', R2, f(6));

x = 1:9;  y = [1 1.5 2 3 4 5 8 10 13];
[a, b, R2, f, s] = hoiquy_tuyentinh(x, y);
p = polyfit(x, y, 1);
inKetQua('Tuyen tinh (Bai 6 thuc hanh)', s, [a b], [p(2) p(1)], 1e-9);
fprintf('    R2 = %.6f (tinh tay: 0.9144)\n', R2);

[a, b, R2, f, s] = hoiquy_mu_e(x, y);
p = polyfit(x, log(y), 1);
inKetQua('Mu e (cung du lieu)', s, [a b], [exp(p(2)) p(1)], 1e-9);
fprintf('    R2 = %.6f -> khop tot hon tuyen tinh\n', R2);

[a, b, R2, f, s] = hoiquy_mu(x, y);
inKetQua('Ham mu (cung du lieu)', s, [a b], [exp(p(2)) exp(p(1))], 1e-9);

x = [2.5 3.5 5 6 7.5 10 12.5 15 17.5 20];  y = [13 11 8.5 8.2 7 6.2 5.2 4.8 4.6 4.3];
[a, b, R2, f, s] = hoiquy_logarit(x, y);
p = polyfit(log(x), y, 1);
inKetQua('Logarit', s, [a b], [p(2) p(1)], 1e-9);
fprintf('    R2 = %.6f\n', R2);

fprintf('\n===== 3. HE SO XAC DINH =====\n');
inKetQua('R2 khi yhat = y', '', heso_xacdinh([1 2 3], [1 2 3]), 1, tol);
inKetQua('R2 khi yhat = mean(y)', '', heso_xacdinh([1 2 3], [2 2 2]), 0, tol);

fprintf('\n===== 4. TEST BAO LOI =====\n');
thuLoi('Ham mu voi y <= 0', @() hoiquy_mu([1 2 3], [1 -2 3]));
thuLoi('Mu e voi y <= 0', @() hoiquy_mu_e([1 2 3], [0 2 3]));
thuLoi('Logarit voi x <= 0', @() hoiquy_logarit([0 1 2], [1 2 3]));
thuLoi('Moi x bang nhau', @() hoiquy_tuyentinh([2 2 2], [1 2 3]));
thuLoi('x, y khac so phan tu', @() hoiquy_tuyentinh([1 2 3], [1 2]));

function inKetQua(ten, s, kq, dapan, tol)
    sai = max(abs(kq - dapan));
    fprintf('%-38s | %-28s | ket qua [%s] | dap an [%s] | sai so %.2e -> %s\n', ...
        ten, s, num2str(kq, '%.6g  '), num2str(dapan, '%.6g  '), sai, ketqua(sai < tol));
end

function thuLoi(ten, ham)
    try
        ham();
        fprintf('%-24s: KHONG bao loi -> SAI\n', ten);
    catch ME
        fprintf('%-24s: bao loi "%s" -> DUNG\n', ten, ME.message);
    end
end

function s = ketqua(ok)
    if ok, s = 'DUNG'; else, s = 'SAI'; end
end
