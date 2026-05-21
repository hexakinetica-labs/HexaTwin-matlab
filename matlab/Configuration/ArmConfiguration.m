%%%%DH Table


ax_al.A1.angle=0;
ax_al.A1.dir=1;
ax_al.A2.angle=0;
ax_al.A2.dir=-1;
ax_al.A3.angle=90;
ax_al.A3.dir=-1;
ax_al.A4.angle=0;
ax_al.A4.dir=1;
ax_al.A5.angle=0;
ax_al.A5.dir=-1;
ax_al.A6.angle=0;
ax_al.A6.dir=-1;

initial_robot_angles=[ 0 -30 30 0 0 0 ];
%%%%%%%%%%%ArmJointLimits
Limits_ArmLimits = adjustLimits(Limits_Servo,3);


