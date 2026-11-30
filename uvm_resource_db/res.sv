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
run_test("my_test");
end
endmodule


















































