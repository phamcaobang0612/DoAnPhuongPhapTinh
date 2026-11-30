function d = daoham_xapxi(fv, h, pp, bac)
% DAOHAM_XAPXI Tinh dao ham xap xi tai x0 theo sai phan tien, lui, trung tam.
%   fv  : vector 5 phan tu [f(x0-2h), f(x0-h), f(x0), f(x0+h), f(x0+2h)]
%         (diem nao khong co du lieu thi la NaN)
%   h   : buoc nhay (h > 0)
%   pp  : 'tien', 'lui', hoac 'trungtam'
%   bac : 1 (sai so O(h)) hoac 2 (sai so O(h^2))

if ~isnumeric(fv) || numel(fv) ~= 5
    error('Vector fv phải gồm đúng 5 phần tử [f(x0-2h), f(x0-h), f(x0), f(x0+h), f(x0+2h)].');
end
if ~isnumeric(h) || ~isscalar(h) || ~isfinite(h) || h <= 0
    error('Bước h phải là một số thực dương hữu hạn.');
end
if ~isnumeric(bac) || ~isscalar(bac) || ~ismember(bac, [1, 2])
    error('Bậc sai số chỉ nhận giá trị 1 (O(h)) hoặc 2 (O(h^2)).');
end

pp = lower(strtrim(char(pp)));

switch pp
    case 'tien'
        if bac == 1
            if isnan(fv(3)) || isnan(fv(4))
                error('Thiếu dữ liệu f(x0) hoặc f(x0+h) để tính xấp xỉ tiến O(h).');
            end
            d = (fv(4) - fv(3)) / h;
        else
            if isnan(fv(3)) || isnan(fv(4)) || isnan(fv(5))
                error('Thiếu dữ liệu f(x0), f(x0+h) hoặc f(x0+2h) để tính xấp xỉ tiến O(h^2).');
            end
            d = (-fv(5) + 4*fv(4) - 3*fv(3)) / (2*h);
        end

    case 'lui'
        if bac == 1
            if isnan(fv(2)) || isnan(fv(3))
                error('Thiếu dữ liệu f(x0-h) hoặc f(x0) để tính xấp xỉ lùi O(h).');
            end
            d = (fv(3) - fv(2)) / h;
        else
            if isnan(fv(1)) || isnan(fv(2)) || isnan(fv(3))
                error('Thiếu dữ liệu f(x0-2h), f(x0-h) hoặc f(x0) để tính xấp xỉ lùi O(h^2).');
            end
            d = (3*fv(3) - 4*fv(2) + fv(1)) / (2*h);
        end

    case 'trungtam'
        % Cong thuc sai phan trung tam 2 diem co bac sai so tu nhien la O(h^2)
        if isnan(fv(2)) || isnan(fv(4))
            error('Thiếu dữ liệu f(x0-h) hoặc f(x0+h) để tính xấp xỉ trung tâm.');
        end
        d = (fv(4) - fv(2)) / (2*h);

    otherwise
        error('Phương pháp đạo hàm không hợp lệ. Chỉ nhận ''tien'', ''lui'' hoặc ''trungtam''.');
end
end