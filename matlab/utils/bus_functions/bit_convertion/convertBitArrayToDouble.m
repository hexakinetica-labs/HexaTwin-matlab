function doubleValue = convertBitArrayToDouble(bitArray)
    % Ensure the input is a valid bit array
   
   
% Ensure the input is a valid bit array
    assert(islogical(bitArray) && size(bitArray, 1) == 1 && mod(numel(bitArray), 64) == 0, ...
        'Input must be a valid bit array with a length divisible by 64.');
      
      %flipflops for big endian, we use little endian
      %bitArray=reshape(bitArray,8,[]);
      %bitArray=flip(bitArray);
      %bitArray=reshape(bitArray,[],32);

    % Reshape the bit array to a 64-by-N matrix, where N is the number of 64-bit chunks
    bitMatrix = reshape(bitArray, 64, []);

    % Convert each 64-bit chunk to a decimal value
    decimalValues = bi2de(bitMatrix', 'right-msb');%left for big endian

    % Convert the decimal values to double precision floating-point numbers
    doubleValue = typecast(uint64(decimalValues), 'double');
end
