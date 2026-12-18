class normal_driver extends uvm_driver;
`uvm_component_utils(normal_driver)
`NEW_COMP

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("normal_driver");
`uvm_info(get_full_name(),$sformatf("Inside normal_driver"),UVM_LOW)
endfunction
endclass


class special_driver extends  normal_driver;
`uvm_component_utils(special_driver)
`NEW_COMP
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("special_driver");
`uvm_info(get_full_name(),$sformatf("Inside special_driver"),UVM_LOW)
endfunction
endclass
