% Arithmetic Mean

function nums = arith_mean()
    nums = zeros(1,4);
    running_sum = 0;

    for i = 1:4
        nums(i) = input("Enter a number: ");
        running_sum = running_sum + nums(i);
        avg = running_sum / i;
        fprintf("The average after %d numbers is %f.\n", i, avg);
    end

end