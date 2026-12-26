class fifo_env extends uvm_env;
`uvm_component_utils(fifo_env)
`NEW_COMP
fifo_mon mon;
fifo_cov cov;
fifo_wr_agent wr_ag;
fifo_rd_agent rd_ag;
fifo_vir  vir;
fifo_scb scb;

function void build();
	super.build();
	scb=fifo_scb::type_id::create("scb",this);
	
	mon=fifo_mon::type_id::create("mon",this);

	cov=fifo_cov::type_id::create("cov",this);

	wr_ag=fifo_wr_agent::type_id::create("wr_ag",this);

	rd_ag=fifo_rd_agent::type_id::create("rd_ag",this);
	
	vir=fifo_vir::type_id::create("vir",this);

endfunction


function void connect();
	super.connect();
	mon.ap_port.connect(cov.analysis_export);

	mon.ap_port.connect(scb.analysis_export);
      vir.wr_seqr_i = wr_ag.wr_seqr;
      vir.rd_seqr_i = rd_ag.rd_seqr;
endfunction
endclass
















