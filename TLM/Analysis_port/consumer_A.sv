class consumer_A extends uvm_component;
`uvm_component_utils(consumer_A)
`NEW_COMP
uvm_analysis_imp#(seq_item,consumer_A) a_imp_A;

seq_item seq;



function void build_phase(uvm_phase phase);
super.build_phase(phase);
a_imp_A=new("a_imp_A",this);
endfunction

virtual function void write(seq_item seq);
	$display("consumer_A");
`uvm_info(get_type_name(),$sformatf(" Received value = %0h",seq.value),UVM_LOW);
endfunction
endclass
