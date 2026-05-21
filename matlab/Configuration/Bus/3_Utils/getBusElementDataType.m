function dataType = getBusElementDataType(busName, elementName)
% Check if the specified bus exists in the workspace
if ~evalin('base', sprintf('exist(''%s'', ''var'')', busName))
    error('Bus %s not found in the workspace.', busName);
end

% Get the bus object from the workspace
busObject = evalin('base', busName);
% Check if the busObject is a Simulink.Bus object
if ~isa(busObject, 'Simulink.Bus')
    error('%s is not a Simulink.Bus object.', busName);
end

% Find the element by name
elementIndex = [];
for i = 1:length(busObject.Elements)
    if strcmp(busObject.Elements(i).Name, elementName)
        elementIndex = i;
        break;
    end
end

% Check if the element is found
if isempty(elementIndex)
    error('Element %s not found in the bus %s.', elementName, busName);
end

dataType = busObject.Elements(elementIndex).DataType;

% Check if it's a Bus
try
    data_type=busObject.Elements(elementIndex).DataType;
    if ischar(data_type) % If the data type is a string (e.g., 'double')
        b = evalin('base', data_type); % Evaluate it in the base workspace
        if isa(b,'Simulink.Bus')
            dataType="Bus: "+busObject.Elements(elementIndex).DataType;
        end
    end
catch
    
end



end
