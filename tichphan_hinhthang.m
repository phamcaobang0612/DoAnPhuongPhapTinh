function I = tichphan_hinhthang(x, y)
% TICHPHAN_HINHTHANG Tinh tich phan xap xi bang phuong phap hinh thang tren (x, y).

x = x(:)';
y = y(:)';

if ~isnumeric(x) || ~isnumeric(y) || numel(x) ~= numel(y)
    error('Vector x và y phải là vector số có cùng độ dài.');
end
if numel(x) < 2
    error('Cần ít nhất 2 điểm dữ liệu để tính tích phân hình thang.');
end
if any(~isfinite(x)) || any(~isfinite(y))
    error('Dữ liệu x, y không được chứa giá trị NaN hoặc Inf.');
end

dx = diff(x);
if any(dx <= 0)
    error('Dữ liệu x phải tăng dần nghiêm ngặt.');
end

I = sum((y(1:end-1) + y(2:end)) .* dx / 2);
end