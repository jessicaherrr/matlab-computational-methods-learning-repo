% Input Validation

function digit = get_digit()

    is_digit = false;

    while is_digit == false
        input_digit = input("Enter a digit: ");
    
        if input_digit>=0 && input_digit<=9 && mod(input_digit,1)==0
            digit = input_digit;
            is_digit = true;
        else
            fprintf("Invalid input. ");
        end
    end


end