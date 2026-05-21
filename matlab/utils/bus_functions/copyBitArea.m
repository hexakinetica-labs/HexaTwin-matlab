function modifiedDestinationArray = copyBitArea(sourceArray, destinationArray, sourceBitPosition, destinationBitPosition, numBits)
    % Validate input array sizes
    if numel(sourceArray) < ceil((sourceBitPosition + numBits-1) / 8)
        error('Source array does not have enough elements to copy the specified bit area.');
    end

    if numel(destinationArray) < ceil((destinationBitPosition + numBits-1) / 8)
        error('Destination array does not have enough elements to accommodate the specified bit area.');
    end

    destArray=destinationArray;
    % Validate bit positions
    if sourceBitPosition < 1 || destinationBitPosition < 1
        error('Bit positions must be positive integers.');
    end

    bitarr=byteToBitArray(sourceArray);
    bitarr=reshape(bitarr',1,[]);
    for i=1:numBits
        sourceBitPos=sourceBitPosition+i-1;
        sourceBitValue=bitarr(sourceBitPos);
        destBitPos=destinationBitPosition+i-1;
        destArray=setBitValue(destArray,destBitPos,sourceBitValue);
    end
    % Output the modified destination array
    modifiedDestinationArray = destArray;
end
