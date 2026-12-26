class fifo_rd_agent extends uvm_agent;
fifo_rd_drv rd_drv;
fifo_rd_seqr rd_seqr;
`uvm_component_utils(fifo_rd_agent)
`NEW_COMP

function void build();
	super.build();
	rd_drv=fifo_rd_drv::type_id::create("rd_drv",this);
	rd_seqr=fifo_rd_seqr::type_id::create("rd_seqr",this);
endfunction

function void connect();
super.connect();
rd_drv.seq_item_port.connect(rd_seqr.seq_item_export);
endfunction
endclass
