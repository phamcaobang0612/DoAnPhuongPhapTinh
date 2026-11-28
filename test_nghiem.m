% TEST_NGHIEM  Kiem tra cac ham cua Tab Nghiem (Bang).
% Chay: go test_nghiem trong Command Window.
% Moi dong in: phuong phap | nghiem tim duoc | dap an | sai so | so lan lap

clc;
fprintf('===== TEST HAM DUNG CHUNG =====\n');
v = chuoi2vec('1, 2.5 -3 [4]');
fprintf('chuoi2vec(''1, 2.5 -3 [4]'') = [%s]  -> %s\n', num2str(v), ketqua(isequal(v, [1 2.5 -3 4])));
f = chuoi2ham('x^2 - 2');
fprintf('chuoi2ham(''x^2 - 2'') tai x = [1 2]: [%s]  -> %s\n', num2str(f([1 2])), ketqua(isequal(f([1 2]), [-1 2])));
f = chuoi2ham('e^x = 2');
fprintf('chuoi2ham(''e^x = 2'') tai x = ln2: %.2e  -> %s\n', f(log(2)), ketqua(abs(f(log(2))) < 1e-12));

% Cac bai test: {chuoi ham, a, b, dap an}
baitest = {
    'x^3 - x - 2',  1, 2,   1.52137970680457
    'cos(x) - x',   0, 1,   0.739085133215161
    'e^x - 2',      0, 1,   log(2)
    'x^2 - 2',      1, 2,   sqrt(2)
    'x*ln(x) - 1',  1, 2,   1.76322283435189
};
tol = 1e-6;

for k = 1:size(baitest, 1)
    [s, a, b, dapan] = baitest{k, :};
    f = chuoi2ham(s);
    fprintf('\n===== f(x) = %s, [a, b] = [%g, %g], sai so cho phep = %g =====\n', s, a, b, tol);
    fprintf('%-10s | %-16s | %-16s | %-9s | %s\n', 'Phuong phap', 'Nghiem', 'Dap an', 'Sai so', 'So lan lap');

    [x, n] = chiadoi(f, a, b, tol);
    inDong('Chia doi', x, dapan, n, tol);

    [x, n] = lap_don(f, [], (a + b)/2, tol);
    inDong('Lap', x, dapan, n, tol);

    [x, n] = newton_raphson(f, a, b, tol);
    inDong('Newton', x, dapan, n, tol);
end

fprintf('\n===== TEST BAO LOI =====\n');
try
    chiadoi(chuoi2ham('x^2 + 1'), -1, 1, tol);
    fprintf('Chia doi voi f(a)*f(b) > 0: KHONG bao loi -> SAI\n');
catch ME
    fprintf('Chia doi voi f(a)*f(b) > 0 bao loi: "%s" -> DUNG\n', ME.message);
end

function inDong(ten, x, dapan, n, tol)
    sai = abs(x - dapan);
    fprintf('%-10s | %-16.12f | %-16.12f | %-9.2e | %3d  -> %s\n', ten, x, dapan, sai, n, ketqua(sai < 10*tol));
end

function s = ketqua(ok)
    if ok, s = 'DUNG'; else, s = 'SAI'; end
end
