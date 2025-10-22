function E = energy2(X, J0)
    sz = size(X);
    E = 0;
    for i = 1:sz(1)
        for j = 1:sz(2)
            E = E + ener2(X, J0, i, j);
        end
    end

    E = 1/2*E;

end