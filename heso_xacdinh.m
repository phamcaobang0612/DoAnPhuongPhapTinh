function R2 = heso_xacdinh(y, yhat)
%HESO_XACDINH He so xac dinh R^2 giua du lieu thuc y va gia tri hoi quy yhat.
%   R2 = heso_xacdinh(y, yhat)
%
%   St = sum((y - mean(y)).^2)   : tong binh phuong do lech so voi trung binh
%   Sr = sum((y - yhat).^2)      : tong binh phuong sai so cua mo hinh
%   R2 = (St - Sr) / St = 1 - Sr/St
%   R2 cang gan 1 thi mo hinh cang khop du lieu.

    y = y(:)';  yhat = yhat(:)';
    if numel(y) ~= numel(yhat)
        error('y và yhat phải có cùng số phần tử.');
    end
    if any(~isfinite(yhat))
        error('Giá trị hồi quy yhat không xác định (NaN hoặc Inf).');
    end

    St = sum((y - mean(y)).^2);
    Sr = sum((y - yhat).^2);
    if St == 0
        if Sr <= eps * max(1, sum(y.^2))
            R2 = 1;
        else
            R2 = 0;
        end
    else
        R2 = 1 - Sr / St;
    end
end
