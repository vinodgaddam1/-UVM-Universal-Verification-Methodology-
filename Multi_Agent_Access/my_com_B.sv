class my_com_B extends uvm_component;
`uvm_component_utils(my_com_B)
`NEW_COMP
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("com_B");
endfunction
endclass
