% Estímulos de entrada para la simulación del modulador de torque equivalente.
clear; clc; close all;

%% Perfiles de torque (tiempos duplicados para dibujar los saltos)
% Ambas señales son nulas de 2 a 3 s.
t = [0.0, 0.1, 0.1, 0.3, 0.3, 0.5, 0.5, 0.7, 0.7, 0.9, 0.9, 1.1, ...
     1.1, 1.3, 1.3, 1.5, 1.5, 1.7, 1.7, 1.9, 1.9, 2.0, 3.0];

Tm = (45/120)*[0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, ...
               -1, -1, -1, -1, -1, -1, 0, 0, 0, 0, 0];
T_l = 6.28*[0, 0, 0, 0, 1, 1, -1, -1, -1, -1, 0, 0, ...
            0, 0, 1, 1, -1, -1, 0, 0, 0, 0, 0];

%% Consignas de entrada
fig = figure('Name', 'Estímulos de Entrada para Simulación Modulador Torque Equiv.', ...
    'NumberTitle', 'off', 'Color', 'w', 'Position', [100 100 1185 605]);

ax_motor = subplot(2, 1, 1, 'Parent', fig);
plot(ax_motor, t, Tm, 'r-o', 'LineWidth', 2.5, 'MarkerFaceColor', 'r', 'MarkerSize', 4);
ylabel(ax_motor, 'T_{m}^{*} [Nm]', 'FontSize', 11, 'FontWeight', 'bold');
title(ax_motor, 'Consignas de Entrada del Ensayo Dinámico', 'FontSize', 13, 'FontWeight', 'bold');
ylim(ax_motor, [-0.5, 0.5]);
yticks(ax_motor, -0.5:0.1:0.5);
grid(ax_motor, 'on');

ax_carga = subplot(2, 1, 2, 'Parent', fig);
plot(ax_carga, t, T_l, 'b-o', 'LineWidth', 2.5, 'MarkerFaceColor', 'b', 'MarkerSize', 4);
ylabel(ax_carga, 'T_{load} [Nm]', 'FontSize', 11, 'FontWeight', 'bold');
xlabel(ax_carga, 'Tiempo (s)', 'FontSize', 11, 'FontWeight', 'bold');
ylim(ax_carga, [-8, 8]);
yticks(ax_carga, -8:2:8);
grid(ax_carga, 'on');

set([ax_motor ax_carga], 'XLim', [t(1), t(end)], 'XTick', 0:0.2:t(end), ...
    'FontSize', 10, 'GridLineStyle', ':');

% Guías comunes en los instantes de cambio de alguna de las dos señales.
t_cambios = t([diff(t) == 0, false]);
xline(ax_motor, t_cambios, '--', 'Color', [0.5 0.5 0.5 0.5], 'LineWidth', 1);
xline(ax_carga, t_cambios, '--', 'Color', [0.5 0.5 0.5 0.5], 'LineWidth', 1);

sgtitle(fig, 'Entradas del Sistema: Consigna de Torque Motor y Torque de Carga', ...
    'FontSize', 14, 'FontWeight', 'bold');
