class producer extends uvm_component;
`uvm_component_utils(producer)
`NEW_COMP
uvm_blocking_get_imp#(int,producer) tlm_imp;
function void build_phase(uvm_phase phase);
super.build_phase(phase);
tlm_imp=new("tlm_imp",this);
endfunction

task get(output int value);
	value =100;
	`uvm_info("PRODUCER",$sformatf("value = %0d",value),UVM_LOW);
endtask
endclass
