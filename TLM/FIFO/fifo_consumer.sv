class fifo_consumer extends  uvm_component;
`uvm_component_utils(fifo_consumer)
`NEW_COMP
fifo_seq_item seq;
uvm_blocking_get_port #(fifo_seq_item) get_port;


function void build_phase(uvm_phase phase);
super.build_phase(phase);
$display("fifo_cosumer");
get_port = new("get_port",this);
endfunction


task run_phase(uvm_phase phase);
	super.run_phase(phase);
	forever begin
		#10;
get_port.get(seq);
`uvm_info(get_type_name(),$sformatf("Receive data = %0h",seq.data),UVM_LOW);




end
endtask
endclass














