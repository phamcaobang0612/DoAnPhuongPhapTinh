function [x, n, bang, cot] = newton_raphson(f, a, b, tol)
%NEWTON_RAPHSON Tim nghiem f(x) = 0 tren [a, b] bang phuong phap Newton (tiep tuyen).
%   [x, n] = newton_raphson(f, a, b, tol)
%   [x, n, bang, cot] = newton_raphson(f, a, b, tol)
%
%   Cong thuc lap: x(k+1) = x(k) - f(x(k)) / f'(x(k))
%   f' va f'' tinh xap xi bang sai phan trung tam.
%   Chon x0 theo dieu kien Fourier: x0 la dau mut thoa f(x0)*f''(x0) > 0
%   (neu khong co thi lay x0 = (a + b)/2).
%   Dung khi |x(k+1) - x(k)| < tol.
%
%   x    : nghiem gan dung
%   n    : so lan lap
%   bang : bang cac buoc lap [n, x(k), f(x(k)), f'(x(k)), x(k+1), |x(k+1) - x(k)|]
%   cot  : ten cac cot cua bang

    if a >= b, error('Khoảng phân ly phải thỏa a < b.'); end
    if tol <= 0, error('Sai số cho phép phải > 0.'); end

    d1 = @(x) (f(x + buoc(x)) - f(x - buoc(x))) ./ (2*buoc(x));
    d2 = @(x) (f(x + 1e3*buoc(x)) - 2*f(x) + f(x - 1e3*buoc(x))) ./ (1e3*buoc(x)).^2;

    % Chon diem xuat phat theo dieu kien Fourier
    if f(a) * d2(a) > 0
        x = a;
    elseif f(b) * d2(b) > 0
        x = b;
    else
        x = (a + b) / 2;
    end

    cot = {'n', 'x(k)', 'f(x(k))', 'f''(x(k))', 'x(k+1)', '|x(k+1) - x(k)|'};
    bang = zeros(0, 6);

    nMax = 100;
    for n = 1:nMax
        fx = f(x);
        dfx = d1(x);
        if ~isfinite(dfx) || abs(dfx) < 1e-14
            error('f''(x) ≈ 0 tại x = %g, phương pháp Newton không tiếp tục được.', x);
        end
        xm = x - fx / dfx;
        if ~isfinite(xm)
            error('Phương pháp Newton phân kỳ ở bước %d.', n);
        end
        sai = abs(xm - x);
        bang(n, :) = [n, x, fx, dfx, xm, sai]; %#ok<AGROW>
        x = xm;
        if sai < tol
            return;
        end
    end
    error('Phương pháp Newton không hội tụ sau %d bước. Hãy thu hẹp khoảng phân ly.', nMax);
end

function h = buoc(x)
    h = 1e-6 * max(1, abs(x));
end
