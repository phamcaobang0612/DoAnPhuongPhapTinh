function [a, b, R2, f, s] = hoiquy_tuyentinh(x, y)
%HOIQUY_TUYENTINH Hoi quy tuyen tinh y = a + b*x bang binh phuong toi thieu.
%   [a, b, R2, f, s] = hoiquy_tuyentinh(x, y)
%
%   b = (n*sum(x.*y) - sum(x)*sum(y)) / (n*sum(x.^2) - sum(x)^2)
%   a = mean(y) - b*mean(x)
%
%   a, b : he so
%   R2   : he so xac dinh
%   f    : function handle @(x) a + b.*x (vector hoa)
%   s    : chuoi phuong trinh, vd 'y = 0.05 + 1.99x'

    x = x(:)';  y = y(:)';
    n = numel(x);
    if n ~= numel(y)
        error('x và y phải có cùng số phần tử.');
    end
    if n < 2
        error('Cần ít nhất 2 điểm dữ liệu để hồi quy.');
    end
    if any(~isfinite(x)) || any(~isfinite(y))
        error('Dữ liệu không được chứa NaN hoặc Inf.');
    end

    Sx = sum(x);  Sy = sum(y);
    Sxy = sum(x .* y);  Sxx = sum(x.^2);
    mau = n*Sxx - Sx^2;
    if abs(mau) <= 1e-12 * max(1, n*Sxx)
        error('Các giá trị x đều bằng nhau, không hồi quy được.');
    end

    b = (n*Sxy - Sx*Sy) / mau;
    a = Sy/n - b*Sx/n;

    f = @(t) a + b .* t;
    R2 = heso_xacdinh(y, f(x));

    if b < 0, dau = '-'; else, dau = '+'; end
    s = sprintf('y = %.6g %s %.6gx', a, dau, abs(b));
end
