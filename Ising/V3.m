
d = 20;     % Tamaño de la cuadrícula (dxd)
T0 = 10;     % Temperatura inicial
Tf = 0.001; % Temperatura final
NT = 100;  % Cantidad de temperaturas

k = 1;     % Constante de Boltzmann
J = -1;     % Constante de interacción (-1 anti)

% F = U - TS, el sistema debe minimizar la energía libre de Helmholtz
Mag = @(X) (1/(size(X, 1)^2))*sum(sum(X));  % Magnetización


% Red de spines
C = zeros(d+2);
C(2:end-1, 2:end-1) = 2.*randi([0, 1], d) - 1; % Matriz de {1,-1} aleatoria


% Montecarlo

%T = 0.01;
p = 0;
N = 20000;  % Número de iteraciones por temperatura

C1 = C;
Caux = zeros(size(C));

E = zeros(NT, 1);
M = zeros(NT, 1);
Sm = zeros(NT, 1);
Cv = zeros(NT, 1);
T = linspace(T0, Tf, NT);

AuxSm = zeros(N, 1);
AuxCv = zeros(N, 1);

redC = zeros(d, d, NT);
count = 0;

for j = T
    for i = 1:N
    
        p = randi([2, d+1], 1, 2);
        
        Caux = C;
    
        Caux(p(1), p(2)) = -C(p(1), p(2));
        
        De = energy2(Caux, J) - energy2(C, J);
    
        if  De <= 0
            C(p(1), p(2)) = -C(p(1), p(2));
        elseif rand(1) <= exp(-De/(k*j))  % Rechazo / aceptación
            C(p(1), p(2)) = -C(p(1), p(2));
        end

        AuxCv(i) = energy2(C, J);
        AuxSm(i) = Mag(C);
    end

    count = count + 1;

    E(count) = mean(AuxCv);%energy(C, J);%
    M(count) = mean(AuxSm);%Mag(C);

    Sm(count) = mean(AuxSm.^2) - mean(AuxSm)^2;
    Cv(count) = mean(AuxCv.^2) - mean(AuxCv)^2;

    
    redC(:, :, count) = C(2:end-1, 2:end-1);
    (count/NT)*100
end
save('energy2.mat', 'E', 'M', 'Cv', 'Sm')
save('DredAnti.mat', 'redC')

%% Graficas (Todas están normalizadas)
Tcri = (J/k)*(2/log(1 + sqrt(2)));


figure(1)
imagesc(C)

f2 = figure(2);
clf
hold on
    plot([Tcri, Tcri], [1, -1], "--k")
    scatter(T, E./max(abs(E)), "Filled", "MarkerFaceAlpha", 0.5)
hold off
xlabel("Temperatura")
ylabel("Energía")
legend("Temperatura crítica")
set(gca, "FontName", "Serif", "FontSize", 14)
exportgraphics(f2, "EnergiaFerro.png", Resolution=600)

f3 = figure(3);
clf
hold on
    plot([Tcri, Tcri], [1, -1], "--k")
    scatter(T, M./max(abs(M)), "Filled", "MarkerFaceAlpha", 0.5)
hold off
legend("Temperatura crítica")
ylabel("Magnetizacion")
xlabel("Temperatura")
set(gca, "FontName", "Serif", "FontSize", 14)
exportgraphics(f3, "MagnetizacionFerro.png", Resolution=600)

f4 = figure(4);
clf
hold on
    plot([Tcri, Tcri], [1, 0], "--k")
    scatter(T, Cv./max(abs(Cv)), "Filled", "MarkerFaceAlpha", 0.5)
hold off
ylabel("Calor Especifico")
xlabel("Temperatura")
legend("Temperatura crítica")
set(gca, "FontName", "Serif", "FontSize", 14)
exportgraphics(f4, "CvFerro.png", Resolution=600)

f5 = figure(5);
clf
hold on
    plot([Tcri, Tcri], [1, 0], "--k")
    scatter(T, Sm./max(abs(Sm)), "Filled", "MarkerFaceAlpha", 0.5)
hold off
ylabel("Susceptibilidad Magnetica")
xlabel("Temperatura")
legend("Temperatura crítica")
set(gca, "FontName", "Serif", "FontSize", 14)
exportgraphics(f5, "SusceptFerro.png", Resolution=600)