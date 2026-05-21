function singleValue = convertBitArrayToSingle(bitArray)
    % Ensure the input is a valid bit array
    assert(islogical(bitArray) && size(bitArray, 1) == 1 && mod(numel(bitArray), 32) == 0, ...
        'Input must be a valid bit array with a length divisible by 32.');
   
      %flipflops for big endian, we use little endian
      %bitArray=reshape(bitArray,8,[]);
      %bitArray=flip(bitArray);
      %bitArray=reshape(bitArray,[],32);

    % Reshape the bit array to a 32-by-N matrix, where N is the number of 32-bit chunks
    bitMatrix = reshape(bitArray, 32, []);

    % Convert each 32-bit chunk to a decimal value
    decimalValues = bi2de(bitMatrix', 'right-msb'); %left for big endian

    % Convert the decimal values to single precision floating-point numbers
    singleValue = typecast(uint32(decimalValues), 'single');
end
