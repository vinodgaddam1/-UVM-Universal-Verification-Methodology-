class fifo_wr_agent extends uvm_agent;
fifo_wr_drv wr_drv;
fifo_wr_seqr wr_seqr;
`uvm_component_utils(fifo_wr_agent)
`NEW_COMP

function void build();
	super.build();
	wr_drv=fifo_wr_drv::type_id::create("wr_drv",this);
	wr_seqr=fifo_wr_seqr::type_id::create("wr_seqr",this);
endfunction

function void connect();
super.connect();
wr_drv.seq_item_port.connect(wr_seqr.seq_item_export);
endfunction
endclass
