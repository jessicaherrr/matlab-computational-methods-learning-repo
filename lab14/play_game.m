% Guessing Game


function number = play_game()

    number = randi([1, 10]);
    is_number = false;

    guess_number = input("Guess a number between 1 and 10: ");

    while is_number == false

        if guess_number < number
            fprintf("Your guess was too small. ");
            guess_number = input("Guess another number between 1 and 10: ");

        elseif guess_number > number
            fprintf("Your guess was too big. ");
            guess_number = input("Guess another number between 1 and 10: ");

        else
            fprintf("Congratulations! You got it!\n");
            is_number = true;
        end
    end

end
