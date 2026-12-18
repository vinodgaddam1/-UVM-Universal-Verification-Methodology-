class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP
my_env env;
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		$display("build");
		env=my_env::type_id::create("env",this);
		uvm_resource_db#(int)::set("GLOBLE","DATA",100,null);
	endfunction



endclass	


















