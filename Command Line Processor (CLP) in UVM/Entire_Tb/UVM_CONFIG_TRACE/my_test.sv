class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP
my_env env;
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		$display("build");
		env=my_env::type_id::create("env",this);
		uvm_config_db#(int)::set(null,"*","data",100);
	endfunction



endclass	


















