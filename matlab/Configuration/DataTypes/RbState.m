classdef RbState < Simulink.IntEnumType
    enumeration
        HOLD(0)
        MOVE(1)
        ERROR(2)
    end

        methods (Static)
        function default = getDefaultValue()
            default = RbState.HOLD;  % Set default value
        end
        
        function dataScope = getDataScope()
            dataScope = 'Auto';  % You can use 'Exported', 'Imported', or 'Auto'
        end
        
        function description = getDescription()
            description = 'Enumeration for RbState';  % Optional, adds description
        end
        end
end
