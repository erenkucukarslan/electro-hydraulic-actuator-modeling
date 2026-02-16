%% params_init.m
% Run this script to load model parameters into the MATLAB workspace
% before opening/running the Simulink / Simscape models.

clear; clc;

%% 1) Motor Driver (K_d)
K_d = 1;              % [V/V] veya kullandigin kazanc birimi

%% 2) Electrical (1/(L_a*s + R_a))
R_a = 1;              % [ohm]
L_a = 1;              % [H]

%% 3) Torque production (K_t)
K_t = 1;              % [N*m/A]

%% 4) Back-EMF constant (K_b)
K_b = 1;              % [V/(rad/s)]

%% 5) Mechanical (1/((J_m+J_d)*s + B_m))
J_m = 1;              % [kg*m^2]
J_d = 1;              % [kg*m^2]
J   = J_m + J_d;      % toplam atalet (blokta J_m + J_d yaziyordu)
B_m = 1;              % [N*m*s/rad]

%% 6) Gear radius (r)
r = 1;                % [m] veya modelde kullandigin orana gore

%% 7) Optical sensor (K_s)
K_s = 1;              % [V/(m)] veya kullandigin olceklendirme

%% 8) Hydraulic System: (A*K_x) / ( (K_p*M)s^2 + (A^2)s )
A   = 1;              % (orifis/alan parametresi - modeldeki A)
K_x = 1;              % kazanc (valf/spool -> debi vb.)
K_p = 1;              % hidrolik parametre
M   = 1;              % (modeldeki M)

%% 9) Step giris genlikleri (istersen Simulink Step bloklarinda kullan)
V_r_step = 1;         % referans step genligi
T_l_step = 1;         % load torque step genligi
