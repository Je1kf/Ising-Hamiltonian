
d = 20;     % Tamaño de la cuadrícula (dxd)
T0 = 10;     % Temperatura inicial
Tf = 0.001; % Temperatura final
NT = 10;  % Cantidad de temperaturas

k = 1;     % Constante de Boltzmann
J = 1;     % Constante de interacción

% F = U - TS, el sistema debe minimizar la energía libre de Helmholtz
Mag = @(X) (1/(size(X, 1)^2))*sum(sum(X));  % Magnetización


% Red de spines
C = 2.*randi([0, 1], d) - 1; % Matriz de {1,-1} aleatoria


% Montecarlo

%T = 0.01;
p = 0;
N = 30000;  % Número de iteraciones por temperatura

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
    
        p = randi([1, d], 1, 2);
        
        Caux = C;
    
        Caux(p(1), p(2)) = -C(p(1), p(2));
        
        De = energy2(Caux, J) - energy2(C, J);
    
        if  De <= 0
            C(p(1), p(2)) = -C(p(1), p(2));
        elseif rand(1) <= exp(-De/(k*j))
            C(p(1), p(2)) = -C(p(1), p(2));
        end

        AuxCv(i) = energy(C, J);
        AuxSm(i) = Mag(C);
    end

    count = count + 1;

    E(count) = mean(AuxCv);%energy(C, J);%
    M(count) = mean(AuxSm);%Mag(C);

    Sm(count) = mean(AuxSm.^2) - mean(AuxSm)^2;
    Cv(count) = mean(AuxCv.^2) - mean(AuxCv)^2;

    
    redC(:, :, count) = C;
    (count/NT)*100
end
save('energy2.mat', 'E', 'M', 'Cv', 'Sm')
save('Dred2.mat', 'redC')

figure(1)
imagesc(C)

figure(2)

subplot(2, 2, 1)
scatter(T, E, "Filled", "MarkerFaceAlpha", 0.5)
title("Energia")

subplot(2, 2, 2)
scatter(T, M, "Filled", "MarkerFaceAlpha", 0.5)
title("Magnetizacion")

subplot(2, 2, 3)
scatter(T, Cv, "Filled", "MarkerFaceAlpha", 0.5)
title("Calor Especifico")

subplot(2, 2, 4)
scatter(T, Sm, "Filled", "MarkerFaceAlpha", 0.5)
title("Susceptibilidad Magnetica")