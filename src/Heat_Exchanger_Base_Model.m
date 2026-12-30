clc;
clear;
close all;
Thi = 90;
Tci = 25;
mh = 1;
mc = 1.5;
Cph = 4180;
Cpc = 4180;
U = 500;
A = 10;

% Heat capacity rates and maximum heat transfer
Ch = mh*Cph;
Cc = mc*Cpc;
Qmax = min(Ch, Cc)*(Thi-Tci);

% Solve the LMTD equation for Q
residual = @(Q) Q - U*A*lmtd_safe(Thi-Tci-Q/Cc, Thi-Tci-Q/Ch);
Q = fzero(residual, [0, Qmax*(1-1e-8)]);

% Outlet temperatures and LMTD
Tho = Thi - Q/Ch;
Tco = Tci + Q/Cc;
DT1 = Thi - Tco;
DT2 = Tho - Tci;
LMTD = lmtd_safe(DT1, DT2);

fprintf('Heat Transfer Rate = %.10f kW\n', Q/1000);
fprintf('Hot outlet temperature = %.10f °C\n', Tho);
fprintf('Cold outlet temperature = %.10f °C\n', Tco);
fprintf('LMTD = %.10f °C\n', LMTD);

% Local function (keep at the end of the file)
function L = lmtd_safe(DT1, DT2)
if DT1 <= 0 || DT2 <= 0
    error('Temperature differences must be positive.');
end
if abs(DT1-DT2) < 1e-10
    L = (DT1+DT2)/2;
else
    L = (DT1-DT2)/log(DT1/DT2);
end
end
