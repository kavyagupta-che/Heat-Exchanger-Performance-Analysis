%% 

clc;




clear;
close all;

% Parameters used theorotical values
Thi = 90;
Tci = 25;

mh = 1;
mc = 1.5;

Cph = 4180;
Cpc = 4180;

U = 500;

% HEAT capacity
Ch = mh * Cph;
Cc = mc * Cpc;

Cmin = min(Ch, Cc);

% Max transfer of heat
Qmax = Cmin * (Thi - Tci);
%% 


% Different areas
A_values = linspace(2, 30, 10);

Q_values = zeros(size(A_values));
Tho_values = zeros(size(A_values));
Tco_values = zeros(size(A_values));
%loop for areas
for i = 1:length(A_values)

    A = A_values(i);

    residual = @(Q) Q - U*A * ...
        ((Thi - (Tci + Q/Cc)) - ((Thi - Q/Ch) - Tci)) / ...
        log((Thi - (Tci + Q/Cc)) / ((Thi - Q/Ch) - Tci));

    Q = fzero(residual, [1e-6, Qmax*(1-1e-8)]);

    Tho = Thi - Q/Ch;
    Tco = Tci + Q/Cc;

    Q_values(i) = Q;
    Tho_values(i) = Tho;
    Tco_values(i) = Tco;

end

% Results
Results = table(A_values', Q_values'/1000, Tho_values', Tco_values','VariableNames', {'Area_m2', 'HeatTransfer_kW', 'HotOutlet_C', 'ColdOutlet_C'});

disp(Results);
figure;
 plot(A_values,Q_values/1000, '-o' ,'LineWidth',2);
 xlabel('Heat Transfer Area (m^2)');
 ylabel('Heat Transfer Rate (kW)');

 title('Effect of Heat Transfer Area on Heat Transfer Rate');

 grid on;
 % Graph 2: A vs hot outlet temperature

 figure;

 plot(A_values, Tho_values, '-o', 'LineWidth', 2);

 xlabel('Heat Transfer Area (m^2)');
 ylabel('Hot Outlet Temperature (^oC)');

 title('Effect of Heat Transfer Area on Hot Outlet Temperature');

 grid on;
 % Graph 3: Area vs cold outlet temperature

 figure;

 plot(A_values, Tco_values, '-o', 'LineWidth', 2);

 xlabel('Heat Transfer Area (m^2)');
 ylabel('Cold Outlet Temperature (^oC)');

 title('Effect of Heat Transfer Area on Cold Outlet Temperature');

 grid on;
 %% 

 
 % Effect of U on heat transfer rate 
 U_values = linspace(100,1000,10);
 Q_h= zeros(size(U_values));
 Tho_h= zeros(size(U_values));
 Tco_h= zeros(size(U_values));
 A=10;

 for i =1:length(U_values)
U = U_values(i);
residual = @(Q) Q-U*A*((Thi - (Tci + Q/Cc)) - ((Thi - Q/Ch) - Tci)) / log((Thi - (Tci + Q/Cc)) / ((Thi - Q/Ch) - Tci));
Q = fzero(residual,[ 10^-6,Qmax*(1- 10^-8)]);
Tho= Thi - Q/Ch;
Tco = Tci + Q/Cc;
Q_h(i) = Q;
Tho_h(i) = Tho;
Tco_h(i) = Tco;
 end
 % heat tranfer rate vs U

 figure;
 plot(U_values,Q_h/1000,'o-','LineWidth',2);
 xlabel('Overall Heat Transfer Coefficient (W/m^2 K)');
 ylabel('Heat Transfer Rate (kW)');
 title('Effect of U on Heat Transfer Rate');
 grid on;

 % GRAPH 2: H outlet tem vs U

 figure;
 plot(U_values,Tho_h,'s-','LineWidth',2);
 xlabel('Overall Heat Transfer Coefficient (W/m^2 K)');
 ylabel('Hot Outlet Temperature (^oC)');
 title('Effect of U on Hot Outlet Temperature');
 grid on;

 % GRAPH 3: C outlet tem vs U

 figure;
 plot(U_values,Tco_h,'d-','LineWidth',2);
 xlabel('Overall Heat Transfer Coefficient (W/m^2 K)');
 ylabel('Cold Outlet Temperature (^oC)');
 title('Effect of U on Cold Outlet Temperature');
 grid on;
  
 %% PHASE 4 - EFFECT OF MASS FLOW RATES
%hot
A = 10;
U = 500;
mh_values = linspace(0.5,2,10);
mc = 1.5;

Cc = mc*Cpc;

Q_hot = zeros(size(mh_values));
Tho_hot = zeros(size(mh_values));
Tco_hot = zeros(size(mh_values));

for i = 1:length(mh_values)

    mh_current = mh_values(i);

    Ch_current = mh_current*Cph;

    Cmin_current = min(Ch_current,Cc);

    Qmax_current = Cmin_current*(Thi-Tci);

    
    residual = @(Q) Q-U*A*lmtd_safe( ...
        Thi-Tci-Q/Cc, ...
        Thi-Tci-Q/Ch_current);

    % Calculate heat transfer rate
    Q = fzero(residual,[0,Qmax_current*(1-1e-8)]);

    % Outlet temperatures
    Tho = Thi-Q/Ch_current;
    Tco = Tci+Q/Cc;

    % Store results
    Q_hot(i) = Q;
    Tho_hot(i) = Tho;
    Tco_hot(i) = Tco;

end

% Display results
Results_hot_flow = table(mh_values',Q_hot'/1000,...
    Tho_hot',Tco_hot',...
    'VariableNames',{'Hot_Mass_Flow_Rate','Heat_Transfer_kW',...
    'Hot_Outlet_C','Cold_Outlet_C'});

disp(Results_hot_flow);

% Graph 1
figure;
plot(mh_values,Q_hot/1000,'-o','LineWidth',2);
xlabel('Hot Mass Flow Rate (kg/s)');
ylabel('Heat Transfer Rate (kW)');
title('Effect of Hot Mass Flow Rate on Heat Transfer Rate');
grid on;

% Graph 2
figure;
plot(mh_values,Tho_hot,'-s','LineWidth',2);
xlabel('Hot Mass Flow Rate (kg/s)');
ylabel('Hot Outlet Temperature (^oC)');
title('Effect of Hot Mass Flow Rate on Hot Outlet Temperature');
grid on;

% Graph 3
figure;
plot(mh_values,Tco_hot,'-^','LineWidth',2);
xlabel('Hot Mass Flow Rate (kg/s)');
ylabel('Cold Outlet Temperature (^oC)');
title('Effect of Hot Mass Flow Rate on Cold Outlet Temperature');
grid on;


%% STUDY B: EFFECT OF COLD MASS FLOW RATE

% Reset hot side parameters
mh = 1;
Ch = mh*Cph;

mc_values = linspace(0.5,2,10);

Q_cold = zeros(size(mc_values));
Tho_cold = zeros(size(mc_values));
Tco_cold = zeros(size(mc_values));

for i = 1:length(mc_values)

    mc_current = mc_values(i);

    Cc_current = mc_current*Cpc;

    Cmin_current = min(Ch,Cc_current);

    Qmax_current = Cmin_current*(Thi-Tci);

    % LMTD residual equation
    residual = @(Q) Q-U*A*lmtd_safe( ...
        Thi-Tci-Q/Cc_current, ...
        Thi-Tci-Q/Ch);

    % Calculate heat transfer rate
    Q = fzero(residual,[0,Qmax_current*(1-1e-8)]);

    % Outlet temperatures
    Tho = Thi-Q/Ch;
    Tco = Tci+Q/Cc_current;

    % Store results
    Q_cold(i) = Q;
    Tho_cold(i) = Tho;
    Tco_cold(i) = Tco;

end

% Display results
Results_cold_flow = table(mc_values',Q_cold'/1000,...
    Tho_cold',Tco_cold',...
    'VariableNames',{'Cold_Mass_Flow_Rate','Heat_Transfer_kW',...
    'Hot_Outlet_C','Cold_Outlet_C'});

disp(Results_cold_flow);

% Graph 1
figure;
plot(mc_values,Q_cold/1000,'-o','LineWidth',2);
xlabel('Cold Mass Flow Rate (kg/s)');
ylabel('Heat Transfer Rate (kW)');
title('Effect of Cold Mass Flow Rate on Heat Transfer Rate');
grid on;

% Graph 2
figure;
plot(mc_values,Tho_cold,'-s','LineWidth',2);
xlabel('Cold Mass Flow Rate (kg/s)');
ylabel('Hot Outlet Temperature (^oC)');
title('Effect of Cold Mass Flow Rate on Hot Outlet Temperature');
grid on;

% Graph 3
figure;
plot(mc_values,Tco_cold,'-^','LineWidth',2);
xlabel('Cold Mass Flow Rate (kg/s)');
ylabel('Cold Outlet Temperature (^oC)');
title('Effect of Cold Mass Flow Rate on Cold Outlet Temperature');
grid on;
%% INLET TEMPERATURE ANALYSIS

%  EFFECT OF HOT INLET TEMPERATURE

Thi_values = linspace(60,120,10);

Tci = 25;

% Original parameters
mh = 1;
mc = 1.5;

Cph = 4180;
Cpc = 4180;

Ch = mh*Cph;
Cc = mc*Cpc;

Cmin = min(Ch,Cc);

U = 500;
A = 10;

% Preallocate arrays
Q_th = zeros(size(Thi_values));
Tho_th = zeros(size(Thi_values));
Tco_th = zeros(size(Thi_values));

% Loop for hot inlet temperature

for i = 1:length(Thi_values)

    Thi_current = Thi_values(i);

    Qmax = Cmin*(Thi_current-Tci);

    residual = @(Q) Q-U*A*((Thi_current-(Tci+Q/Cc))-((Thi_current-Q/Ch)-Tci))/log((Thi_current-(Tci+Q/Cc))/((Thi_current-Q/Ch)-Tci));

    Q = fzero(residual,[1e-6,Qmax*0.99]);

    Tho = Thi_current-Q/Ch;

    Tco = Tci+Q/Cc;

    Q_th(i) = Q;
    Tho_th(i) = Tho;
    Tco_th(i) = Tco;

end

% Display results

Results_hot = table(Thi_values',Q_th'/1000, Tho_th',Tco_th', 'VariableNames', {'Hot_Inlet_C','Heat_Transfer_kW', 'Hot_Outlet_C','Cold_Outlet_C'});

disp(Results_hot);

% GRAPH 1: Heat Transfer Rate

figure;

plot(Thi_values,Q_th/1000,'-o','LineWidth',2);

xlabel('Hot Inlet Temperature (^oC)');
ylabel('Heat Transfer Rate (kW)');

title('Effect of Hot Inlet Temperature on Heat Transfer Rate');

grid on;

% GRAPH 2: Hot Outlet Temperature

figure;

plot(Thi_values,Tho_th,'-s','LineWidth',2);

xlabel('Hot Inlet Temperature (^oC)');
ylabel('Hot Outlet Temperature (^oC)');

title('Effect of Hot Inlet Temperature on Hot Outlet Temperature');

grid on;

% GRAPH 3: Cold Outlet Temperature

figure;

plot(Thi_values,Tco_th,'-^','LineWidth',2);

xlabel('Hot Inlet Temperature (^oC)');
ylabel('Cold Outlet Temperature (^oC)');

title('Effect of Hot Inlet Temperature on Cold Outlet Temperature');

grid on;
%% 
%% STUDY B: EFFECT OF COLD INLET TEMPERATURE

clc;

% Fixed operating parameters
Thi = 90;

mh = 1;
mc = 1.5;

Cph = 4180;
Cpc = 4180;

Ch = mh*Cph;
Cc = mc*Cpc;

Cmin = min(Ch,Cc);

U = 500;
A = 10;

% Vary cold inlet temperature
Tci_values = linspace(10,40,10);

% Preallocate arrays
Q_tc = zeros(size(Tci_values));
Tho_tc = zeros(size(Tci_values));
Tco_tc = zeros(size(Tci_values));

% Loop for cold inlet temperature
for i = 1:length(Tci_values)

    Tci_current = Tci_values(i);

    Qmax = Cmin*(Thi-Tci_current);

    % Terminal temperature differences
    DT1 = @(Q) Thi-Tci_current-Q/Cc;
    DT2 = @(Q) Thi-Tci_current-Q/Ch;

    % LMTD equation
    residual = @(Q) Q-U*A* ...
        (DT1(Q)-DT2(Q))/log(DT1(Q)/DT2(Q));

    % Solve for heat transfer rate
    Q = fzero(residual,[1e-6,Qmax*0.99]);

    % Calculate outlet temperatures
    Tho = Thi-Q/Ch;
    Tco = Tci_current+Q/Cc;

    % Store results
    Q_tc(i) = Q;
    Tho_tc(i) = Tho;
    Tco_tc(i) = Tco;

end

% Display results

Results_cold = table(Tci_values',Q_tc'/1000,Tho_tc',Tco_tc','VariableNames',{'Cold_Inlet_C','Heat_Transfer_kW','Hot_Outlet_C','Cold_Outlet_C'});

disp(Results_cold);

% GRAPH 1: Heat Transfer Rate

figure;

plot(Tci_values,Q_tc/1000,'-o','LineWidth',2);

xlabel('Cold Inlet Temperature (^oC)');
ylabel('Heat Transfer Rate (kW)');

title('Effect of Cold Inlet Temperature on Heat Transfer Rate');

grid on;

% GRAPH 2: Hot Outlet Temperature

figure;

plot(Tci_values,Tho_tc,'-s','LineWidth',2);

xlabel('Cold Inlet Temperature (^oC)');
ylabel('Hot Outlet Temperature (^oC)');

title('Effect of Cold Inlet Temperature on Hot Outlet Temperature');

grid on;

% GRAPH 3: Cold Outlet Temperature

figure;

plot(Tci_values,Tco_tc,'-^','LineWidth',2);

xlabel('Cold Inlet Temperature (^oC)');
ylabel('Cold Outlet Temperature (^oC)');

title('Effect of Cold Inlet Temperature on Cold Outlet Temperature');

grid on;

%% 
% Comparative Analysis
%Percentage changes of each variables
%HEAT TRANSFER RATE
Q_change = [ (Q_values(end)- Q_values(1))/Q_values(1)*100;
    (Q_h(end) -Q_h(1))/Q_h(1)*100;
    (Q_hot(end)-Q_hot(1))/Q_hot(1)*100;
    (Q_cold(end)-Q_cold(1))/Q_cold(1)*100;
    (Q_th(end)-Q_th(1))/Q_th(1)*100;
    (Q_tc(end)-Q_tc(1))/Q_tc(1)*100
    ];
    % hot outlet temperature
    Tho_change = [
        Tho_values(end)-Tho_values(1);
        Tho_h(end)-Tho_h(1);
        Tho_hot(end)-Tho_hot(1);
        Tho_cold(end)-Tho_cold(1);
        Tho_th(end)-Tho_th(1);
        Tho_tc(end)-Tho_tc(1)
        ];

    % cold outlet temperature
    Tco_change = [
        Tco_values(end)-Tco_values(1);
        Tco_h(end)-Tco_h(1);
        Tco_hot(end)-Tco_hot(1);
        Tco_cold(end)-Tco_cold(1);
        Tco_th(end)-Tco_th(1);
        Tco_tc(end)-Tco_tc(1)
        ];

    % Create comparative table
    Study = [
        "Heat Transfer Area";
        "Overall Heat Transfer Coefficient";
        "Hot Mass Flow Rate";
        "Cold Mass Flow Rate";
        "Hot Inlet Temperature";
        "Cold Inlet Temperature"
        ];
    Comparative_Results = table(Study,Q_change,Tho_change,Tco_change,'VariableNames',{'Parameter','Q_Change percent','hot outlet change' ,'cold outlet change'});
    disp(Comparative_Results);
    figure ;
    bar(Q_change);
    xticks(1:6);
    xticklabels(Study);
    ylabel('Change in Heat Transfer Rate (%)');
    title('Comparison of Parameter Effects on Heat Transfer Rate');
    grid on;
    % Compare outlet-temperature changes across all studies
    figure;
    bar([Tho_change, Tco_change]);
    xticks(1:6);
    xticklabels(Study);% we can use num1(study) also
    xtickangle(45);
    ylabel('Temperature Change (^oC)');
    legend('Hot Outlet','Cold Outlet','Location','best');
    title('Comparison of Parameter Effects on Outlet Temperatures');
    grid on;

   %% THE local function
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
    

%%
%% PHASE 7 - ENGINEERING CONCLUSIONS

% 1. Increasing heat transfer area increases heat transfer rate.
% 2. Increasing overall heat transfer coefficient improves heat transfer.
% 3. Hot mass flow rate affects heat transfer and outlet temperatures.
% 4. Cold mass flow rate affects heat transfer and outlet temperatures.
% 5. Increasing hot inlet temperature increases heat transfer rate.
% 6. Increasing cold inlet temperature decreases heat transfer rate.
%
% Overall Conclusion:
% Heat exchanger performance depends on design parameters
% and operating conditions. Proper selection of these
% parameters helps improve heat transfer performance.
