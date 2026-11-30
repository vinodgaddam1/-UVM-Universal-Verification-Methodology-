class my_com_X extends uvm_component;
`uvm_component_utils(my_com_X)
`NEW_COMP
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("com_X");
endfunction
endclass
