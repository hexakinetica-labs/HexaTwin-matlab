classdef ServoState < Simulink.IntEnumType
    enumeration
        HOLD(0)
        MOVE(1)
    end

        methods (Static)
        function default = getDefaultValue()
            default = ServoState.HOLD;  % Set default value
        end
        
        function dataScope = getDataScope()
            dataScope = 'Auto';  % You can use 'Exported', 'Imported', or 'Auto'
        end
        
        function description = getDescription()
            description = 'Enumeration for ServoState';  % Optional, adds description
        end
        end
end
