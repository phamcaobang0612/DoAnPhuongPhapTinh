function [x, n, bang, cot] = chiadoi(f, a, b, tol)
%CHIADOI Tim nghiem f(x) = 0 tren [a, b] bang phuong phap chia doi.
%   [x, n] = chiadoi(f, a, b, tol)
%   [x, n, bang, cot] = chiadoi(f, a, b, tol)
%
%   Dieu kien: f lien tuc tren [a, b] va f(a)*f(b) < 0.
%   Moi buoc: c = (a + b)/2; giu lai nua khoang ma f doi dau.
%   Dung khi (b - a)/2 < tol hoac f(c) = 0.
%
%   x    : nghiem gan dung
%   n    : so lan lap
%   bang : bang cac buoc lap [n, a, b, c, f(c), (b-a)/2]
%   cot  : ten cac cot cua bang

    if a >= b, error('Khoảng phân ly phải thỏa a < b.'); end
    if tol <= 0, error('Sai số cho phép phải > 0.'); end

    fa = f(a);  fb = f(b);
    cot = {'n', 'a', 'b', 'c', 'f(c)', '(b-a)/2'};
    bang = zeros(0, 6);

    if fa == 0, x = a; n = 0; return; end
    if fb == 0, x = b; n = 0; return; end
    if fa * fb > 0
        error('f(a) và f(b) cùng dấu (f(%g) = %.4g, f(%g) = %.4g). Hãy chọn khoảng phân ly khác.', a, fa, b, fb);
    end

    nMax = 1000;
    for n = 1:nMax
        c = (a + b) / 2;
        fc = f(c);
        bang(n, :) = [n, a, b, c, fc, (b - a)/2]; %#ok<AGROW>
        if fc == 0 || (b - a)/2 < tol
            x = c;
            return;
        end
        if fa * fc < 0
            b = c;
        else
            a = c;  fa = fc;
        end
    end
    x = (a + b) / 2;
end
