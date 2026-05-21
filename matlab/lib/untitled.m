classdef untitled

    methods(Static)

        % Following properties of 'maskInitContext' are available to use:
        %  - BlockHandle 
        %  - MaskObject 
        %  - MaskWorkspace: Use get/set APIs to work with mask workspace.
        function MaskInitialization(maskInitContext)
if break_input
    % Add an additional input port
    set_param(gcb, 'PortHandles', 'Break', 'input');
    % Update the block to use the Break input value
    % Assuming you have a Gain block or similar in the mask subsystem
    set_param([gcb, '/YourBlockName'], 'Gain', 'break_value');
else
    % Use a constant value or remove the input port
    set_param(gcb, 'PortHandles', 'Break', []);
    set_param([gcb, '/YourBlockName'], 'Gain', 123);
end            
        end

        % Use the code browser on the left to add the callbacks.

    end
end