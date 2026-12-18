
class my_agent extends uvm_agent;
`uvm_component_utils(my_agent)
`NEW_COMP


normal_driver normal_drv;
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("my_agent");
	normal_drv=normal_driver::type_id::create("noraml_drv",this);
endfunction
endclass


