class consumer extends uvm_component;
`uvm_component_utils(consumer)
`NEW_COMP
uvm_analysis_imp#(seq_item,consumer) a_imp;

seq_item seq;



function void build_phase(uvm_phase phase);
super.build_phase(phase);
a_imp=new("a_imp",this);
endfunction

 function void write(seq_item seq);
	$display("consumer");
`uvm_info(get_type_name(),$sformatf(" Received value = %0d",seq.value),UVM_LOW);
endfunction
endclass
