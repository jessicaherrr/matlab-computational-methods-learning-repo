% Binomial Coefficients

function nCk = binomial_coeff(n, k)

    if k == 0 || k == n
        nCk = 1;
    else
        nCk = binomial_coeff(n-1, k) + binomial_coeff(n-1, k-1);
    end
    
end
