function [vector1, vector2] = makeEqualLength(vector1, vector2)
     % Determine the sizes of the input matrices
    size1 = size(vector1);
    size2 = size(vector2);
    
    % Make the matrices equal in dimensions
    if ~isequal(size1, size2)
        % Determine the minimum dimensions
        min_rows = min(size1(1), size2(1));
        min_cols = min(size1(2), size2(2));
        
        % Truncate or pad rows
        if size1(1) > min_rows
            vector1 = vector1(1:min_rows, :);
        elseif size2(1) > min_rows
            vector2 = vector2(1:min_rows, :);
        end
        
        % Truncate or pad columns
        if size1(2) > min_cols
            vector1 = vector1(:, 1:min_cols);
        elseif size2(2) > min_cols
            vector2 = vector2(:, 1:min_cols);
        end
    end
end

