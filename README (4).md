# Heat Exchanger Performance Analysis Using the LMTD Method in MATLAB

**Kavya Gupta** · Chemical Engineering, IIT Patna

A steady-state MATLAB model of a **counter-flow heat exchanger**, with six parametric studies, numerical checks and an effectiveness–NTU cross-check.

![Project overview](heat-exchanger-lmtd-matlab/images/project_overview.png)

📄 **[Read the full report (PDF)](heat-exchanger-lmtd-matlab/report/Heat_Exchanger_LMTD_Report.pdf)**

## Contents

[Problem](#the-problem) · [Method](#method) · [Base case](#base-case) · [Parametric studies](#parametric-studies) · [Key findings](#key-findings) · [How to run](#how-to-run) · [Verification](#verification-and-limitations)

## The problem

Given the inlet temperatures, flow rates, U and area of an exchanger, how much heat is transferred, and at what temperatures do the two streams leave?

Both outlet temperatures are unknown, and they depend on the heat-transfer rate Q being solved for. The LMTD equation is therefore implicit in Q.

## Method

$$Q = U A \, \Delta T_{lm}, \qquad \Delta T_{lm} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1 / \Delta T_2)}$$

$$\Delta T_1 = T_{h,i} - T_{c,o}, \qquad \Delta T_2 = T_{h,o} - T_{c,i}$$

The energy balance gives the outlet temperatures in terms of Q:

$$T_{h,o} = T_{h,i} - \frac{Q}{\dot m_h C_{p,h}}, \qquad T_{c,o} = T_{c,i} + \frac{Q}{\dot m_c C_{p,c}}$$

Substituting these leaves one nonlinear equation in Q, which is solved with MATLAB's `fzero`.

**Assumptions:** steady state, no heat loss, constant Cp and U, single-phase flow, true counter-flow.

## Base case

| Inputs | | Results | |
|---|---|---|---|
| Hot inlet | 90 °C, 1.0 kg/s | Heat-transfer rate | **161.69 kW** |
| Cold inlet | 25 °C, 1.5 kg/s | Hot outlet | **51.32 °C** |
| Cp (both) | 4180 J/(kg·K) | Cold outlet | **50.79 °C** |
| U, A | 500 W/(m²·K), 10 m² | LMTD | **32.34 °C** |

## Parametric studies

One input is varied at a time, with the others at base-case values. Click a study to see its graphs.

<details>
<summary><b>Heat-transfer area</b> (2 to 30 m²): Q, hot outlet, cold outlet</summary>

| Heat-transfer rate | Hot outlet | Cold outlet |
|---|---|---|
| <img src="heat-exchanger-lmtd-matlab/figures/01_Area_vs_Heat_Rate.png" width="100%" alt="Figure 1"> | <img src="heat-exchanger-lmtd-matlab/figures/02_Area_vs_Hot_Outlet.png" width="100%" alt="Figure 2"> | <img src="heat-exchanger-lmtd-matlab/figures/03_Area_vs_Cold_Outlet.png" width="100%" alt="Figure 3"> |

</details>

<details>
<summary><b>Overall heat-transfer coefficient</b> (100 to 1000 W/(m²·K)): Q, hot outlet, cold outlet</summary>

| Heat-transfer rate | Hot outlet | Cold outlet |
|---|---|---|
| <img src="heat-exchanger-lmtd-matlab/figures/04_U_vs_Heat_Rate.png" width="100%" alt="Figure 4"> | <img src="heat-exchanger-lmtd-matlab/figures/05_U_vs_Hot_Outlet.png" width="100%" alt="Figure 5"> | <img src="heat-exchanger-lmtd-matlab/figures/06_U_vs_Cold_Outlet.png" width="100%" alt="Figure 6"> |

</details>

<details>
<summary><b>Hot-fluid mass flow rate</b> (0.5 to 2 kg/s): Q, hot outlet, cold outlet</summary>

| Heat-transfer rate | Hot outlet | Cold outlet |
|---|---|---|
| <img src="heat-exchanger-lmtd-matlab/figures/07_Hot_Flow_vs_Heat_Rate.png" width="100%" alt="Figure 7"> | <img src="heat-exchanger-lmtd-matlab/figures/08_Hot_Flow_vs_Hot_Outlet.png" width="100%" alt="Figure 8"> | <img src="heat-exchanger-lmtd-matlab/figures/09_Hot_Flow_vs_Cold_Outlet.png" width="100%" alt="Figure 9"> |

</details>

<details>
<summary><b>Cold-fluid mass flow rate</b> (0.5 to 2 kg/s): Q, hot outlet, cold outlet</summary>

| Heat-transfer rate | Hot outlet | Cold outlet |
|---|---|---|
| <img src="heat-exchanger-lmtd-matlab/figures/10_Cold_Flow_vs_Heat_Rate.png" width="100%" alt="Figure 10"> | <img src="heat-exchanger-lmtd-matlab/figures/11_Cold_Flow_vs_Hot_Outlet.png" width="100%" alt="Figure 11"> | <img src="heat-exchanger-lmtd-matlab/figures/12_Cold_Flow_vs_Cold_Outlet.png" width="100%" alt="Figure 12"> |

</details>

<details>
<summary><b>Hot inlet temperature</b> (60 to 120 °C): Q, hot outlet, cold outlet</summary>

| Heat-transfer rate | Hot outlet | Cold outlet |
|---|---|---|
| <img src="heat-exchanger-lmtd-matlab/figures/13_Hot_Inlet_Temp_vs_Heat_Rate.png" width="100%" alt="Figure 13"> | <img src="heat-exchanger-lmtd-matlab/figures/14_Hot_Inlet_Temp_vs_Hot_Outlet.png" width="100%" alt="Figure 14"> | <img src="heat-exchanger-lmtd-matlab/figures/15_Hot_Inlet_Temp_vs_Cold_Outlet.png" width="100%" alt="Figure 15"> |

</details>

<details>
<summary><b>Cold inlet temperature</b> (10 to 40 °C): Q, hot outlet, cold outlet</summary>

| Heat-transfer rate | Hot outlet | Cold outlet |
|---|---|---|
| <img src="heat-exchanger-lmtd-matlab/figures/16_Cold_Inlet_Temp_vs_Heat_Rate.png" width="100%" alt="Figure 16"> | <img src="heat-exchanger-lmtd-matlab/figures/17_Cold_Inlet_Temp_vs_Hot_Outlet.png" width="100%" alt="Figure 17"> | <img src="heat-exchanger-lmtd-matlab/figures/18_Cold_Inlet_Temp_vs_Cold_Outlet.png" width="100%" alt="Figure 18"> |

</details>

### Comparison across all six

| Change in Q | Change in outlet temperatures |
|---|---|
| <img src="heat-exchanger-lmtd-matlab/figures/19_Comparison_Heat_Rate.png" width="100%" alt="Figure 19"> | <img src="heat-exchanger-lmtd-matlab/figures/20_Comparison_Outlet_Temps.png" width="100%" alt="Figure 20"> |

## Key findings

| Finding | Why it happens |
|---|---|
| More area or a higher U gives diminishing returns | The temperature driving force shrinks as more heat is exchanged |
| Area and U have the same effect | Only the product U×A enters the model |
| Q changes linearly with either inlet temperature | Effectiveness stays constant when UA and flow rates are fixed |
| The smaller heat-capacity rate limits the duty | It sets the maximum possible heat transfer |

**Local sensitivity near the base case** (change in Q for a +1 % change in the input):

| Inlet temperature difference | Area or U | Hot flow rate | Cold flow rate |
|---|---|---|---|
| +1.00 % | +0.49 % | +0.34 % | +0.17 % |

The comparison bar chart shows end-to-end changes over ranges of different widths, so it is not a normalised ranking.

## Repository layout

```
heat-exchanger-lmtd-matlab/
src/       MATLAB scripts
figures/   20 MATLAB plots
images/    project overview
report/    full report (PDF and Word)
```

## How to run

Requires MATLAB R2019b or later. No extra toolboxes are used. Run the scripts in `heat-exchanger-lmtd-matlab/src/` in this order:

| Step | Script | What it does |
|---|---|---|
| 1 | `Heat_Exchanger_Base_Model.m` | Solves the base case |
| 2 | `Heat_Exchanger_Performance_Analysis.m` | Runs the six studies and creates the 20 figures |
| 3 | `Heat_Exchanger_Validation.m` | Checks the results. Do not clear the workspace after step 2. It closes open figures, so save them first |
| 4 | `NTU_Verification.m` | Cross-checks the base case. It clears the workspace |

## Verification and limitations

- Energy balances and the LMTD equation close to within round-off error.
- The effectiveness–NTU method reproduces the base-case Q.
- These are numerical and internal-consistency checks. **The model has not been validated against experimental data.**
- U is held constant even when flow rates change. Pressure drop, fouling and property variation are not modelled.

**Possible next steps:** calculate U from convection correlations, use temperature-dependent properties, and compare with experimental data.

## Acknowledgement

Self-directed learning project. I used ChatGPT and Claude as study and documentation aids.
