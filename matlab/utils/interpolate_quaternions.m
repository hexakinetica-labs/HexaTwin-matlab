function interpolated_quaternions = interpolate_quaternions(waypoints, timepoints, stepsize)
    % waypoints: 4xN array of quaternions (q1, q2, ..., qN)
    % timepoints: 1xN array of time points
    % stepsize: step size for interpolation
    % interpolated_quaternions: 4xM array of interpolated quaternions

    % Initialize interpolated_quaternions array
    interpolated_quaternions = [];
    
    % Iterate through each segment defined by two consecutive waypoints
    for i = 1:length(timepoints)-1
        % Compute number of steps for interpolation between two waypoints
        num_steps = ceil((timepoints(i+1) - timepoints(i)) / stepsize);
        
        % Interpolate between two consecutive waypoints
        for j = 1:num_steps
            % Compute interpolation parameter t
            t = (j-1) / num_steps;
            
            % Perform SLERP between two consecutive quaternions
            interpolated_quaternion = slerp(waypoints(:,i), waypoints(:,i+1), t);
            
            % Append interpolated quaternion to the result array
            interpolated_quaternions = [interpolated_quaternions interpolated_quaternion];
        end
    end
end

