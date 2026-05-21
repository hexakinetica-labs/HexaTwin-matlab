function busElement = getBusElementByName(busObject, elementName)
    % Check if the input is a Simulink bus object
    if ~isa(busObject, 'Simulink.Bus')
        error('Input must be a Simulink bus object.');
    end

    % Find the bus element by its name
    elementIndex = find(strcmp({busObject.Elements.Name}, elementName));
    % Check if the bus element was found
    if isempty(elementIndex)
        error(['Bus element with name ' elementName ' not found.']);
    end

    % Access the bus element from the bus object
    busElement = busObject.Elements(elementIndex);
end
