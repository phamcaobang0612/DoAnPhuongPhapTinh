function [x, n, bang, cot] = lap_don(f, g, x0, tol)
%LAP_DON Tim nghiem f(x) = 0 bang phuong phap lap don x(k+1) = g(x(k)).
%   [x, n] = lap_don(f, g, x0, tol)
%   [x, n, bang, cot] = lap_don(f, g, x0, tol)
%
%   g  : ham lap (function handle). Neu g = [] thi tu tao
%            g(x) = x - f(x) / f'(x0)
%        (f'(x0) tinh xap xi bang sai phan trung tam). Khi do g'(x*) ~ 0
%        gan nghiem nen phep lap hoi tu (dieu kien |g'(x)| < 1).
%   x0 : gia tri ban dau
%   Dung khi |x(k+1) - x(k)| < tol.
%
%   x    : nghiem gan dung
%   n    : so lan lap
%   bang : bang cac buoc lap [n, x(k), x(k+1), |x(k+1) - x(k)|]
%   cot  : ten cac cot cua bang

    if tol <= 0, error('Sai số cho phép phải > 0.'); end

    if isempty(g)
        h = 1e-6 * max(1, abs(x0));
        d0 = (f(x0 + h) - f(x0 - h)) / (2*h);
        if ~isfinite(d0) || abs(d0) < 1e-12
            error('Không tự tạo được hàm lặp g(x) vì f''(x0) ≈ 0 tại x0 = %g.', x0);
        end
        g = @(x) x - f(x) / d0;
    end

    cot = {'n', 'x(k)', 'x(k+1)', '|x(k+1) - x(k)|'};
    bang = zeros(0, 4);

    nMax = 1000;
    x = x0;
    for n = 1:nMax
        xm = g(x);
        if ~isfinite(xm)
            error('Phép lặp phân kỳ (x không xác định ở bước %d). Hãy chọn hàm lặp g(x) khác.', n);
        end
        sai = abs(xm - x);
        bang(n, :) = [n, x, xm, sai]; %#ok<AGROW>
        x = xm;
        if sai < tol
            return;
        end
    end
    error('Phép lặp không hội tụ sau %d bước. Hãy chọn x0 hoặc hàm lặp g(x) khác.', nMax);
end
