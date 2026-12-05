% Repeat Guessing Games

function numbers = repeat_games()

    number = play_game();
    numbers = number;
    
    again = input("Would you like to play again? (y/n) ", 's');
    
    while again == 'y'
    
        number = play_game();
        numbers = [numbers, number];
    
        again = input("Would you like to play again? (y/n) ", 's');
    
    end

end