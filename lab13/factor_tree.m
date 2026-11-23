% Factor Tree

% Construct the tree recursively by writing the given number 
% as the product of two factors and then recurring on those factors
% Choose the pair of factors closest to the square root of the given
% number and we will order the two factors in increasing order
% The factors will then be embedded into a matrix of whatever size is needed
% The recursion should continue until no factors greater than 1


function factors_mat = factor_tree(n)

    d = floor(sqrt(n));
    
    while d > 1 && mod(n,d) ~= 0
        d = d - 1;
    end
    
    % Base Case
    if d == 1
        factors_mat = n;
    
    else
        % Recursion: build small blocks first
        L = factor_tree(d);
        R = factor_tree(n/d);
    
        % Pack into a bigger block
        rows = max(size(L,1), size(R,1)) + 1;
        cols = size(L,2) + size(R,2);
    
        factors_mat = zeros(rows, cols);
    
        factors_mat(1,1) = n;
    
        factors_mat(2:size(L,1)+1, 1:size(L,2)) = L;
    
        factors_mat(2:size(R,1)+1, size(L,2)+1:end) = R;
        
    end

end