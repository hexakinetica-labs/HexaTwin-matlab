classdef classBusBuilder

    methods(Static)


        % Following properties of 'maskInitContext' are available to use:
        %  - BlockHandle
        %  - MaskObject
        %  - MaskWorkspace - Use get/set APIs to work with mask workspace.
        function MaskInitialization(maskInitContext)


        end




        function bus_name(callbackContext)

        end

        function update(callbackContext)

            disp('update button callback triggered');
            % delete_all
            % delete_block("*");
            % modelName=[char(gcs), '/bus_builder'];
            modelName = char(gcb);
            is_non_virtual='yes';

            Simulink.SubSystem.deleteContents(modelName);
            maskobj = Simulink.Mask.get(modelName);

            bus_name=maskobj.getParameter("bus_name").Value
            busName = string(bus_name);
            gcs
            %"*****"
            if(strcmp(busName,"nodata"))
                %"----"
                return;
            end
            % Check if the specified bus exists in the workspace
            if ~evalin('base', sprintf('exist(''%s'', ''var'')', busName))
                error('Bus %s not found in the workspace.', busName);
            end


            % Get the bus object from the workspace
            busObject = evalin('base', busName);


            % open_system(new_system(modelName));

            % Add a Bus Creator block to rebuild the bus
            %"***1**"
            add_block('simulink/Commonly Used Blocks/Bus Creator', [modelName '/BusCreator'], 'Position', [750, 250, 760, 1000]);
            %"***2**"
            set_param([modelName '/BusCreator'], 'BusObject', busName, 'UseBusObject', 'on');
            number_of_elements_in_bus=size(busObject.Elements);
            number_of_elements_in_bus=num2str(number_of_elements_in_bus(1));
            set_param([modelName '/BusCreator'], 'Inputs',  number_of_elements_in_bus);
            set_param([modelName '/BusCreator'], 'InheritFromInputs',  'off');
            set_param([modelName '/BusCreator'], 'NonVirtualBus',  is_non_virtual);
            %"***3**"
            % Create an Inport block for each signal in the bus
            for i = 1:length(busObject.Elements)
                n=i;
                signalName = busObject.Elements(i).Name;
                input_block_name= signalName;
                %[left top right bottom]
                add_block('built-in/Inport', [modelName '/' input_block_name],'Position', [150, 70*n, 200, 70*n+30]);

                %add_block('Simulink/Commonly Used Blocks/Data Type Conversion', [modelName '/' 'convert'], 'Position', [60, 60*i, 100, 50*i+30]);
                % "***4**"
                getBusElementDataType(busName,signalName)
                %      "***5**"
                if ~contains(getBusElementDataType(busName,signalName), 'Bus')
                    convertion_block_name="Data_Type_Conversion_"+signalName;
                    %convertion_block_name
                    conversion_block_path=modelName+"/"+convertion_block_name;
                    add_block('simulink/Commonly Used Blocks/Data Type Conversion',  conversion_block_path, 'Position', [350, 70*n, 400, 70*n+30]);

                    set_param( conversion_block_path, 'OutDataTypeStr',  getBusElementDataType(busName,signalName));
                    add_line(modelName, [input_block_name '/1'], convertion_block_name+"/1");

                    % "***6**"
                    reshape_block_name="Reshape_"+signalName;
                    reshape_block_path=modelName+"/"+reshape_block_name;
                    add_block('simulink/Math Operations/Reshape',  reshape_block_path, 'Position', [550, 70*n, 600, 70*n+30]);
                    set_param( reshape_block_path, 'OutputDimensionality',  'Customize');
                    % "***7**"
                    string(getBusElementDimensions(busName,signalName))
                    set_param( reshape_block_path, 'OutputDimensions',  "["+num2str(getBusElementDimensions(busName,signalName))+"]");
                    add_line(modelName, convertion_block_name+"/1", reshape_block_name+"/1");
                    % "***8**"
                    add_line(modelName, reshape_block_name+"/1", ['BusCreator/' num2str(i)]);
                else
                    %"***9**"
                    %bypass the bus signal directly to bus creator
                    add_line(modelName, [input_block_name '/1'], ['BusCreator/' num2str(i)]);
                end


            end

            %output_port_name=busName+'_out';
            output_port_name=busName;
            output_data_type='Bus: '+ busName;

            add_block('built-in/Outport', modelName+"/"+output_port_name , 'Position', [850, 350, 880, 400]);
            set_param(modelName+"/"+output_port_name, 'OutDataTypeStr', output_data_type );

            add_line(modelName, 'BusCreator/1', output_port_name+"/1");
        end
    end
end