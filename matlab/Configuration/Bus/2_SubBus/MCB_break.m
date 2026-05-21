%%%%%%%%%%%%%%%%%%%%%%%  MCB_break_cmd  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='State';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'Enum: BreakState';
Bus.Elements(element_number).Unit='Enum';
element_number=element_number+1;

element_order= {'State'};
MCB_break_cmd = reorderBus(Bus,element_order);

clear Bus element_number

%%%%%%%%%%%%%%%%%%%%%%%  MCB_break_fb  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='State';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'Enum: BreakState';
Bus.Elements(element_number).Unit='Enum';
element_number=element_number+1;

element_order= {'State'};
MCB_break_fb = reorderBus(Bus,element_order);

clear Bus element_number