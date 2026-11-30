`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "common.sv"
`include "my_com_Y.sv"
`include "my_com_X.sv"
`include "my_com_B.sv"
`include "my_com_A.sv"
`include "agent_B.sv"
`include "agent_A.sv"
`include "my_env.sv"
`include "test.sv"
module top;
initial begin
	//CASE-1
	//uvm_config_db#(int)::set(uvm_root::get(),"uvm_test_top.env.agent_A.*","data",500);
	//CASE-2 setting config_db getting resource_db 
	uvm_config_db#(int)::set(uvm_root::get(),"uvm_test_top.env.agent_A.*","data",500);
	run_test("my_test");
end
endmodule

/*
# -------------------------------------
# Name          Type        Size  Value
# -------------------------------------
# uvm_test_top  my_test     -     @338 
#   env         my_env      -     @351 
#     agent_A   my_agent_A  -     @360 
#       com_A   my_com_A    -     @379 
#       com_B   my_com_B    -     @388 
#     agent_B   my_agent_B  -     @369 
#       com_X   my_com_X    -     @403 
#       com_Y   my_com_Y    -     @412 
# -------------------------------------

*/





























