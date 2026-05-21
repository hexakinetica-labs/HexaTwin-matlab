%%%%%%%%%%%%%%%%%%%%%%%  MCB_axis_cmd  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='servo_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_servo_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='break_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_break_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

element_order= {'servo_cmd', 'break_cmd'};

MCB_axis_cmd = reorderBus(Bus,element_order);

clear Bus element_number element_order


%%%%%%%%%%%%%%%%%%%%%%%  MCB_axis_fb  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='servo_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_servo_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='encoder_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_encoder_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='break_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_break_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

element_order= {'servo_fb', 'break_fb', 'encoder_fb'};

MCB_axis_fb = reorderBus(Bus,element_order);

clear Bus element_number element_order

