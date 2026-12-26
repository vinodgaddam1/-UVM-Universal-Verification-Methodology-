module assertion(wr_clk,rd_clk,rst,wdata,wr_en,full,empty,overflow,underflow,rd_en,rdata);
    input wr_clk,rd_clk,rst;
    input [`WIDTH-1:0] wdata;
    input wr_en;
    input full;
    input overflow;

    input  [`WIDTH-1:0] rdata;
    input rd_en;
    input empty;
    input underflow;
int count;
//1:FIFO should not write when FULL
property fifo_full;
@(posedge wr_clk) disable iff(!rst)
(full && wr_en) |=> $stable(rdata);
endproperty
assert property (fifo_full)
else`uvm_error ("ASS-1","ASSERTION-1 is FAIL")


//2:FIFO should not read when empty
property fifo_empty;
@(posedge wr_clk) disable iff(!rst)
(empty && rd_en) |=> $stable(rdata);
endproperty
assert property (fifo_empty)
else`uvm_error ("ASS-2","ASSERTION-2 is FAIL")


//3:FULL flag is should be assertedwhen fifo reaches max depth
property fifo_max;
@(posedge wr_clk) disable iff(!rst)
(count ==`DEPTH) |-> full;
endproperty
assert property (fifo_max)
else`uvm_error ("ASS-3","ASSERTION-3 is FAIL")

//reset 
property fifo_rst;
@(posedge wr_clk) (rst==1'b0) |->({wdata,wr_en,rd_en,full,empty,rdata}=='0);
endproperty
assert property  (fifo_rst)
else`uvm_error ("ASS-4","ASSERTION-4 is FAIL")

//known value
property fifo_known;
@(posedge wr_clk) (!$isunknown({wdata,wr_en,rd_en,full,empty,rdata}));
endproperty
assert property  (fifo_known)
else`uvm_error ("ASS-5","ASSERTION-5 is FAIL")
endmodule







































