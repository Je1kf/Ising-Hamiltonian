function e = ener(X, J0, i, j)
    e = -J0*X(i, j)*(X(i+1, j) + X(i-1, j) + X(i, j+1) + X(i, j-1));
end