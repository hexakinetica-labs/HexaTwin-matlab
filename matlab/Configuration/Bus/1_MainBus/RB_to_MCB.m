%%%%%%%%%%%%%%%%%%%%%%%  RB_to_MCB_signal  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='State';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'Enum: RbState';
Bus.Elements(element_number).Unit='Enum';
element_number=element_number+1;

Bus.Elements(element_number).Name='A1_axis_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A2_axis_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A3_axis_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A4_axis_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A5_axis_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

Bus.Elements(element_number).Name='A6_axis_fb';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'MCB_axis_fb';
Bus.Elements(element_number).Unit='Bus';
element_number=element_number+1;

element_order= {'State', 'A1_axis_fb', 'A2_axis_fb', 'A3_axis_fb', 'A4_axis_fb', 'A5_axis_fb', 'A6_axis_fb'};

RB_to_MCB_signal = reorderBus(Bus,element_order);

clear Bus element_number element_order