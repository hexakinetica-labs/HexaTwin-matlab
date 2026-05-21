%%%%%%%%%%%%%%%%%%%%%%%  MCB_encoder_fb  %%%%%%%%%%%%%%%%%%%%%%%%%
Bus = Simulink.Bus;
element_number=1;

Bus.Elements(element_number).Name='Value';
Bus.Elements(element_number).Dimensions = 1;
Bus.Elements(element_number).DataType = 'double';
Bus.Elements(element_number).Unit='Deg';
element_number=element_number+1;

element_order= {'Value'};
MCB_encoder_fb = reorderBus(Bus,element_order);

clear Bus element_number element_order element_order