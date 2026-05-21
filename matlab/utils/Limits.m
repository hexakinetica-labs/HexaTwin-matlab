classdef Limits
    properties
        LowerLimit=0;
        UpperLimit=0;
    end

    methods
        function obj = Limits(lowerLimit, upperLimit)
            % Constructor
            if nargin > 0
            obj.LowerLimit = lowerLimit;
            obj.UpperLimit = upperLimit;
            end
        end

        function result = unboundBy(obj, amount)
            % Increase all limits by the specified amount
            result = Limits(obj.LowerLimit - amount, obj.UpperLimit + amount);
       end
    end


end


