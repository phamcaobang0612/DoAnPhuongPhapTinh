function I = simpson38(x, y)
% SIMPSON38 Tinh tich phan xap xi bang phuong phap Simpson 3/8.

x = x(:)';
y = y(:)';

if ~isnumeric(x) || ~isnumeric(y) || numel(x) ~= numel(y)
    error('Vector x và y phải là vector số có cùng độ dài.');
end
if any(~isfinite(x)) || any(~isfinite(y))
    error('Dữ liệu x, y không được chứa giá trị NaN hoặc Inf.');
end

N = numel(x) - 1;
if N < 3 || mod(N, 3) ~= 0
    error('Phương pháp Simpson 3/8 yêu cầu số khoảng chia N phải chia hết cho 3 (N >= 3).');
end

dx = diff(x);
if any(dx <= 0)
    error('Dữ liệu x phải tăng dần nghiêm ngặt.');
end

h = dx(1);
if any(abs(dx - h) > 1e-6 * max(1, abs(h)))
    error('Phương pháp Simpson 3/8 yêu cầu các điểm x phải cách đều nhau.');
end

% Chi so MATLAB tu 1 den N+1:
% - Cac diem trong co chi so k = 3, 6, ..., N-3 (tuong ung index 4:3:N-2) nhan he so 2
% - Cac diem trong con lai nhan he so 3
mask_boi3 = false(1, N + 1);
mask_boi3(4:3:N-2) = true;

mask_conlai = true(1, N + 1);
mask_conlai([1, N + 1]) = false;
mask_conlai(mask_boi3) = false;

I = (3 * h / 8) * (y(1) + 3 * sum(y(mask_conlai)) + 2 * sum(y(mask_boi3)) + y(N + 1));
end