class mem_sub extends uvm_subscriber#(mem_tx);
`uvm_component_utils(mem_sub)
mem_tx tx;
covergroup mem_cg;
coverpoint tx.addr{
option.auto_bin_max=32;
}
coverpoint tx.wr_rd{
bins WRITE={1'b1};
bins READ={1'b0};
}
endgroup

function new(string name="",uvm_component parent=null); 
super.new(name,parent); 
mem_cg=new();
endfunction
function void write(mem_tx t);
tx =t;
mem_cg.sample();
endfunction
endclass
