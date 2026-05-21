classdef ServoError < Simulink.IntEnumType
    enumeration
        NOERROR(0)
        OVERLOAD(1)
    end

        methods (Static)
        function default = getDefaultValue()
            default = ServoError.NOERROR;  % Set default value
        end
        
        function dataScope = getDataScope()
            dataScope = 'Auto';  % You can use 'Exported', 'Imported', or 'Auto'
        end
        
        function description = getDescription()
            description = 'Enumeration for ServoError';  % Optional, adds description
        end
        end
end
