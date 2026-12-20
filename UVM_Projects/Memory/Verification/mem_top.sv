`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;


`include "mem.sv"
`include "mem_common.sv"
`include "mem_tx.sv"
`include "mem_intrf.sv"
`include "mem_seq.sv"
`include "mem_drv.sv"
`include "mem_mon.sv"
`include "mem_sbd.sv"
`include "mem_sub.sv"
`include "mem_seqr.sv"
`include "mem_agent.sv"
`include "mem_env.sv"
`include "mem_test_lib.sv"

module top;

bit clk,rst;

mem_interface pif(clk,rst);

memory dut(
             .clk(pif.clk),
             .rst(pif.rst),
             .addr(pif.addr),
             .wdata(pif.wdata),
             .rdata(pif.rdata),
             .valid(pif.valid),
             .ready(pif.ready),
             .wr_rd(pif.wr_rd)
);

always #5 clk=~clk;

initial begin
clk=0;
rst=1;
repeat(2) @(posedge clk);
rst=0;
end
initial begin
uvm_resource_db#(virtual mem_interface)::set("GLOBLE","VIF",pif,null);
	run_test("");
end
endmodule
