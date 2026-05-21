function convertedValue = convertBitArrayToNumber(bitArray, dataType)
    % convertedValue=false;
    % Check if the input is a valid data type
    if ~ischar(dataType)
        error('Input "dataType" must be a character array specifying a valid data type.');
    end
    temp=logical(bitArray);
    % Handle 'logical' data type separately
    if strcmp(dataType, 'logical')   
       convertedValue=uint8(temp(1));
       return;
    end

        % Handle 'boolean' data type separately
    if strcmp(dataType, 'boolean')
       convertedValue=uint8(temp(1));
       return
    end


    % Convert the bit array to the specified data type
    switch dataType
        case {'int8', 'uint8', 'int16', 'uint16', 'int32', 'uint32', 'int64', 'uint64'}
            % For integer types
            temp = typecast(uint64(bin2dec(char(flip(bitArray) + '0'))), dataType);
            convertedValue=temp(1);
        case 'single'
            % For single precision floating-point
            temp = convertBitArrayToSingle(logical(bitArray));
            convertedValue=temp(1);
        case 'double'
            % For double precision floating-point
             temp = convertBitArrayToDouble(logical(bitArray));
             convertedValue=temp(1);
        otherwise
            error('Unsupported data type: %s', dataType);
    end
end
