function bits = getBitSize(dataType)
    % Check if the input is a valid data type
    if ~ischar(dataType)
        error('Input must be a character array specifying a valid data type.');
    end

    % Use switch statement to handle different data types
    switch dataType
        case 'boolean'
            bits = 1; % Boolean values have a bit size of 1
        case 'logical'
            bits = 1; % Boolean values have a bit size of 1
        case 'single'
            bits = 32; % 'single' data type represents 32-bit floating-point numbers
        case 'double'
            bits = 64; % 'single' data type represents 64-bit floating-point numbers    
        otherwise
            % Check if the data type starts with 'int' or 'uint'
            if strncmpi(dataType, 'int', 3) || strncmpi(dataType, 'uint', 4)
                % For integer types
                bits = str2double(dataType(4:end)); % Extract the number of bits from the data type
            else
                % If the data type is not recognized
                error('Unsupported data type: %s', dataType);
            end
    end

    % Display the result
   % fprintf('Bit size of %s: %d bits\n', dataType, bits);
end