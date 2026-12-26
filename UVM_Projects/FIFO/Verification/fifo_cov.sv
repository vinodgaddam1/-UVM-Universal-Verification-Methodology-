class fifo_cov  extends uvm_subscriber#(fifo_tx);
`uvm_component_utils(fifo_cov)

fifo_tx tx;

covergroup fifo_cg;
coverpoint tx.wr_en{
bins WRITE = {1'b1};
ignore_bins READ = {1'b0};
}
coverpoint tx.rd_en{
ignore_bins WRITE = {1'b0};
bins READ = {1'b1};
}

endgroup
function new(string name ="fifo_cov",uvm_component parent =null);
super.new(name,parent);
fifo_cg=new();
endfunction

function void  write (fifo_tx t);
tx = t;
fifo_cg.sample();
endfunction







endclass
