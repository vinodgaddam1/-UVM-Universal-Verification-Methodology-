class fifo_consumer extends  uvm_component;
`uvm_component_utils(fifo_consumer)
`NEW_COMP
fifo_seq_item seq;
uvm_tlm_analysis_fifo #(fifo_seq_item) a_fifo;


function void build_phase(uvm_phase phase);
super.build_phase(phase);
$display("fifo_cosumer");
a_fifo = new("a_fifo",this);
endfunction


task run_phase(uvm_phase phase);
	super.run_phase(phase);
	forever begin
		#10;
a_fifo.get(seq);
`uvm_info(get_type_name(),$sformatf("Receive data = %0h",seq.data),UVM_LOW);




end
endtask
endclass














