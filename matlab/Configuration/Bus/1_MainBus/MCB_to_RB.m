%%%%%%%%%%%%%%%%%%%%%%%  MCB_to_RB_signal  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='A1_axis_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A2_axis_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A3_axis_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A4_axis_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A5_axis_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A6_axis_cmd';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_cmd';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

element_order= {'A1_axis_cmd', 'A2_axis_cmd', 'A3_axis_cmd', 'A4_axis_cmd', 'A5_axis_cmd', 'A6_axis_cmd'};

MCB_to_RB_signal = reorderBus(Bus,element_order);

clear Bus element_number element_order