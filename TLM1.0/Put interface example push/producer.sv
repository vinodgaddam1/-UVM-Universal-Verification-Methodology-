class producer extends uvm_component;
int value = 9;
uvm_blocking_put_port#(int)tlm_put;
`uvm_component_utils(producer)
`NEW_COMP

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
tlm_put = new("tlm_put",this);
endfunction

task run_phase(uvm_phase phase);
super.run_phase(phase);
`uvm_info("PRODUCER",$sformatf("Value = %0d",value),UVM_LOW);
tlm_put.put(value);
//tlm_put.try_put(30);
//tlm_put.can_put();
endtask
endclass


