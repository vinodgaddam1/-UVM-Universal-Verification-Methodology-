class my_producer extends uvm_component;
`uvm_component_utils(my_producer)
`NEW_COMP

//producer contain stim and fifo and convert
my_stim stim;
my_convert convert;

uvm_tlm_fifo  #(my_mem_tx) pro_fifo;

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	pro_fifo = new("pro_fifo",this);
	stim=my_stim::type_id::create("stim",this);
	convert=my_convert::type_id::create("convert",this);
endfunction


function void connect_phase(uvm_phase phase);
super.connect_phase(phase);//stim and convert
//connect stim to fifo
stim.put_port.connect(pro_fifo.put_export);
//connect convert to fifo
convert.get_port.connect(pro_fifo.get_export);
endfunction

endclass






























