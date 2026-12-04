% test_noisuy.m - kiem tra noi suy Newton, Lagrange, dathuc2str
% Test 1: y = x^2, noi suy tai 2.5 (dap an 6.25)
x = [1 2 3]; y = [1 4 9];
[~, fq] = noisuy_lagrange(x, y, 2.5);
fprintf('Lagrange: P(2.5) = %.6f | dap an = 6.25 | sai so = %.2e\n', fq, abs(fq - 6.25)); %[output:8152cc9b]
[~, fq] = noisuy_newton(x, y, 2.5);
fprintf('Newton  : P(2.5) = %.6f | dap an = 6.25 | sai so = %.2e\n', fq, abs(fq - 6.25)); %[output:06957b93]

% Test 2: y = x^3, noi suy tai 1.5 (dap an 3.375)
x = [0 1 2 3]; y = x.^3;
[~, fq] = noisuy_lagrange(x, y, 1.5);
fprintf('Lagrange: P(1.5) = %.6f | dap an = 3.375 | sai so = %.2e\n', fq, abs(fq - 3.375)); %[output:732c6925]
[P, fq, ~, sN] = noisuy_newton(x, y, 1.5);
fprintf('Newton  : P(1.5) = %.6f | dap an = 3.375 | sai so = %.2e\n', fq, abs(fq - 3.375)); %[output:119399d5]
fprintf('Da thuc: %s\nDang Newton: %s\n', dathuc2str(P), sN); %[output:21b4dd49]

% Test 3: du lieu mac dinh cua app, hai phuong phap phai cho cung ket qua
x = [1 2 3 4 5]; y = [2.1 3.9 6.2 7.8 10.1];
[P1, f1] = noisuy_newton(x, y, 2.5);
[P2, f2] = noisuy_lagrange(x, y, 2.5);
fprintf('Newton = %.6f | Lagrange = %.6f | lech = %.2e\n', f1, f2, abs(f1 - f2)); %[output:54bd9609]
fprintf('Chenh lech he so toi da = %.2e\n', max(abs(P1 - P2))); %[output:8d4d76ed]

% Test 4: dathuc2str
fprintf('dathuc2str([2 -3 1]) = %s (dap an: 2x^2 - 3x + 1)\n', dathuc2str([2 -3 1])); %[output:1b201103]

% Test 5: x lon (du lieu theo nam), dap an = 5.1234375
x = 2020:2024; y = [2.1 3.9 6.2 7.8 10.1];
[~, f1] = noisuy_newton(x, y, 2021.5);
[~, f2] = noisuy_lagrange(x, y, 2021.5);
fprintf('x theo nam: Newton = %.7f | Lagrange = %.7f | dap an = 5.1234375\n', f1, f2); %[output:633fa7a8]


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:8152cc9b]
%   data: {"dataType":"text","outputData":{"text":"Lagrange: P(2.5) = 6.250000 | dap an = 6.25 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:06957b93]
%   data: {"dataType":"text","outputData":{"text":"Newton  : P(2.5) = 6.250000 | dap an = 6.25 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:732c6925]
%   data: {"dataType":"text","outputData":{"text":"Lagrange: P(1.5) = 3.375000 | dap an = 3.375 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:119399d5]
%   data: {"dataType":"text","outputData":{"text":"Newton  : P(1.5) = 3.375000 | dap an = 3.375 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:21b4dd49]
%   data: {"dataType":"text","outputData":{"text":"Da thuc: x^3\nDang Newton: x + 3*x*(x - 1) + x*(x - 1)*(x - 2)\n","truncated":false}}
%---
%[output:54bd9609]
%   data: {"dataType":"text","outputData":{"text":"Newton = 5.123437 | Lagrange = 5.123437 | lech = 0.00e+00\n","truncated":false}}
%---
%[output:8d4d76ed]
%   data: {"dataType":"text","outputData":{"text":"Chenh lech he so toi da = 1.33e-14\n","truncated":false}}
%---
%[output:1b201103]
%   data: {"dataType":"text","outputData":{"text":"dathuc2str([2 -3 1]) = 2x^2 - 3x + 1 (dap an: 2x^2 - 3x + 1)\n","truncated":false}}
%---
%[output:633fa7a8]
%   data: {"dataType":"text","outputData":{"text":"x theo nam: Newton = 5.1234375 | Lagrange = 5.1234375 | dap an = 5.1234375\n","truncated":false}}
%---
