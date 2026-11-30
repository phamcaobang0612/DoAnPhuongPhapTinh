function s = dathuc2str(P)
%DATHUC2STR Vector he so da thuc -> chuoi de doc, vi du '2x^2 - 3x + 1'.
%   P: he so bac cao -> thap.
if ~isnumeric(P) || isempty(P)
    error('Hệ số đa thức phải là vector số.');
end
P = P(:).';
P(abs(P) < 1e-10 * max(1, max(abs(P)))) = 0;   % bo sai so lam tron
n = numel(P);
s = '';
for k = 1:n
    c = P(k); p = n - k;
    if c == 0, continue; end
    a = abs(c);
    if p == 0 || abs(a - 1) > 1e-12
        cs = sprintf('%.4g', a);
    else
        cs = '';
    end
    if p == 0
        term = cs;
    elseif p == 1
        term = [cs, 'x'];
    else
        term = [cs, 'x^', num2str(p)];
    end
    if isempty(s)
        if c < 0, s = ['-', term]; else, s = term; end
    else
        if c < 0, s = [s, ' - ', term]; else, s = [s, ' + ', term]; end %#ok<AGROW>
    end
end
if isempty(s), s = '0'; end
end

%[appendix]{"version":"1.0"}
%---
