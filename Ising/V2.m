d = 10;     % Tamaño de la cuadrícula (dxd)
T0 = 10;     % Temperatura inicial
Tf = 0.001; % Temperatura final
NT = 1000;  % Cantidad de temperaturas

k = 0.01;     % Constante de Boltzmann
J = 1;     % Constante de interacción

% F = U - TS, el sistema debe minimizar la energía libre de Helmholtz
Mag = @(X) (1/(size(X, 1)^2))*sum(sum(X));  % Magnetización


% Red de spines
C = zeros(d+2);
C(2:end-1, 2:end-1) = 2.*randi([0, 1], d) - 1; % Matriz de {1,-1} aleatoria


% Montecarlo

%T = 0.01;
p = 0;
N = 10;  % Número de iteraciones por temperatura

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
    for l = 1:N
        
    for i = 2:d+1
        for k = 2:d+1
            
            Caux = C;
        
            Caux(i, k) = -C(i, k);
            
            De = energy(Caux, J) - energy(C1, J);
        
            if  De <= 0
                C(i, k) = -C(i, k);
            elseif rand(1) <= exp(-De/(k*j))
                C(i, k) = -C(i, k);
            end    
        end
    end
        C1 = C;
        AuxCv(l) = energy(C1, J);
        AuxSm(l) = Mag(C1);
    end

    count = count + 1;

    E(count) = mean(AuxCv);%energy(C, J);%
    M(count) = mean(AuxSm);%Mag(C);

    Sm(count) = std(AuxSm(N/2:end));
    Cv(count) = std(AuxCv(N/2:end));

    
    redC(:, :, count) = C(2:end-1, 2:end-1);
    (count/NT)*100
end

save('energy3.mat', 'E', 'M', 'Cv', 'Sm')
save('Dred3.mat', 'redC')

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