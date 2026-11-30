class my_com_Y extends uvm_component;
`uvm_component_utils(my_com_Y)
`NEW_COMP
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("com_Y");
endfunction
endclass
