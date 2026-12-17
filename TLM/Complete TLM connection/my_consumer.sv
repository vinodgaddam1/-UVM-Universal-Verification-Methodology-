class my_consumer extends uvm_component;
`uvm_component_utils(my_consumer)
`NEW_COMP
my_driver apb_drv;

uvm_tlm_fifo #(my_apb_tx) con_fifo;

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
con_fifo = new("con_fifo",this);
apb_drv = my_driver::type_id::create("apb_drv",this);
endfunction


function void connect_phase(uvm_phase phase);
super.connect_phase(phase);

//driver to fifo
apb_drv.get_port.connect(con_fifo.get_export);
endfunction

endclass

