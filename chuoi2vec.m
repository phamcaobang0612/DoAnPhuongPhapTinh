function v = chuoi2vec(s)
%CHUOI2VEC Chuyen chuoi cac so thanh vector hang.
%   chuoi2vec('1 2 3')      -> [1 2 3]
%   chuoi2vec('1, 2, 3')    -> [1 2 3]
%   chuoi2vec('[1; 2; 3]')  -> [1 2 3]
%   chuoi2vec('1e-3 -2.5')  -> [0.001 -2.5]
%   Neu dau vao da la so thi tra ve dang vector hang.

    if isnumeric(s)
        v = double(s(:)');
        return;
    end
    if isstring(s), s = char(s); end
    if ~ischar(s)
        error('Dữ liệu nhập phải là chuỗi các số.');
    end

    t = regexprep(s, '[\[\],;]', ' ');
    phan = strsplit(strtrim(t));
    if isempty(phan) || (numel(phan) == 1 && isempty(phan{1}))
        error('Chưa nhập dữ liệu.');
    end

    v = str2double(phan);
    loi = isnan(v) & ~strcmpi(phan, 'nan');
    if any(loi)
        error('Dữ liệu không hợp lệ: "%s". Các số cách nhau bằng dấu cách hoặc dấu phẩy.', phan{find(loi, 1)});
    end
    if any(~isfinite(v))
        error('Dữ liệu không được chứa NaN hoặc Inf.');
    end
end
