Bus = Simulink.Bus;
element_number=1;

Bus = Simulink.Bus;

Bus.Elements(element_number).Name='AxisPosition';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisVelocity';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg/sec';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisAcceleration';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg/sec^2';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisTorque';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N*m';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisLowerLimitTorque';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N*m';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisUpperLimitTorque';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N*m';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisConstraintForce';
Bus.Elements(element_number).Dimensions=[3,1];
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N*m';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisConstraintTorque';
Bus.Elements(element_number).Dimensions=[3,1];
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N*m';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisTotalForce';
Bus.Elements(element_number).Dimensions=[3,1];
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N';
element_number=element_number+1;

Bus.Elements(element_number).Name='AxisTotalTorque';
Bus.Elements(element_number).Dimensions=[3,1];
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N*m';
element_number=element_number+1;

Bus.Elements(element_number).Name='ServoPosition';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg';
element_number=element_number+1;

Bus.Elements(element_number).Name='ServoVelocity';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='RPM/sec';
element_number=element_number+1;

Bus.Elements(element_number).Name='ServoAcceleration';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='RPM/sec^2';
element_number=element_number+1;

Bus.Elements(element_number).Name='ServoTorque';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='N*m/sec';
element_number=element_number+1;

element_order= {
    'AxisPosition',...
    'AxisVelocity',... 
    'AxisAcceleration',... 
    'AxisTorque',... 
    'AxisLowerLimitTorque',... 
    'AxisUpperLimitTorque',... 
    'AxisConstraintForce',... 
    'AxisConstraintTorque',... 
    'AxisTotalForce',... 
    'AxisTotalTorque'...
        'ServoPosition',...
        'ServoVelocity',... 
        'ServoAcceleration',... 
        'ServoTorque',...
    };

y_Bus_SFB_JointInfo = reorderBus(Bus,element_order);

clear Bus element_number



% Create top-level bus Bus_SFB_Main
Bus_SFB_Main = Simulink.Bus;
for k = 1:6
    Bus_SFB_Main.Elements(k).Name = ['JointA' num2str(k)];
    Bus_SFB_Main.Elements(k).DataType = 'Bus: y_Bus_SFB_JointInfo'; 
end

%clear SimscapeFb_Joint
clear k element_order
% Display the bus object
disp(Bus_SFB_Main);
