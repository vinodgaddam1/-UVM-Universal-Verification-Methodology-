class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP
my_env env;
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		env=my_env::type_id::create("env",this);
		$display("my_test");
		`uvm_info("MSG1","UVM_LOW",UVM_LOW);
		`uvm_error("MSG2","UVM_MEDIUM");
		`uvm_error("MSG3","UVM_HIGH");
		`uvm_error("MSG4","UVM_FULL");
endfunction
endclass	


















