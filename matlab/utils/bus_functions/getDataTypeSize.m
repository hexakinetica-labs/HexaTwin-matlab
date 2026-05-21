function size = getDataTypeSize(dataType)
% Get the size of the data type in bits
switch dataType
    case 'boolean'
        size = 1;
    case 'int8'
        size = 8;
    case 'int32'
        size = 32;
    case 'single'
        size = 32;
    case 'double'
        size = 64;
    otherwise
        error('Unsupported data type: %s', dataType);
end
end
