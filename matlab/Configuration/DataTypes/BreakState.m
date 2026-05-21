classdef BreakState < Simulink.IntEnumType
    enumeration
        OFF(0)   % Value representing OFF state
        ON(1)    % Value representing ON state
        ERROR(2) % Value representing ERROR state
    end
    
    methods (Static)
        function default = getDefaultValue()
            default = BreakState.OFF;  % Set default value
        end
        
        function dataScope = getDataScope()
            dataScope = 'Auto';  % You can use 'Exported', 'Imported', or 'Auto'
        end
        
        function description = getDescription()
            description = 'Enumeration for BreakState';  % Optional, adds description
        end
    end
end