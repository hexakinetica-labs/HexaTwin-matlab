function bitArray = convertUint8ToBitArray(uint8Array)
    % Get the number of elements in the input array
    numElements = numel(uint8Array);

    % Convert each element to a bit array
    bitArray = false(8, numElements); % Initialize a logical array

    for i = 1:numElements
          %Convert the current uint8 value to a binary representation
         %binaryRep = bitget(uint8Array(i), 8:-1:1);
         binaryRep = bitget(uint8Array(i), 1:1:8);
         %Convert the binary representation to a logical array
         bitArray(:, i) = logical(binaryRep);
    end
    
    bitArray
    %bitArray=flip(bitArray);
    bitArray=reshape(bitArray,1,[]);

end
