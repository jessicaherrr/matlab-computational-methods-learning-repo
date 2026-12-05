% Factor Game

function [score1, score2] = factor_game(num)

    numbers = 1:num;
    score1 = 0;
    score2 = 0;
    player = 1;

    while ~isempty(numbers)

        fprintf("The remaining numbers are:\n");
        disp(numbers);

        % Prompt the current player
        prompt = sprintf("Player %d, please choose a number from this list: ", player);
        choice = input(prompt);

        % Validate the player's choice
        while isempty(numbers(numbers == choice))
            fprintf("Invalid choice.\n");
            choice = input(prompt);
        end

        % Remove the selected number
        numbers(numbers == choice) = [];

        % Find the remaining factors
        factors = numbers(mod(choice, numbers) == 0);

        % Calculate the opponent's points
        factor_points = sum(factors);

        % Remove the factors
        numbers(mod(choice, numbers) == 0) = [];


        % Update the players' scores
        if player == 1

            score1 = score1 + choice;
            score2 = score2 + factor_points;

            fprintf("Player 1 gains %d points, giving them a total of %d.\n", choice, score1);
            fprintf("Player 2 gains %d points, giving them a total of %d.\n", factor_points, score2);

        else

            score2 = score2 + choice;
            score1 = score1 + factor_points;

            fprintf("Player 2 gains %d points, giving them a total of %d.\n", choice, score2);
            fprintf("Player 1 gains %d points, giving them a total of %d.\n", factor_points, score1);

        end

        % Switch to the other player
        player = 3 - player;

        fprintf("\n");

    end

    % Display the final scores
    fprintf("The final scores are %d for player 1 and %d for player 2.\n", score1, score2);

    % Determine the winner
    if score1 > score2
        fprintf("Congratulations player 1!\n");
    elseif score2 > score1
        fprintf("Congratulations player 2!\n");
    else
        fprintf("It's a tie!\n");
    end

end