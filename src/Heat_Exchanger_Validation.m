%%
clc;
close all;

% BASE MODEL VALIDATION

% Given base model results
Thi = 90;
Tci = 25;
mh = 1;
mc = 1.5;
Cph = 4180;
Cpc = 4180;
U = 500;
A = 10;

% Results obtained from Base Model
Q = 161689.6403449;
Tho = 51.3182678601;
Tco = 50.7878214266;
LMTD = 32.3379280690;

% CHECK 1: ENERGY BALANCE

Q_hot_side = mh*Cph*(Thi-Tho);
Q_cold_side = mc*Cpc*(Tco-Tci);

energy_error = abs(Q_hot_side-Q_cold_side);

% CHECK 2: TEMPERATURE LIMITS

temperature_check = (Tci < Tho && Tho < Thi &&  Tci < Tco && Tco < Thi);

% CHECK 3: HEAT TRANSFER EQUATION

Q_calculated = U*A*LMTD;

heat_transfer_error = abs(Q-Q_calculated);

% RESULTS

fprintf('Energy Balance Error = %.2f W\n',energy_error);

fprintf('Temperature Limits Check = %d\n',temperature_check);

fprintf('Heat Transfer Equation Error = %.2f W\n',heat_transfer_error);

%errors
if energy_error <1
    fprintf('Energy Balance: PASS\n')
else
    fprintf('Energy Balance : FAIL\n')
end

if temperature_check == 1
    fprintf('Temperature Limits: PASS\n');
else
    fprintf('Temperature Limits: FAIL\n');
end

if heat_transfer_error < 1
    fprintf('Heat Transfer Equation: PASS\n');
else
    fprintf('Heat Transfer Equation: FAIL\n');
end
%%
%Effect of area validation


Q_hot_area = mh*Cph.*(Thi-Tho_values);

Q_cold_area = mc*Cpc.*(Tco_values-Tci);

energy_error_area = abs(Q_hot_area-Q_cold_area);

% Display validation results
Area_Validation = table( A_values', Q_values'/1000, energy_error_area', 'VariableNames', {'Area_m2','Heat_Transfer_kW','Energy_Error_W'});

disp(Area_Validation);

% Check maximum energy balance error
max_error_area = max(energy_error_area);

fprintf('Maximum Energy Balance Error = %.10f W\n', max_error_area);

if max_error_area < 1e-3
    fprintf('Area Study Energy Balance: PASS\n');
else
    fprintf('Area Study Energy Balance: FAIL\n');
end

%% (U) OVERALL HEAT TRANSFER COFFECIENT
Q_hot_U = mh*Cph*(Thi-Tho_h);
Q_cold_U = mc*Cpc*(Tco_h-Tci);
energy_error_U = abs(Q_hot_U - Q_cold_U);
U_validation = table(U_values',Q_h'/1000,energy_error_U','VariableNames',{'U_W_m2K','Heat_Transfer_kW','Energy_Error_W'});
disp(U_validation);
max_error_U =max(energy_error_U);
fprintf('Maximum Energy Balance Error = %.15f W\n',max_error_U);

if max_error_U < 1e-3
    fprintf('U Study Energy Balance: PASS\n');
else
    fprintf('U Study Energy Balance: FAIL\n');
end

%% Hot Mass Flow Rate Study

Q_hot_mass = mh_values*Cph.*(Thi-Tho_hot);

Q_cold_mass = mc*Cpc.*(Tco_hot-Tci);

energy_error_mass = abs(Q_hot_mass-Q_cold_mass);

Hot_Mass_Validation = table( mh_values', Q_hot'/1000, energy_error_mass','VariableNames',{'Hot_Mass_Flow_Rate','Heat_Transfer_kW','Energy_Error_W'});

disp(Hot_Mass_Validation);

max_error_mass = max(energy_error_mass);

fprintf('Maximum Energy Balance Error = %.15f W\n',max_error_mass);

if max_error_mass < 1e-3
    fprintf('Hot Mass Flow Study: PASS\n');
else
    fprintf('Hot Mass Flow Study: FAIL\n');
end

%% Cold Mass Flow Rate Study

Q_hot_coldmass = mh*Cph.*(Thi-Tho_cold);

Q_cold_coldmass = mc_values*Cpc.*(Tco_cold-Tci);

energy_error_coldmass = abs(Q_hot_coldmass-Q_cold_coldmass);

Cold_Mass_Validation = table(  mc_values',  Q_cold'/1000,  energy_error_coldmass', 'VariableNames', {'Cold_Mass_Flow_Rate','Heat_Transfer_kW','Energy_Error_W'});

disp(Cold_Mass_Validation);

max_error_coldmass = max(energy_error_coldmass);

fprintf('Maximum Energy Balance Error = %.15f W\n',max_error_coldmass);

if max_error_coldmass < 1e-3
    fprintf('Cold Mass Flow Study: PASS\n');
else
    fprintf('Cold Mass Flow Study: FAIL\n');
end

%% Hot Inlet Temperature Study

Q_hot_temp = mh*Cph.*(Thi_values-Tho_th);

Q_cold_temp = mc*Cpc.*(Tco_th-Tci);

energy_error_temp = abs(Q_hot_temp-Q_cold_temp);

Hot_Temperature_Validation = table( ...
    Thi_values', Q_th'/1000,  energy_error_temp', 'VariableNames',{'Hot_Inlet_Temperature','Heat_Transfer_kW','Energy_Error_W'});

disp(Hot_Temperature_Validation);

max_error_temp = max(energy_error_temp);

fprintf('Maximum Energy Balance Error = %.15f W\n',max_error_temp);

if max_error_temp < 1e-3
    fprintf('Hot Inlet Temperature Study: PASS\n');
else
    fprintf('Hot Inlet Temperature Study: FAIL\n');
end
%% Cold Inlet Temperature Study

Q_hot_coldtemp = mh*Cph.*(Thi-Tho_tc);

Q_cold_coldtemp = mc*Cpc.*(Tco_tc-Tci_values);

energy_error_coldtemp = abs(Q_hot_coldtemp-Q_cold_coldtemp);

Cold_Temperature_Validation = table( ...
    Tci_values',  Q_tc'/1000, energy_error_coldtemp',   'VariableNames', {'Cold_Inlet_Temperature','Heat_Transfer_kW','Energy_Error_W'});

disp(Cold_Temperature_Validation);

max_error_coldtemp = max(energy_error_coldtemp);

fprintf('Maximum Energy Balance Error = %.15f W\n',max_error_coldtemp);

if max_error_coldtemp < 1e-3
    fprintf('Cold Inlet Temperature Study: PASS\n');
else
    fprintf('Cold Inlet Temperature Study: FAIL\n');
end

%% Complete LMTD Validation for All Studies

% Area Study
[Error_A, Check_A] = validate_LMTD(Q_values, A_values, 500, ...
    Thi, Tci, Tho_values, Tco_values);

% Overall Heat Transfer Coefficient Study
[Error_U, Check_U] = validate_LMTD(Q_h, 10, U_values, ...
    Thi, Tci, Tho_h, Tco_h);

% Hot Mass Flow Rate Study
[Error_Hot, Check_Hot] = validate_LMTD(Q_hot, 10, 500, ...
    Thi, Tci, Tho_hot, Tco_hot);

% Cold Mass Flow Rate Study
[Error_Cold, Check_Cold] = validate_LMTD(Q_cold, 10, 500, ...
    Thi, Tci, Tho_cold, Tco_cold);

% Hot Inlet Temperature Study
[Error_Thi, Check_Thi] = validate_LMTD(Q_th, 10, 500, ...
    Thi_values, Tci, Tho_th, Tco_th);

% Cold Inlet Temperature Study
[Error_Tci, Check_Tci] = validate_LMTD(Q_tc, 10, 500, ...
    Thi, Tci_values, Tho_tc, Tco_tc);

% Display Results
Study = ["Area"; "Overall Heat Transfer Coefficient"; ...
    "Hot Mass Flow Rate"; "Cold Mass Flow Rate"; ...
    "Hot Inlet Temperature"; "Cold Inlet Temperature"];

Max_Error_W = [Error_A; Error_U; Error_Hot; ...
    Error_Cold; Error_Thi; Error_Tci];

Valid_Temperatures = [Check_A; Check_U; Check_Hot; ...
    Check_Cold; Check_Thi; Check_Tci];

LMTD_Validation = table(Study, Max_Error_W, Valid_Temperatures);

disp('Complete LMTD Validation Results');
disp(LMTD_Validation);

if all(Max_Error_W < 1e-3) && all(Valid_Temperatures)
    disp('Complete LMTD Validation: PASS');
else
    disp('Complete LMTD Validation: CHECK REQUIRED');
end


%% Local Function

function [MaxError, Valid] = validate_LMTD(Q, A, U, Thi, Tci, Tho, Tco)

Q = Q(:);
n = length(Q);

A = A(:) + zeros(n,1);
U = U(:) + zeros(n,1);
Thi = Thi(:) + zeros(n,1);
Tci = Tci(:) + zeros(n,1);
Tho = Tho(:) + zeros(n,1);
Tco = Tco(:) + zeros(n,1);

DT1 = Thi - Tco;
DT2 = Tho - Tci;

Valid = all(DT1 > 0 & DT2 > 0);

if ~Valid
    MaxError = Inf;
    return;
end

LMTD = zeros(n,1);

EqualDT = abs(DT1 - DT2) < 1e-10;

LMTD(EqualDT) = ...
    (DT1(EqualDT) + DT2(EqualDT))/2;

LMTD(~EqualDT) = ...
    (DT1(~EqualDT) - DT2(~EqualDT)) ./ ...
    log(DT1(~EqualDT)./DT2(~EqualDT));

Q_calculated = U .* A .* LMTD;

MaxError = max(abs(Q - Q_calculated));

end



