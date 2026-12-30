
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

Ch = mh*Cph;
Cc = mc*Cpc;

Cmin = min(Ch,Cc);
Cmax = max(Ch,Cc);

Cr = Cmin/Cmax;

%% LMTD Method

Qmax = Cmin*(Thi-Tci);

residual = @(Q) U*A*lmtd_value( ...
    Thi-Q/Ch, Tci+Q/Cc, Thi, Tci) - Q;

Q_LMTD = fzero(residual,[1e-6,Qmax*(1-1e-8)]);

%% NTU Effectiveness Method

NTU = U*A/Cmin;

% Counter-current heat exchanger effectiveness

if abs(Cr-1) < 1e-10
    effectiveness = NTU/(1+NTU);
else
    effectiveness = (1-exp(-NTU*(1-Cr))) / ...
        (1-Cr*exp(-NTU*(1-Cr)));
end

Q_NTU = effectiveness*Qmax;

Percentage_Error = abs(Q_LMTD-Q_NTU)/Q_LMTD*100;

fprintf('\nNTU Verification\n');

fprintf('LMTD Heat Transfer Rate = %.6f kW\n',Q_LMTD/1000);

fprintf('NTU Heat Transfer Rate = %.6f kW\n',Q_NTU/1000);

fprintf('Percentage Error = %.9f %%\n',Percentage_Error);

if Percentage_Error < 0.01
    fprintf('NTU Verification Status: PASS\n');
else
    fprintf('NTU Verification Status: FAIL\n');
end

%% Local Function

function LMTD = lmtd_value(Tho,Tco,Thi,Tci)

DT1 = Thi-Tco;
DT2 = Tho-Tci;

if DT1 <= 0 || DT2 <= 0
    LMTD = NaN;
elseif abs(DT1-DT2) < 1e-10
    LMTD = (DT1+DT2)/2;
else
    LMTD = (DT1-DT2)/log(DT1/DT2);
end

end
