function quaternion = KUKAEulerToQuaternion(euler_angles)
    % Input:
    %   position: 1x3 vector representing the XYZ position
    %   euler_angles: 1x3 vector representing the ZYX Euler angles (yaw-pitch-roll)
    %
    % Output:
    %   quaternion: 1x4 vector representing the quaternion (q0, qx, qy, qz)

    % Extracting Euler angles
    yaw   = euler_angles(1);  % Z-axis rotation
    pitch = euler_angles(2);  % Y-axis rotation
    roll  = euler_angles(3);  % X-axis rotation

    % Convert Euler angles to quaternion
    cy = cos(yaw * 0.5);
    sy = sin(yaw * 0.5);
    cp = cos(pitch * 0.5);
    sp = sin(pitch * 0.5);
    cr = cos(roll * 0.5);
    sr = sin(roll * 0.5);

    q0 = cy * cp * cr + sy * sp * sr;
    qx = cy * cp * sr - sy * sp * cr;
    qy = sy * cp * sr + cy * sp * cr;
    qz = sy * cp * cr - cy * sp * sr;

    % Construct the quaternion
    quaternion = [q0, qx, qy, qz];
end
