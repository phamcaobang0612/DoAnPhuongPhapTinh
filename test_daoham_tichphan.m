% test_daoham_tichphan.m
% Script kiem thu cac ham Tab Dao ham va Tab Tich phan
clc; clear;

fprintf('==========================================================\n');
fprintf('1A. TEST DAO HAM (goi y README): f(x) = sin(x) tai x0 = 0, h = 0.1\n');
fprintf('==========================================================\n');
f = @(x) sin(x);
x0 = 0; h = 0.1;
fv = [f(x0 - 2*h), f(x0 - h), f(x0), f(x0 + h), f(x0 + 2*h)];
d_dung = cos(x0); % = 1

d_tien1 = daoham_xapxi(fv, h, 'tien', 1);
d_tien2 = daoham_xapxi(fv, h, 'tien', 2);
d_lui1  = daoham_xapxi(fv, h, 'lui', 1);
d_lui2  = daoham_xapxi(fv, h, 'lui', 2);
d_tt2   = daoham_xapxi(fv, h, 'trungtam', 2);

fprintf('Tien O(h)      : %.6f | dap an = %.6f | sai so = %.2e\n', d_tien1, d_dung, abs(d_tien1 - d_dung));
fprintf('Tien O(h^2)    : %.6f | dap an = %.6f | sai so = %.2e\n', d_tien2, d_dung, abs(d_tien2 - d_dung));
fprintf('Lui O(h)       : %.6f | dap an = %.6f | sai so = %.2e\n', d_lui1,  d_dung, abs(d_lui1  - d_dung));
fprintf('Lui O(h^2)     : %.6f | dap an = %.6f | sai so = %.2e\n', d_lui2,  d_dung, abs(d_lui2  - d_dung));
fprintf('Trung tam O(h2): %.6f | dap an = %.6f | sai so = %.2e\n\n', d_tt2, d_dung, abs(d_tt2 - d_dung));

fprintf('==========================================================\n');
fprintf('1B. TEST DAO HAM (du lieu mac dinh app): f(x) = sin(x) tai x0 = 0.2, h = 0.1\n');
fprintf('==========================================================\n');
x0_2 = 0.2;
fv2 = [f(x0_2 - 2*h), f(x0_2 - h), f(x0_2), f(x0_2 + h), f(x0_2 + 2*h)];
d_dung2 = cos(x0_2);

d2_tien1 = daoham_xapxi(fv2, h, 'tien', 1);
d2_tien2 = daoham_xapxi(fv2, h, 'tien', 2);
d2_lui1  = daoham_xapxi(fv2, h, 'lui', 1);
d2_lui2  = daoham_xapxi(fv2, h, 'lui', 2);
d2_tt2   = daoham_xapxi(fv2, h, 'trungtam', 2);

fprintf('Tien O(h)      : %.6f | dap an = %.6f | sai so = %.2e\n', d2_tien1, d_dung2, abs(d2_tien1 - d_dung2));
fprintf('Tien O(h^2)    : %.6f | dap an = %.6f | sai so = %.2e\n', d2_tien2, d_dung2, abs(d2_tien2 - d_dung2));
fprintf('Lui O(h)       : %.6f | dap an = %.6f | sai so = %.2e\n', d2_lui1,  d_dung2, abs(d2_lui1  - d_dung2));
fprintf('Lui O(h^2)     : %.6f | dap an = %.6f | sai so = %.2e\n', d2_lui2,  d_dung2, abs(d2_lui2  - d_dung2));
fprintf('Trung tam O(h2): %.6f | dap an = %.6f | sai so = %.2e\n\n', d2_tt2, d_dung2, abs(d2_tt2 - d_dung2));

fprintf('==========================================================\n');
fprintf('2A. TEST TICH PHAN (du lieu mac dinh app): f(x) = x^2 tren [0, 3], N = 6\n');
fprintf('==========================================================\n');
x = [0 0.5 1 1.5 2 2.5 3];
y = [0 0.25 1 2.25 4 6.25 9];
I_dung = 9;

I_ht  = tichphan_hinhthang(x, y);
I_s13 = simpson13(x, y);
I_s38 = simpson38(x, y);

fprintf('Hinh thang     : %.6f | dap an = %.6f | sai so = %.2e\n', I_ht,  I_dung, abs(I_ht  - I_dung));
fprintf('Simpson 1/3    : %.6f | dap an = %.6f | sai so = %.2e\n', I_s13, I_dung, abs(I_s13 - I_dung));
fprintf('Simpson 3/8    : %.6f | dap an = %.6f | sai so = %.2e\n\n', I_s38, I_dung, abs(I_s38 - I_dung));

fprintf('==========================================================\n');
fprintf('2B. TEST TICH PHAN (ham so): f(x) = exp(x) tren [0, 1], N = 6\n');
fprintf('==========================================================\n');
x2 = linspace(0, 1, 7);
y2 = exp(x2);
I_dung2 = exp(1) - 1;

I2_ht  = tichphan_hinhthang(x2, y2);
I2_s13 = simpson13(x2, y2);
I2_s38 = simpson38(x2, y2);

fprintf('Hinh thang     : %.6f | dap an = %.6f | sai so = %.2e\n', I2_ht,  I_dung2, abs(I2_ht  - I_dung2));
fprintf('Simpson 1/3    : %.6f | dap an = %.6f | sai so = %.2e\n', I2_s13, I_dung2, abs(I2_s13 - I_dung2));
fprintf('Simpson 3/8    : %.6f | dap an = %.6f | sai so = %.2e\n\n', I2_s38, I_dung2, abs(I2_s38 - I_dung2));

fprintf('==========================================================\n');
fprintf('3. TEST BAT LOI DAU VAO\n');
fprintf('==========================================================\n');
try
    daoham_xapxi([NaN, NaN, 0, 0.1, NaN], 0.1, 'tien', 2);
catch ME
    fprintf('[OK - daoham_xapxi] %s\n', ME.message);
end
try
    simpson13([0 1 2 3], [0 1 4 9]); % N = 3 (le)
catch ME
    fprintf('[OK - simpson13]    %s\n', ME.message);
end
try
    simpson38([0 1 2 3 4], [0 1 4 9 16]); % N = 4 (khong chia het cho 3)
catch ME
    fprintf('[OK - simpson38]    %s\n', ME.message);
end