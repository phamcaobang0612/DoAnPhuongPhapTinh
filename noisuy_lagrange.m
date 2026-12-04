function [P, fq] = noisuy_lagrange(x, y, xq)
%NOISUY_LAGRANGE Da thuc noi suy Lagrange.
%   [P, fq] = noisuy_lagrange(x, y, xq)
%   Cong thuc: P(t) = sum_i y(i) * L_i(t),
%   L_i(t) = prod_{j~=i} (t - x(j)) / (x(i) - x(j))
%   Dieu kien: cac x khac nhau doi mot.
%   P  : he so da thuc (bac cao -> thap), dung voi polyval
%   fq : gia tri P(xq), xq co the la so hoac vector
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

P = zeros(1, n);
for i = 1:n
    L = 1;          % tu so: prod (t - x(j))
    mau = 1;        % mau so: prod (x(i) - x(j))
    for j = [1:i-1, i+1:n]
        L = conv(L, [1, -x(j)]);
        mau = mau * (x(i) - x(j));
    end
    P = P + y(i) * L / mau;
end
fq = zeros(size(xq));
for i = 1:n
    Lq = ones(size(xq));
    for j = [1:i-1, i+1:n]
        Lq = Lq .* (xq - x(j)) / (x(i) - x(j));
    end
    fq = fq + y(i) * Lq;
end
end


%[appendix]{"version":"1.0"}
%---
