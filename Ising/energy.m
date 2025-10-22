function E = energy(X, J0)
    sz = size(X);
    E = 0;
    for i = 2:(sz(1)-1)
        for j = 2:(sz(2)-1)
            E = E + ener(X, J0, i, j);
        end
    end

    E = 1/2*E;

end