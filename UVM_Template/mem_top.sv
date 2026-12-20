`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;


`include "mem.sv"
`include "mem_common.sv"
`include "mem_tx.sv"
`include "mem_drv.sv"
`include "mem_mon.sv"
`include "mem_sbd.sv"
`include "mem_sub.sv"
`include "mem_seqr.sv"
`include "mem_agent.sv"
`include "mem_env.sv"
`include "mem_test_lib.sv"
module top;
initial begin
	run_test("mem_base_test");
end
endmodule
