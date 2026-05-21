function [byteSize,bitSize] = getBusElementSize(busElement)
%GETBUSELEMENTBYTESIZE Returns the byte size of a Simulink.BusElement.

% Check if the input is a Simulink.BusElement.
if ~isa(busElement, 'Simulink.BusElement')
    error('Input argument must be a Simulink.BusElement.');
end

% Get the data type of the bus element.
dataType = busElement.DataType;
dimentions = prod(busElement.Dimensions);
% Get the byte size of the data type.
switch dataType
    case 'uint8'
        byteSize = 1;
        bitSize=byteSize*8;
    case 'uint16'
        byteSize = 2;
        bitSize=byteSize*8;
    case 'uint32'
        byteSize = 4;
        bitSize=byteSize*8;
    case 'uint64'
        byteSize = 8;
        bitSize=byteSize*8;
    case 'int8'
        byteSize = 1;
        bitSize=byteSize*8;
    case 'int16'
        byteSize = 2;
        bitSize=byteSize*8;
    case 'int32'
        byteSize = 4;
        bitSize=byteSize*8;
    case 'int64'
        byteSize = 8;
        bitSize=byteSize*8;
    case 'single'
        byteSize = 4;
        bitSize=byteSize*8;
    case 'double'
        byteSize = 8;
        bitSize=byteSize*8;
    case 'boolean'
        bitSize=1;
    otherwise
        error('Unsupported data type.');
end
        bitSize=bitSize*dimentions;
        byteSize=ceil(bitSize/8);
% Return the byte size.
end