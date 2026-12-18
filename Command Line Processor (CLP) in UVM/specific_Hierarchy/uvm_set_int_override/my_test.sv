class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP
my_env env;
	function void build();
		env=my_env::type_id::create("env",this);
		$display("my_test");
	endfunction
endclass	


















