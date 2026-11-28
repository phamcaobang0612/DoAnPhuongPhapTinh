function f = chuoi2ham(s)
%CHUOI2HAM Chuyen chuoi bieu thuc theo bien x thanh function handle da vector hoa.
%   f = chuoi2ham('x^3 - x - 2')   ->  f = @(x) x.^3 - x - 2
%
%   - Tu doi ^ * / thanh .^ .* ./ de f nhan duoc ca vector.
%   - Chap nhan cac dang: 'x^2 - 2', 'f(x) = x^2 - 2', 'x^2 - 2 = 0', 'x^2 = 2'
%     (dang 'trai = phai' duoc doi thanh (trai) - (phai)).
%   - 'ln(' duoc hieu la logarit tu nhien log(.
%   - Bien duy nhat duoc dung la x. Hang so: pi, e (= exp(1)).

    if isstring(s), s = char(s); end
    if ~ischar(s) || isempty(strtrim(s))
        error('Chưa nhập hàm số.');
    end
    s = strtrim(s);

    % Bo phan "f(x) =" o dau neu co
    s = regexprep(s, '^\s*[a-zA-Z]\w*\s*\(\s*x\s*\)\s*=', '');

    % Dang "trai = phai"  ->  (trai) - (phai)
    vt = strfind(s, '=');
    if numel(vt) > 1
        error('Hàm số chỉ được có tối đa một dấu "=".');
    elseif numel(vt) == 1
        trai = strtrim(s(1:vt-1));  phai = strtrim(s(vt+1:end));
        if isempty(trai) || isempty(phai)
            error('Hàm số "%s" không hợp lệ.', s);
        end
        if strcmp(phai, '0')
            s = trai;
        else
            s = ['(' trai ') - (' phai ')'];
        end
    end

    % ln( -> log(
    s = regexprep(s, '\<ln\s*\(', 'log(');

    % Vector hoa cac phep toan
    s = regexprep(s, '\.?\^', '.^');
    s = regexprep(s, '\.?\*', '.*');
    s = regexprep(s, '\.?/',  './');

    % Kiem tra chi dung bien x (cho phep them hang so e)
    bien = symvar(s);
    bien = setdiff(bien, {'x', 'e'});
    if ~isempty(bien)
        error('Hàm số chỉ được dùng biến x. Không hiểu: %s', strjoin(bien, ', '));
    end
    if any(strcmp(symvar(s), 'e'))
        s = regexprep(s, '\<e\>', 'exp(1)');
    end

    try
        g = str2func(['@(x) ' s]);
    catch
        error('Hàm số "%s" không hợp lệ.', s);
    end

    % Thu tinh de bat loi cu phap ngay khi nhap; "+ 0.*x" de ham hang
    % (vd f(x) = 5) van tra ve vector cung kich thuoc voi x
    f = @(x) g(x) + 0.*x;
    try
        v = f([1 2]);
    catch ME
        error('Không tính được hàm số "%s": %s', s, ME.message);
    end
    if ~isnumeric(v) || numel(v) ~= 2
        error('Hàm số "%s" không hợp lệ.', s);
    end
end
