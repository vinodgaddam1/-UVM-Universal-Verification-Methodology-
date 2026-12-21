module mem_assertion(clk,rst,wr_rd,wdata,rdata,ready,valid,addr);
input clk, rst, wr_rd;
input [`WIDTH-1:0] wdata;
input [`ADDR_WIDTH-1:0] addr;
input [`WIDTH-1:0] rdata;
input ready, valid;
// Reset assertion
property reset;
    @(posedge clk)
    (rst == 1'b1) |-> 
    ({wr_rd,wdata,valid,ready,rdata,addr} == '0);
endproperty
assert property(reset)
else `uvm_error("RESET","Assertion failed")
// Unknown value assertion
property known;
    @(posedge clk)
    (!$isunknown({wr_rd,rdata,wdata,valid,ready,addr}));
endproperty

assert property(known)
else `uvm_error("KNOWN","Assertion failed")

// Handshaking assertion
property handshaking;
    @(posedge clk)
    (valid == 1'b1) |=> (ready == 1'b1);
endproperty

assert property(handshaking)
else `uvm_error("HANDSHAKING","Assertion failed")
// Write stability assertion
property write_stable;
    @(posedge clk)
    ((wr_rd == 1'b1) && (!ready))
    |=> $stable({wr_rd,addr,wdata});
endproperty

assert property(write_stable)
else `uvm_error("WRITE_STABLE","Assertion failed")

endmodule
