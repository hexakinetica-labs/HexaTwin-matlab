function updatedJointLimits = adjustLimits(jointLimitsData, adjustmentValue)
    % Copy the original data structure
    updatedJointLimits = jointLimitsData;

    % Iterate through each joint and adjust limits
    for i = 1:6
        jointName = ['A' num2str(i) 'Limits'];

        % Increase upper limits
        updatedJointLimits.(jointName).AngleLimit.UpperLimit = ...
            updatedJointLimits.(jointName).AngleLimit.UpperLimit + adjustmentValue;
        updatedJointLimits.(jointName).VelocityLimit.UpperLimit = ...
            updatedJointLimits.(jointName).VelocityLimit.UpperLimit + adjustmentValue;
        updatedJointLimits.(jointName).AccelerationLimit.UpperLimit = ...
            updatedJointLimits.(jointName).AccelerationLimit.UpperLimit + adjustmentValue;
        updatedJointLimits.(jointName).TorqueLimit.UpperLimit = ...
            updatedJointLimits.(jointName).TorqueLimit.UpperLimit + adjustmentValue;

        % Decrease lower limits
        updatedJointLimits.(jointName).AngleLimit.LowerLimit = ...
            updatedJointLimits.(jointName).AngleLimit.LowerLimit - adjustmentValue;
        updatedJointLimits.(jointName).VelocityLimit.LowerLimit = ...
            updatedJointLimits.(jointName).VelocityLimit.LowerLimit - adjustmentValue;
        updatedJointLimits.(jointName).AccelerationLimit.LowerLimit = ...
            updatedJointLimits.(jointName).AccelerationLimit.LowerLimit - adjustmentValue;
        updatedJointLimits.(jointName).TorqueLimit.LowerLimit = ...
            updatedJointLimits.(jointName).TorqueLimit.LowerLimit - adjustmentValue;
    end
end
