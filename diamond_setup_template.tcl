set current_path "C:/fpga/soc_sensor_control_v1"

cd $current_path

set diamond_project "C:/fpga/soc_sensor_control_v1/soc_sensor_control_v1.ldf"

set DEVICE "LFE5U-45F-6BG381C"

set DESIGN "soc_sensor_control_v1"

set LPF_FILE "C:/fpga/soc_sensor_control_v1/soc_sensor_control_v1.lpf"

prj_project open $diamond_project
prj_src add "C:/fpga/soc_sensor_control_v1/soc_sensor_control_v1/lib/luanmenezesdev/ip/led_logic0/1.0.1/rtl/led_logic0.v"


prj_impl option HDL_KEYFILE {key_data.dat}
prj_strgy set_value -strategy Strategy1 {bd_cmdline_args=-ip "a" -ic "b"}
prj_impl option top {soc_sensor_control_v1}
prj_strgy set_value -strategy Strategy1 {bd_mem_init_file_path=C:\fpga\soc_sensor_control_v1\soc_sensor_control_v1\lib\latticesemi.com\ip\system0\2.5.1}

prj_strgy set_value -strategy Strategy1 {par_place_iterator=10} {par_stop_zero=True}

prj_project save

