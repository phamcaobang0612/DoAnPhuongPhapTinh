function [a, b, R2, f, s] = hoiquy_mu(x, y)
%HOIQUY_MU Hoi quy ham mu y = a*b^x.
%   [a, b, R2, f, s] = hoiquy_mu(x, y)
%
%   Tuyen tinh hoa: ln(y) = ln(a) + x*ln(b)
%   Dat Y = ln(y), hoi quy tuyen tinh Y = A + B*x, roi a = e^A, b = e^B.
%   Dieu kien: moi y > 0.
%   R2 tinh tren du lieu goc y (khong phai tren ln(y)).

    x = x(:)';  y = y(:)';
    if numel(x) ~= numel(y)
        error('x và y phải có cùng số phần tử.');
    end
    if any(y <= 0)
        error('Hồi quy hàm mũ y = a·b^x yêu cầu mọi giá trị y > 0.');
    end

    [A, B] = hoiquy_tuyentinh(x, log(y));
    a = exp(A);
    b = exp(B);

    f = @(t) a .* b .^ t;
    R2 = heso_xacdinh(y, f(x));
    s = sprintf('y = %.6g·%.6g^x', a, b);
end
