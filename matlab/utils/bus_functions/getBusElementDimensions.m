function dimensions = getBusElementDimensions(busName, elementName)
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
    
    % Get the dimensions of the element
    dimensions = busObject.Elements(elementIndex).Dimensions;
end
