function bitArray = byteToBitArray(byteArray)
    % Convert a byte array to a 2-dimensional bit array

    % Determine the size of the byte array
    byteSize = numel(byteArray);

    % Determine the number of bits in the array
    totalBits = 8 * byteSize;

    % Initialize the 2-dimensional bit array
    bitArray = false(totalBits, 1);

    % Iterate through each byte
    for byteIndex = 1:byteSize
        % Get the current byte value
        byteValue = byteArray(byteIndex);

        % Iterate through each bit in the byte
        for bitPosition = 1:8
            % Calculate the corresponding index in the 1D bit array
            bitIndex = (byteIndex - 1) * 8 + bitPosition;

            % Use bitget to extract the bit value
            bitArray(bitIndex) = bitget(byteValue, bitPosition);
        end
    end

    % Reshape the 1D bit array into a 2D array
    bitArray = reshape(bitArray, 8, [])';
end
