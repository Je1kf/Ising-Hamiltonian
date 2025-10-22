function e = ener2(X, J0, i, j)
    d = size(X, 1);
    e = -J0*X(i, j)*(X(mod(i, d) + 1, j) + X(mod(i-2, d) + 1, j) + ...
        X(i, mod(j, d) + 1) + X(i, mod(j-2, d) + 1));
end

