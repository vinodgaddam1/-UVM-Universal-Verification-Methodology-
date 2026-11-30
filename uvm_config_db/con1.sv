`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "common.sv"
`include "my_drv.sv"
`include "my_agent.sv"
`include "my_env.sv"
`include "my_test.sv"
module top;
initial begin
	//case-2  geting driver
//	uvm_config_db#(int)::set(uvm_root::get(),"uvm_test_top.env.agent.*","data",200);
//	case-3
//	uvm_config_db#(int)::set(uvm_root::get(),"uvm_test_top.env.agent.*","data",800);
	uvm_config_db#(int)::set(uvm_root::get(),"uvm_test_top.env.agent.*","data",1000);
run_test("my_test");
end
endmodule


