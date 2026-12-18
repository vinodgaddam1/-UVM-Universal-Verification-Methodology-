class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP
my_env env;
	function void build();
		env=my_env::type_id::create("env",this);
		$display("my_test");
		`uvm_info("MSG1","UVM_LOW",UVM_LOW);
		`uvm_info("MSG2","UVM_MEDIUM",UVM_MEDIUM);
		`uvm_info("MSG1","UVM_HIGH",UVM_HIGH);
		`uvm_info("MSG1","UVM_FULL",UVM_FULL); //full not print because of my command line have UVM_HIGH
	endfunction
endclass	


















