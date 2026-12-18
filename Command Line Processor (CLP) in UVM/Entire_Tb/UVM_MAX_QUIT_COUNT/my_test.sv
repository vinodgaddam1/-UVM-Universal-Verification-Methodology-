class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP

	function void build();
		$display("------------------*********COUNT=3*********----------------");
		`uvm_error("MSG1","msg_err1");
		`uvm_error("MSG2","msg_err2");
		`uvm_error("MSG3","msg_err3");
		`uvm_error("MSG4","msg_err4");
		`uvm_error("MSG5","msg_err5");
		`uvm_error("MSG6","msg_err6");


	endfunction
endclass	


















