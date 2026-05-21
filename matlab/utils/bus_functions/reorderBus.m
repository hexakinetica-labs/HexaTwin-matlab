function newBusObject = reorderBus(originalBusObject, newOrder)
    % Check if the input is a Simulink bus object
    if ~isa(originalBusObject, 'Simulink.Bus')
        error('Input must be a Simulink bus object.');
    end

    % Access the original order of elements
    originalOrder = {originalBusObject.Elements.Name};

    % Check if the new order is valid
    if ~isequal(sort(originalOrder), sort(newOrder))
        error('Invalid new order. Make sure it contains all original elements.');
    end

    % Create a new bus object with the specified element order
    newBusObject = Simulink.Bus;
    for i = 1:length(newOrder)
        elementIndex = find(strcmp(originalOrder, newOrder{i}));
        newBusObject.Elements(i) = originalBusObject.Elements(elementIndex);
    end
end
