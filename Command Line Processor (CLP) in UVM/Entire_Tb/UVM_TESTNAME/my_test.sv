class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP

	function void build();
		$display("my_test");
	endfunction
endclass	



class my_reset extends uvm_test;
	`uvm_component_utils(my_reset)
	`NEW_COMP

	function void build();
		$display("my_reset");
	endfunction
endclass	

















