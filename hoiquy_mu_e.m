function [a, b, R2, f, s] = hoiquy_mu_e(x, y)
%HOIQUY_MU_E Hoi quy ham mu co so e: y = a*e^(b*x).
%   [a, b, R2, f, s] = hoiquy_mu_e(x, y)
%
%   Tuyen tinh hoa: ln(y) = ln(a) + b*x
%   Dat Y = ln(y), hoi quy tuyen tinh Y = A + B*x, roi a = e^A, b = B.
%   Dieu kien: moi y > 0.
%   R2 tinh tren du lieu goc y (khong phai tren ln(y)).

    x = x(:)';  y = y(:)';
    if numel(x) ~= numel(y)
        error('x và y phải có cùng số phần tử.');
    end
    if any(y <= 0)
        error('Hồi quy mũ e y = a·e^(bx) yêu cầu mọi giá trị y > 0.');
    end

    [A, B] = hoiquy_tuyentinh(x, log(y));
    a = exp(A);
    b = B;

    f = @(t) a .* exp(b .* t);
    R2 = heso_xacdinh(y, f(x));
    s = sprintf('y = %.6g·exp(%.6gx)', a, b);
end
