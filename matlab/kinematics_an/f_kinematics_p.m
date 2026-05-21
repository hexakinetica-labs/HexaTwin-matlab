function EE =f_kinematics_p(q_deg)

%theta = fk_6Ropw( robot_parameter, theta)
%   Computes the forward kinematics of serial manipulators with an
%   ortho-parallel basis.
%   theta is a vector or matrix with joint angles [theta1, ..., theta6]'.
%   (c) Mathias Brandstötter, Arthur Angerer | IACE | UMIT | 2014 | Version 1.2
%
%   Associated paper: M. Brandstötter, A. Angerer, and M. Hofbaur, "An
%   Analytical Solution of the Inverse Kinematics Problem of Industrial
%   Serial Manipulators with an Ortho-parallel Basis and a Spherical
%   Wrist," Austrian Robotics Workshop, 2014.

Q=q_deg*pi/180 ;
%r1420ros=[150, -20, 0, 450, 610, 660, 80]/1.3;
r900=[25, -35, 0, 400, 455, 420, 80];
EE=fk_6Ropw(r900,Q);






