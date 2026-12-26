`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;
`include "ays_fifo.v"
`include "fifo_common.sv"
`include "fifo_intf.sv"
`include "fifo_tx.sv"
`include "fifo_asser.sv"

`include "fifo_rd_seqr.sv"
`include "fifo_wr_seqr.sv"
`include "fifo_vir.sv"

`include "fifo_seq.sv"

`include "fifo_rd_drv.sv"
`include "fifo_wr_drv.sv"

`include "fifo_mon.sv"
`include "fifo_cov.sv"

`include "rd_agent.sv"
`include "wr_agent.sv"
`include "fifo_sbd.sv"
`include "fifo_env.sv"
`include "fifo_test_lib.sv"


module top;
//step-1
reg wr_clk,rd_clk,rst;

//Normaly we have to interfac's wr_clk & rd_clk interface rather here we using
//one interface  

//step-4
fifo_intf fifo_pif(wr_clk,rd_clk,rst);

//step-5 inst's  function call recoding 
asy_fifo dut(
   .wr_clk(fifo_pif.wr_clk),
   .rd_clk(fifo_pif.rd_clk),
   .rst(fifo_pif.rst),
   .wr_en(fifo_pif.wr_en),
   .rd_en(fifo_pif.rd_en),
   .wdata(fifo_pif.wdata),
   .rdata(fifo_pif.rdata),
   .empty(fifo_pif.empty),
   .full(fifo_pif.full),
   .overflow(fifo_pif.overflow),
   .underflow(fifo_pif.underflow)
);



assertion uut(
                  .wr_clk(fifo_pif.wr_clk),
                  .rd_clk(fifo_pif.rd_clk),
                  .rst(fifo_pif.rst),
                  .wdata(fifo_pif.wdata),
                  .wr_en(fifo_pif.wr_en),
                  .full(fifo_pif.wr_en),
                  .empty(fifo_pif.empty),
                  .overflow(fifo_pif.overflow),
                  .underflow(fifo_pif.underflow),
                  .rd_en(fifo_pif.rd_en),
                  .rdata(fifo_pif.rdata)

);

//(fifo_pif.underflow)step-2
always begin #5 wr_clk=~wr_clk; end
always  begin #7 rd_clk=~rd_clk; end
initial begin
	wr_clk=0;
	rd_clk=0;
end

//step-3
initial begin
rst = 0;
repeat(2) @(posedge wr_clk);
rst = 1;
end

//step-6

//step-7 store into resource db
initial begin
uvm_resource_db#(virtual fifo_intf)::set("GLOBLE","VIF",fifo_pif,null);
	run_test("");
end
endmodule































