class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		$display("build");
	endfunction

:	function void connect();
	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		$display("elaboration");
	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		$display("connect");
	endfunction
endclass	


















