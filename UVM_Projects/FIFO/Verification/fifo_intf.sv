//step-9

interface fifo_intf (input bit wr_clk,rd_clk,rst);

    bit [`WIDTH-1:0] wdata;
    bit wr_en;
    bit  full;
    bit  overflow;

    bit  [`WIDTH-1:0] rdata;
    bit rd_en;
    bit  empty;
    bit  underflow;
endinterface




























