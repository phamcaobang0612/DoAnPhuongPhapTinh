function [a, b, R2, f, s] = hoiquy_logarit(x, y)
%HOIQUY_LOGARIT Hoi quy logarit y = a + b*ln(x).
%   [a, b, R2, f, s] = hoiquy_logarit(x, y)
%
%   Dat X = ln(x), hoi quy tuyen tinh y = a + b*X.
%   Dieu kien: moi x > 0.

    x = x(:)';  y = y(:)';
    if numel(x) ~= numel(y)
        error('x và y phải có cùng số phần tử.');
    end
    if any(x <= 0)
        error('Hồi quy logarit y = a + b·ln(x) yêu cầu mọi giá trị x > 0.');
    end

    [a, b] = hoiquy_tuyentinh(log(x), y);

    f = @(t) a + b .* log(t);
    R2 = heso_xacdinh(y, f(x));

    if b < 0, dau = '-'; else, dau = '+'; end
    s = sprintf('y = %.6g %s %.6g·ln(x)', a, dau, abs(b));
end
