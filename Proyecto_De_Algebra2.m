clc;
clear;

disp('ANALISIS DE CIRCUITOS EN CA - METODO DE MALLAS');


% -----Entrada de datos-----

R1 = input('R1 (Ohm): '); %Resistencia 1
R2 = input('R2 (Ohm): '); %Resistencia 2
R3 = input('R3 (Ohm): '); %Resistencia 3

L1 = input('L1 (H, 0 si no hay): '); %Inductancia 1
L2 = input('L2 (H, 0 si no hay): '); %Inductancia 2

C1 = input('C1 (F, 0 si no hay): '); %Condensador 1
C2 = input('C2 (F, 0 si no hay): '); %Condensador 2

V1 = input('V1 RMS (V): '); %Voltaje 1
V2 = input('V2 RMS (V): '); %Voltaje 2

f  = input('Frecuencia (Hz): ');

w = 2*pi*f;


% -----Resistencia-----

%Inicializacion de impadencia con valores de resistencia pura
Z1 = R1;
Z2 = R2;
Z3 = R3;

%Si L1 tiene valor, añadir la reactancia inductiva a Z1 (ZL = jwL)
if L1 > 0, Z1 = Z1 + 1j*w*L1; end

%Si C1 tiene valor, añadir la reactancia inductiva a Z1 (ZC = 1/(jwC))
if C1 > 0, Z1 = Z1 + 1/(1j*w*C1); end

%Si L2 tiene valor, añadir la reactancia inductiva a Z2
if L2 > 0, Z2 = Z2 + 1j*w*L2; end

%Si C2 tiene valor, a{adir la reactancia capacitiva a Z2
if C2 > 0, Z2 = Z2 + 1/(1j*w*C2); end

% -----Matriz del sistema-----

%Definimos la matriz del sistema 2x2
Z = [ Z1 + Z3,   -Z3;-Z3,Z2 + Z3 ];

%Contiene las fuentes de voltaje V1 Y V2 presente en cada malla 
V = [V1; V2];


% Solucion

%Resuelve el sistema Z*I = V y la diagonal invertida "\" sirve para
%realizar una solucion de la matriz eficiente
I = Z \ V;


% -----RESULTADOS-----

disp('--- CORRIENTES ---');

%Imprime I1 en formato polar, convierte de radianes a grado
fprintf('I1 = %.3f ∠ %.2f° A\n', abs(I(1)), angle(I(1))*180/pi);

%Imprime I2 en formato polar, convierte de radianes a grado
fprintf('I2 = %.3f ∠ %.2f° A\n', abs(I(2)), angle(I(2))*180/pi);

% -----DIAGRAMA FASORIAL-----

%Abre la nueva ventana de la figura
figure;

%Dibuja la corriente I1 como un vector desde el origen (0,0) en color rojo
quiver(0,0,real(I(1)),imag(I(1)),0,'r','LineWidth',2);

%Mantiene el grafico actual activo para superponer el siguiente vector
hold on;

%Dibuja la corriente I2 como un vector  en color azul sobre el mismo
%grafico 
quiver(0,0,real(I(2)),imag(I(2)),0,'b','LineWidth',2);

%Añade una cuadricula y asegura que los ejes tengan la misma escala para
%una visualizacion correcta
grid on; axis equal;

%Añade una leyenda para identificar cada corriente
legend('I1','I2');

%Establece el titulo y las etiquetas de los ejes del diagrama fasorial
title('Diagrama Fasorial de Corrientes');
xlabel('Parte Real'); ylabel('Parte Imaginaria');
