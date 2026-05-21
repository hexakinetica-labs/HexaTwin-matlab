A1.Servo.rpm_vel=3000;
A1.Servo.rpm_accel=50000;
A1.Servo.max_torq=3;
A1.Gear.ratio=100;

A2.Servo.rpm_vel=3000;
A2.Servo.rpm_accel=50000;
A2.Servo.max_torq=3;
A2.Gear.ratio=100;

A3.Servo.rpm_vel=3000;
A3.Servo.rpm_accel=50000;
A3.Servo.max_torq=3;
A3.Gear.ratio=100;

A4.Servo.rpm_vel=3000;
A4.Servo.rpm_accel=50000;
A4.Servo.max_torq=3;
A4.Gear.ratio=100;

A5.Servo.rpm_vel=3000;
A5.Servo.rpm_accel=50000;
A5.Servo.max_torq=3;
A5.Gear.ratio=100;

A6.Servo.rpm_vel=3000;
A6.Servo.rpm_accel=50000;
A6.Servo.max_torq=3;
A6.Gear.ratio=100;




%type_of_servo='BaypassServo';
%type_of_servo='SimpleServo';
%type_of_servo='Smoother';
%set_param('DT_Simulator_main/Physical model/ServoPack/servo_pack/Axis1/Axis_A1', 'OverrideUsingVariant', type_of_servo);
%set_param('DT_Simulator_main/Physical model/ServoPack/servo_pack/Axis2/Axis_A2', 'OverrideUsingVariant', type_of_servo);
%set_param('DT_Simulator_main/Physical model/ServoPack/servo_pack/Axis3/Axis_A3', 'OverrideUsingVariant', type_of_servo);
%set_param('DT_Simulator_main/Physical model/ServoPack/servo_pack/Axis4/Axis_A4', 'OverrideUsingVariant', type_of_servo);
%set_param('DT_Simulator_main/Physical model/ServoPack/servo_pack/Axis5/Axis_A5', 'OverrideUsingVariant', type_of_servo);
%set_param('DT_Simulator_main/Physical model/ServoPack/servo_pack/Axis6/Axis_A6', 'OverrideUsingVariant', type_of_servo);




%%%
NOLIMIT = 1000;
%%%%%%%%%%%ServoParametrs

%ServoA1 
%Limits
A1Limits.AngleLimit.LowerLimit=-170;
A1Limits.AngleLimit.UpperLimit=170;
A1Limits.VelocityLimit.LowerLimit=-NOLIMIT;
A1Limits.VelocityLimit.UpperLimit=NOLIMIT;
A1Limits.AccelerationLimit.LowerLimit=-NOLIMIT;
A1Limits.AccelerationLimit.UpperLimit=NOLIMIT;
A1Limits.TorqueLimit.LowerLimit=-NOLIMIT;
A1Limits.TorqueLimit.UpperLimit=NOLIMIT;


%ServoA2 
%Limits
A2Limits.AngleLimit.LowerLimit=-135;
A2Limits.AngleLimit.UpperLimit=100;
A2Limits.VelocityLimit.LowerLimit=-NOLIMIT;
A2Limits.VelocityLimit.UpperLimit=NOLIMIT;
A2Limits.AccelerationLimit.LowerLimit=-NOLIMIT;
A2Limits.AccelerationLimit.UpperLimit=NOLIMIT;
A2Limits.TorqueLimit.LowerLimit=-NOLIMIT;
A2Limits.TorqueLimit.UpperLimit=NOLIMIT;


%ServoA3 
%Limits
A3Limits.AngleLimit.LowerLimit=-120;
A3Limits.AngleLimit.UpperLimit=156;
A3Limits.VelocityLimit.LowerLimit=-NOLIMIT;
A3Limits.VelocityLimit.UpperLimit=NOLIMIT;
A3Limits.AccelerationLimit.LowerLimit=-NOLIMIT;
A3Limits.AccelerationLimit.UpperLimit=NOLIMIT;
A3Limits.TorqueLimit.LowerLimit=-NOLIMIT;
A3Limits.TorqueLimit.UpperLimit=NOLIMIT;

%ServoA4 
%Limits
A4Limits.AngleLimit.LowerLimit=-185;
A4Limits.AngleLimit.UpperLimit=185;
A4Limits.VelocityLimit.LowerLimit=-NOLIMIT;
A4Limits.VelocityLimit.UpperLimit=NOLIMIT;
A4Limits.AccelerationLimit.LowerLimit=-NOLIMIT;
A4Limits.AccelerationLimit.UpperLimit=NOLIMIT;
A4Limits.TorqueLimit.LowerLimit=-NOLIMIT;
A4Limits.TorqueLimit.UpperLimit=NOLIMIT;

%ServoA5 
%Limits
A5Limits.AngleLimit.LowerLimit=-120;
A5Limits.AngleLimit.UpperLimit=120;
A5Limits.VelocityLimit.LowerLimit=-NOLIMIT;
A5Limits.VelocityLimit.UpperLimit=NOLIMIT;
A5Limits.AccelerationLimit.LowerLimit=-NOLIMIT;
A5Limits.AccelerationLimit.UpperLimit=NOLIMIT;
A5Limits.TorqueLimit.LowerLimit=-NOLIMIT;
A5Limits.TorqueLimit.UpperLimit=NOLIMIT;


%ServoA5 
%Limits
A6Limits.AngleLimit.LowerLimit=-350;
A6Limits.AngleLimit.UpperLimit=350;
A6Limits.VelocityLimit.LowerLimit=-NOLIMIT;
A6Limits.VelocityLimit.UpperLimit=NOLIMIT;
A6Limits.AccelerationLimit.LowerLimit=-NOLIMIT;
A6Limits.AccelerationLimit.UpperLimit=NOLIMIT;
A6Limits.TorqueLimit.LowerLimit=-NOLIMIT;
A6Limits.TorqueLimit.UpperLimit=NOLIMIT;

Limits_Servo = struct('A1Limits',A1Limits,'A2Limits',A2Limits,'A3Limits',A3Limits,'A4Limits',A4Limits,'A5Limits',A5Limits,'A6Limits',A6Limits);
clear  A1Limits A2Limits A3Limits A4Limits A5Limits A6Limits NOLIMIT







% Define JointLimit bus
Limits_LimitValues = Simulink.Bus;
Limits_LimitValues.Elements(1) = Simulink.BusElement;
Limits_LimitValues.Elements(1).Name = 'LowerLimit';
Limits_LimitValues.Elements(1).DataType = 'double';

Limits_LimitValues.Elements(2) = Simulink.BusElement;
Limits_LimitValues.Elements(2).Name = 'UpperLimit';
Limits_LimitValues.Elements(2).DataType = 'double';

% Define JointBusElement bus
Limits_LimitType = Simulink.Bus;
Limits_LimitType.Elements(1) = Simulink.BusElement;
Limits_LimitType.Elements(1).Name = 'AngleLimit';
Limits_LimitType.Elements(1).DataType = 'Bus: Limits_LimitValues';

Limits_LimitType.Elements(2) = Simulink.BusElement;
Limits_LimitType.Elements(2).Name = 'VelocityLimit';
Limits_LimitType.Elements(2).DataType =  'Bus: Limits_LimitValues';

Limits_LimitType.Elements(3) = Simulink.BusElement;
Limits_LimitType.Elements(3).Name = 'AccelerationLimit';
Limits_LimitType.Elements(3).DataType =  'Bus: Limits_LimitValues';

Limits_LimitType.Elements(4) = Simulink.BusElement;
Limits_LimitType.Elements(4).Name = 'TorqueLimit';
Limits_LimitType.Elements(4).DataType =  'Bus: Limits_LimitValues';

% Define JointLimitsBus
Limits_MainBus = Simulink.Bus;
for i = 1:6
    jointName = ['A' num2str(i) 'Limits'];
    Limits_MainBus.Elements(i) = Simulink.BusElement;
    Limits_MainBus.Elements(i).Name = jointName;
    Limits_MainBus.Elements(i).DataType = 'Bus: Limits_LimitType';
end


% Display the created bus objects
disp(Limits_LimitValues);
disp(Limits_MainBus);
disp(Limits_LimitType);

clear i jointName 