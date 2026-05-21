function int8Value = convertBitArrayToInt8(bitArray)
    % Check if the input is a binary bit array
    if ~islogical(bitArray)
        error('Input must be a logical array representing binary bits.');
    end
    
    % Ensure the length of the bit array is a multiple of 8
    if mod(numel(bitArray), 8) ~= 0
        error('Length of the bit array must be 8.');
    end
    
    % Reshape the bit array into a matrix with 32 columns
    bitMatrix = reshape(bitArray, 8, []).';
    
    % Convert each row of the bit matrix to an int32 value
    temp = typecast(uint32(bin2dec(char('0' + bitMatrix))), 'int8');
    int8Value=temp(1);
end