class mem_base_test extends uvm_test;
	`uvm_component_utils(mem_base_test)
	`NEW_COMP

	mem_env env;
	function void build();
		super.build();
		env=mem_env::type_id::create("env",this);
	endfunction

	function void end_of_elaboration();
		super.end_of_elaboration();
		uvm_top.print_topology();
	endfunction
endclass
