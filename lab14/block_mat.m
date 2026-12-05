% Block Matrix
% I 0
% B I

% function A = block_mat()
% 
%     row = input("Enter the number of rows for the block B: ");
%     col = input("Enter the number of columns for the block B: ");
%     A = eye(col+row, row+col);
% 
%     for i = 1+col:row+col
%         for j = 1:col
%             A(i,j) = randi([0,9]);
%         end
%     end
% 
% end



% Method 2: Matrix Concatenation

function A = block_mat()

    row = input("Enter the number of rows for the block B: ");
    col = input("Enter the number of columns for the block B: ");

    % Create the top-left identity matrix
    I1 = eye(col);

    % Create the top-right zero matrix
    Z = zeros(col, row);

    % Create block B with random integers from 0 to 9
    B = randi([0,9], row, col);

    % Create the bottom-right identity matrix
    I2 = eye(row);

    % Concatenate the four blocks into a single matrix
    A = [I1 Z; B I2];

end