function modifiedByteArray = setBitValue(byteArray, bitPosition, bitValue)
    % Set the value of a specific bit at a given position in a byte array


    % Find the corresponding byte index and bit index
    byteIndex = ceil(bitPosition / 8);
    bitIndexInByte = mod(bitPosition - 1, 8) + 1;

    % Update the bit value using bitset
    byteArray(byteIndex) = bitset(byteArray(byteIndex), bitIndexInByte, bitValue);

    % Return the modified byte array
    modifiedByteArray = byteArray;
end
