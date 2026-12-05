% Geometric Mean

function nums = geo_mean()

    nums = zeros(1,4);
    running_prod = 1;
    
    for i = 1:4
        nums(i) = input("Enter a number: ");
        running_prod = running_prod * nums(i);
        avg = nthroot(running_prod, i);
    
        fprintf("The geometric mean after %d numbers is %f.\n", i, avg);
    end

end