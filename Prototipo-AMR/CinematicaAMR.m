clc;
clear;
close all;

%% PARAMETROS DEL ROBOT
r = 0.075;       % Radio de rueda (m)
L = 0.590;        % Distancia entre ruedas motrices (m)
elevacion = 0.10; % Elevacion max (m)

% Condiciones iniciales
x = 0;
y = 0;
theta = 0;
z = 0;

%% SIMULACION
dt = 0.01;
t = 0:dt:20;
N = length(t);

% Vectores de almacenamiento
X = zeros(1,N);
Y = zeros(1,N);
THETA = zeros(1,N);
Z = zeros(1,N);

WR = zeros(1,N);
WL = zeros(1,N);

%% 3. SIMULACION CINEMATICA
for k = 1:N

    % Velocidades deseadas
    if t(k) < 5
        v = 0.20;
        omega = 0;

    elseif t(k) < 10
        v = 0.20;
        omega = 0.25;

    elseif t(k) < 15
        v = 0.20;
        omega = -0.25;

    else
        v = 0;
        omega = 0;
    end

    % CINEMATICA INVERSA
    WR(k) = (v + (L/2)*omega)/r;
    WL(k) = (v - (L/2)*omega)/r;

    % CINEMATICA DIRECTA
    velocidad = (r/2)*(WR(k)+WL(k));
    velocidadAngular = (r/L)*(WR(k)-WL(k));

    % Actualizacion de posicion
    x = x + velocidad*cos(theta)*dt;
    y = y + velocidad*sin(theta)*dt;
    theta = theta + velocidadAngular*dt;

    % Sistema de elevacion
    if t(k) >= 15
        z = elevacion;
    end

    % Guardar resultados
    X(k) = x;
    Y(k) = y;
    THETA(k) = theta;
    Z(k) = z;

end

%% GRAFICA DE TRAYECTORIA
figure;
plot(X,Y,'LineWidth',2);
grid on;
axis equal;
xlabel('Posicion X (m)');
ylabel('Posicion Y (m)');
title('Trayectoria del AMR MOSA');

%% GRAFICA DE ORIENTACION
figure;
plot(t,THETA,'LineWidth',2);
grid on;
xlabel('Tiempo (s)');
ylabel('Orientacion (rad)');
title('Orientacion angular del AMR');

%% VELOCIDAD DE RUEDAS
figure;
plot(t,WR,'LineWidth',2);
hold on;
plot(t,WL,'LineWidth',2);
grid on;
xlabel('Tiempo (s)');
ylabel('Velocidad angular (rad/s)');
legend('Rueda derecha','Rueda izquierda');
title('Velocidad angular de las ruedas');

%% ELEVACION DE PLATAFORMA
figure;
plot(t,Z*1000,'LineWidth',2);
grid on;
xlabel('Tiempo (s)');
ylabel('Altura (mm)');
title('Elevacion de la plataforma');

%% RESULTADOS
fprintf('GDL de desplazamiento: 2 actuados\n');
fprintf('GDL de elevacion: 1 actuado\n');
fprintf('Total: 3 GDL actuados\n');
fprintf('Elevacion maxima: %.0f mm\n',elevacion*1000);
fprintf('Radio de rueda: %.4f m\n',r);
fprintf('Distancia entre ruedas: %.3f m\n',L);
