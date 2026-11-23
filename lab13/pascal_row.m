% Pascal's Triangle

function row_vec = pascal_row(row)

    if row == 1
        row_vec = 1;
    else
        prev_row = pascal_row(row-1);

        A = [[prev_row, 0]; [0, prev_row]];

        row_vec = zeros(1, row);

        for i = 1: row
            row_vec(i) = A(1,i) + A(2,i);
        end
    end
end


% Or
% function row_vec = pascal_row(row)
% 
% if row == 1
%     row_vec = 1;
% else
%     prev_row = pascal_row(row-1);
% 
%     row_vec = [prev_row, 0] + [0, prev_row];
% end
% 
% end