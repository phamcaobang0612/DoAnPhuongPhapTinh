% test_noisuy.m - kiem tra noi suy Newton, Lagrange, dathuc2str
% Test 1: y = x^2, noi suy tai 2.5 (dap an 6.25)
x = [1 2 3]; y = [1 4 9];
[~, fq] = noisuy_lagrange(x, y, 2.5);
fprintf('Lagrange: P(2.5) = %.6f | dap an = 6.25 | sai so = %.2e\n', fq, abs(fq - 6.25)); %[output:2c976295]
[~, fq] = noisuy_newton(x, y, 2.5);
fprintf('Newton  : P(2.5) = %.6f | dap an = 6.25 | sai so = %.2e\n', fq, abs(fq - 6.25)); %[output:6d4f9d31]

% Test 2: y = x^3, noi suy tai 1.5 (dap an 3.375)
x = [0 1 2 3]; y = x.^3;
[~, fq] = noisuy_lagrange(x, y, 1.5);
fprintf('Lagrange: P(1.5) = %.6f | dap an = 3.375 | sai so = %.2e\n', fq, abs(fq - 3.375)); %[output:5606f28a]
[P, fq, ~, sN] = noisuy_newton(x, y, 1.5);
fprintf('Newton  : P(1.5) = %.6f | dap an = 3.375 | sai so = %.2e\n', fq, abs(fq - 3.375)); %[output:5fde5429]
fprintf('Da thuc: %s\nDang Newton: %s\n', dathuc2str(P), sN); %[output:63383614]

% Test 3: du lieu mac dinh cua app, hai phuong phap phai cho cung ket qua
x = [1 2 3 4 5]; y = [2.1 3.9 6.2 7.8 10.1];
[P1, f1] = noisuy_newton(x, y, 2.5);
[P2, f2] = noisuy_lagrange(x, y, 2.5);
fprintf('Newton = %.6f | Lagrange = %.6f | lech = %.2e\n', f1, f2, abs(f1 - f2)); %[output:72f5e94f]
fprintf('Chenh lech he so toi da = %.2e\n', max(abs(P1 - P2))); %[output:1aa269da]

% Test 4: dathuc2str
fprintf('dathuc2str([2 -3 1]) = %s (dap an: 2x^2 - 3x + 1)\n', dathuc2str([2 -3 1])); %[output:1d31c5f2]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:2c976295]
%   data: {"dataType":"text","outputData":{"text":"Lagrange: P(2.5) = 6.250000 | dap an = 6.25 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:6d4f9d31]
%   data: {"dataType":"text","outputData":{"text":"Newton  : P(2.5) = 6.250000 | dap an = 6.25 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:5606f28a]
%   data: {"dataType":"text","outputData":{"text":"Lagrange: P(1.5) = 3.375000 | dap an = 3.375 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:5fde5429]
%   data: {"dataType":"text","outputData":{"text":"Newton  : P(1.5) = 3.375000 | dap an = 3.375 | sai so = 0.00e+00\n","truncated":false}}
%---
%[output:63383614]
%   data: {"dataType":"text","outputData":{"text":"Da thuc: x^3\nDang Newton: x + 3*x*(x - 1) + x*(x - 1)*(x - 2)\n","truncated":false}}
%---
%[output:72f5e94f]
%   data: {"dataType":"text","outputData":{"text":"Newton = 5.123437 | Lagrange = 5.123437 | lech = 1.19e-13\n","truncated":false}}
%---
%[output:1aa269da]
%   data: {"dataType":"text","outputData":{"text":"Chenh lech he so toi da = 1.33e-14\n","truncated":false}}
%---
%[output:1d31c5f2]
%   data: {"dataType":"text","outputData":{"text":"dathuc2str([2 -3 1]) = 2x^2 - 3x + 1 (dap an: 2x^2 - 3x + 1)\n","truncated":false}}
%---
