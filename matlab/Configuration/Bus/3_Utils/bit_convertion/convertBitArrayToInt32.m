function int32Value = convertBitArrayToInt32(bitArray)
    % Check if the input is a binary bit array
    if ~islogical(bitArray)
        error('Input must be a logical array representing binary bits.');
    end
    
    % Ensure the length of the bit array is a multiple of 32
    if mod(numel(bitArray), 32) ~= 0
        error('Length of the bit array must be a multiple of 32.');
    end
    
    % Reshape the bit array into a matrix with 32 columns
    bitMatrix = reshape(bitArray, 32, []).';
    
    % Convert each row of the bit matrix to an int32 value
    int32Value = typecast(uint32(bin2dec(char('0' + bitMatrix))), 'int32');
end