class my_env extends uvm_env;
	`uvm_component_utils(my_env)
	`NEW_COMP
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("my_env");
		`uvm_error("MSG1","UVM_LOW");
		`uvm_error("MSG2","UVM_MEDIUM");
		`uvm_error("MSG3","UVM_HIGH");
endfunction
endclass 
