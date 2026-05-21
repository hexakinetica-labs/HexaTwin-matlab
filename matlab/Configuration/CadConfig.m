%3D model directory

cad_model.directory = "D:\1.NCDrive\0.Hexakinetica\3.Twin\TwinSimulator_KUKA_r900\solidworks\";

cad_model.link_base_name="Base.STEP";
cad_model.link_a1_name="Link1.STEP";
cad_model.link_a2_name="Link2.STEP";
cad_model.link_a3_name="Link3.STEP";
cad_model.link_a4_name="Link4.STEP";
cad_model.link_a5_name="Link5.STEP";
cad_model.link_a6_name="Link6.STEP";

cad_model.link_base_path=cad_model.directory+cad_model.link_base_name;
cad_model.link_a1_path=cad_model.directory+cad_model.link_a1_name;
cad_model.link_a2_path=cad_model.directory+cad_model.link_a2_name;
cad_model.link_a3_path=cad_model.directory+cad_model.link_a3_name;
cad_model.link_a4_path=cad_model.directory+cad_model.link_a4_name;
cad_model.link_a5_path=cad_model.directory+cad_model.link_a5_name;
cad_model.link_a6_path=cad_model.directory+cad_model.link_a6_name;


set_param('DT_Simulator_main/Physical model/KUKAR900/Base/Base','ExtGeomFileName',cad_model.link_base_path);
set_param('DT_Simulator_main/Physical model/KUKAR900/Link1/Link1','ExtGeomFileName',cad_model.link_a1_path);
set_param('DT_Simulator_main/Physical model/KUKAR900/Link2/Link2','ExtGeomFileName',cad_model.link_a2_path);
set_param('DT_Simulator_main/Physical model/KUKAR900/Link3/Link3','ExtGeomFileName',cad_model.link_a3_path);
set_param('DT_Simulator_main/Physical model/KUKAR900/Link4/Link4','ExtGeomFileName',cad_model.link_a4_path);
set_param('DT_Simulator_main/Physical model/KUKAR900/Link5/Link5','ExtGeomFileName',cad_model.link_a5_path);
set_param('DT_Simulator_main/Physical model/KUKAR900/Flange/Flange','ExtGeomFileName',cad_model.link_a6_path);

clear cad_model