class consumer_B extends uvm_component;
`uvm_component_utils(consumer_B)
`NEW_COMP

uvm_analysis_imp#(seq_item,consumer_B) a_imp_B;
seq_item seq;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
a_imp_B=new("a_imp_B",this);
endfunction


virtual function void write(seq_item seq);
	$display("consumer_B");
`uvm_info(get_type_name(),$sformatf(" Received value = %0h",seq.value),UVM_LOW);
endfunction

endclass
