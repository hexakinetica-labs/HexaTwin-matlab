function [ib_PacketSize, ib_PacketFieldDataTypes] = getBusSizeAndDataTypes(inputBus)
%Calculates the output packet size and field data types for a Simulink.Bus.

% Get the number of elements in the input bus.
numberOfElements = length(inputBus.Elements);

% Initialize the output packet size and field data types.
ib_PacketSize = 0;
ib_OutputPacketSizeBits=0;
ib_PacketFieldDataTypes = cell(numberOfElements, 1);

% Iterate over the elements in the input bus.
for i = 1:numberOfElements
    % Get the element object.
    element = inputBus.Elements(i);

    % Get the element data type as a string.
    elementTypeStr = string(element.DataType);

    % Get the element byte size.
    [~,elementSizeBits] = getBusElementSize(element);

    % Get the amount of numbers in element (dimentions).
    elementDimentionStr=string(prod(element.Dimensions));

    % Add the element byte size to the output packet size.
    ib_OutputPacketSizeBits = ib_OutputPacketSizeBits + elementSizeBits;

    % Create a string representing the element size and data type.
    tempStr = elementDimentionStr + "*" + elementTypeStr;

    % Add the element size and data type string to the output packet field data types.
    ib_PacketFieldDataTypes(i) = cellstr(tempStr);
end
ib_PacketSize=ceil(ib_OutputPacketSizeBits/8);
end