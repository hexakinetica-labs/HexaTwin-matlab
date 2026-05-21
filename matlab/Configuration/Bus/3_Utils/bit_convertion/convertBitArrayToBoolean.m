function booleanValue = convertBitArrayToBoolean(bitArray)
    % Check if the input is a binary bit array
    if ~islogical(bitArray)
        error('Input must be a logical array representing binary bits.');
    end
    
    % Ensure the length of the bit array is a multiple of 1
    if mod(numel(bitArray), 1) ~= 0
        error('Length of the bit array must be 1.');
    end
    booleanValue = logical(bitArray);
    

end