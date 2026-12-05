function NoiSuy_TinhButtonPushed(app, event)
            app.NoiSuy_GiaTriEdit.ValueDisplayFormat = '%.10g';
            try
                x = chuoi2vec(app.NoiSuy_XEdit.Value);  y = chuoi2vec(app.NoiSuy_YEdit.Value);
                if numel(x) ~= numel(y) || numel(x) < 2
                    error('x và y phải có cùng số phần tử và ít nhất 2 điểm.');
                end
                if numel(unique(x)) < numel(x), error('Các giá trị x phải khác nhau đôi một.'); end
                xq = app.NoiSuy_GiaTriEdit.Value;
                % x lon so voi do rong khoang (vd. nam): khai trien theo t = x - m
                m = 0; bien = 'x';
                if max(abs(x)) > 10*(max(x) - min(x))
                    m = mean(x); bien = sprintf('t, với t = x - %.10g', m);
                end
                switch app.NoiSuy_PhuongPhapDropDown.Value
                    case 'Newton'
                        [P, fq, D, sN] = noisuy_newton(x, y, xq);
                        c = D(1, :);
                        dd = cell(numel(c), 1);
                        for k = 1:numel(c)
                            dd{k} = sprintf('   c%d = %.8g', k-1, c(k));
                        end
                        txt = [{'Nội suy Newton - dạng Newton:'; sN; ''; 'Các sai phân chia:'}; dd; ...
                               {''; ['Dạng khai triển theo ' bien ':']; strrep(dathuc2str(noisuy_newton(x - m, y, 0)), 'x', bien(1))}];
                        tenpp = 'Newton';
                    otherwise
                        [P, fq] = noisuy_lagrange(x, y, xq);
                        txt = {['Nội suy Lagrange - dạng khai triển theo ' bien ':']; strrep(dathuc2str(noisuy_lagrange(x - m, y, 0)), 'x', bien(1))};
                        tenpp = 'Lagrange';
                end
                app.NoiSuy_DaThucTextArea.Value = txt;
                app.NoiSuy_KetQuaEdit.Value = sprintf('%.10g', fq);
                % Ve do thi
                lo = min([x xq]); hi = max([x xq]); pad = 0.05*(hi - lo);
                xs = linspace(lo - pad, hi + pad, 500);
                ax = app.NoiSuy_Axes; cla(ax);
                if strcmp(tenpp, 'Newton')
                    [~, ys] = noisuy_newton(x, y, xs);
                else
                    [~, ys] = noisuy_lagrange(x, y, xs);
                end
                plot(ax, xs, ys, 'b-', 'LineWidth', 1.5); hold(ax, 'on');
                plot(ax, x, y, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
                plot(ax, xq, fq, 'g*', 'MarkerSize', 12, 'LineWidth', 2);
                hold(ax, 'off'); grid(ax, 'on');
                legend(ax, {['Đa thức ' tenpp], 'Dữ liệu thực', 'Giá trị nội suy'}, 'Location', 'best');
                title(ax, ['Nội suy ' tenpp]);
            catch ME
                uialert(app.UIFigure, ME.message, 'Lỗi');
            end
        end