class fifo_producer extends  uvm_component;
`uvm_component_utils(fifo_producer)
`NEW_COMP
fifo_seq_item seq;
uvm_blocking_put_port #(fifo_seq_item) put_port;


function void build_phase(uvm_phase phase);
super.build_phase(phase);
$display("fifo_producer");
put_port = new("put_port",this);
endfunction


task run_phase(uvm_phase phase);
	super.run_phase(phase);
	repeat(1)begin
		#10;
seq = fifo_seq_item::type_id::create("seq",this);
assert(seq.randomize());
`uvm_info(get_type_name(),$sformatf("sent data = %0h",seq.data),UVM_LOW);

put_port.put(seq);
end
endtask
endclass
