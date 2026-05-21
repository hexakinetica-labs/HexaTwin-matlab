function Q =in_kinematics_p(T)
%T - extended 4x4 rotation and position matrix, or quaternion and
%position 4x2, where the first column is a quaternion, and the second is the coordinates 'X Y Z 1'
% The function provides 8 configuration options


r900=[25, -35, 0, 400, 455, 420, 80];
[a]= ik_6Ropw(r900,T);
a=real(a);
result=zeros(6,8);
a(isnan(a))=0;
Q=a*180/pi;





