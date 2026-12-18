`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "common.sv"
`include "normal_drv.sv"
`include "my_agent2.sv"
`include "my_env.sv"
`include "my_test.sv"
module top;

initial begin
	run_test();
end
endmodule
























