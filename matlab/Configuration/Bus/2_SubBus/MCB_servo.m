%%%%%%%%%%%%%%%%%%%%%%%  MCB_servo_cmd  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='State';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'Enum: ServoState';
Bus.Elements(element_number).Unit='Enum';
element_number=element_number+1;

Bus.Elements(element_number).Name='Angle';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg';
element_number=element_number+1;

Bus.Elements(element_number).Name='Velocity';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg/sec';

element_order= {'State','Angle','Velocity'};

MCB_servo_cmd = reorderBus(Bus,element_order);

clear Bus element_number element_order

%%%%%%%%%%%%%%%%%%%%%%%  MCB_servo_fb  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='State';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'Enum: ServoState';
Bus.Elements(element_number).Unit='Enum';
element_number=element_number+1;

Bus.Elements(element_number).Name='Angle';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg';
element_number=element_number+1;

Bus.Elements(element_number).Name='Velocity';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg/sec';
element_number=element_number+1;

Bus.Elements(element_number).Name='Error';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'Enum: ServoError';
Bus.Elements(element_number).Unit='Enum';
element_number=element_number+1;

element_order= {'State','Angle','Velocity','Error'};
MCB_servo_fb = reorderBus(Bus,element_order);

clear Bus element_number element_order