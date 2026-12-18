`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "common.sv"
`include "my_agent2.sv"
`include "my_agent1.sv"
`include "my_env.sv"
`include "my_test.sv"
module top;

initial begin
	run_test();
end
endmodule
























