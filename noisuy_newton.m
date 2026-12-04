function [P, fq, D, sN] = noisuy_newton(x, y, xq)
%NOISUY_NEWTON Da thuc noi suy Newton (ty sai phan chia).
%   [P, fq, D, sN] = noisuy_newton(x, y, xq)
%   Cong thuc: P(t) = c1 + c2(t-x1) + c3(t-x1)(t-x2) + ...
%   ty sai phan: D(i,j) = (D(i+1,j-1) - D(i,j-1)) / (x(i+j-1) - x(i))
%   Dieu kien: cac x khac nhau doi mot.
%   P  : he so da thuc (bac cao -> thap), dung voi polyval
%   fq : gia tri P(xq), xq co the la so hoac vector
%   D  : bang ty sai phan, hang 1 la cac he so c1, c2, ...
%   sN : chuoi da thuc dang Newton
if ~isnumeric(x) || ~isnumeric(y) || ~isnumeric(xq) || isempty(x)
    error('Dữ liệu x, y và giá trị cần nội suy phải là số.');
end
x = x(:).'; y = y(:).';
n = numel(x);
if numel(y) ~= n
    error('x và y phải có cùng số phần tử.');
end
if n < 2
    error('Cần ít nhất 2 điểm dữ liệu để nội suy.');
end
if any(~isfinite(x)) || any(~isfinite(y))
    error('Dữ liệu x, y không được chứa NaN hoặc Inf.');
end
if numel(unique(x)) ~= n
    error('Các giá trị x không được trùng nhau.');
end

% Bang ty sai phan
D = zeros(n, n);
D(:, 1) = y(:);
for j = 2:n
    for i = 1:n-j+1
        D(i, j) = (D(i+1, j-1) - D(i, j-1)) / (x(i+j-1) - x(i));
    end
end
c = D(1, :);

% Quy ve he so da thuc: c1 + (t-x1)(c2 + (t-x2)(c3 + ...))
P = c(n);
for k = n-1:-1:1
    P = conv(P, [1, -x(k)]);
    P(end) = P(end) + c(k);
end
% Tinh fq truc tiep tu dang Newton (long nhau), khong qua he so khai trien P
fq = c(n) * ones(size(xq));
for k = n-1:-1:1
    fq = fq .* (xq - x(k)) + c(k);
end

% Chuoi da thuc dang Newton
sN = '';
tich = '';
for k = 1:n
    if k > 1, tich = [tich, '*', thua_so(x(k-1))]; end 
    ck = c(k);
    if abs(ck) < 1e-12, continue; end
    if k == 1
        term = sprintf('%.4g', abs(ck));
    elseif abs(abs(ck) - 1) < 1e-12
        term = tich(2:end);
    else
        term = [sprintf('%.4g', abs(ck)), tich];
    end
    if isempty(sN)
        if ck < 0, sN = ['-', term]; else, sN = term; end
    elseif ck < 0
        sN = [sN, ' - ', term];
    else
        sN = [sN, ' + ', term];
    end
end
if isempty(sN), sN = '0'; end
end
function s = thua_so(xi)
if xi == 0
    s = 'x';
elseif xi > 0
    s = sprintf('(x - %.10g)', xi);
else
    s = sprintf('(x + %.10g)', -xi);
end
end


%[appendix]{"version":"1.0"}
%---
