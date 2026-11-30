class my_test extends uvm_test;
my_env env;
	`uvm_component_utils(my_test)

	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

	 

		env=my_env::type_id::create("env",this);
	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		uvm_top.print_topology();
	endfunction
	
endclass


























