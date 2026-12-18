class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP

task run_phase(uvm_phase phase);
	super.run_phase(phase);
$display("uvm_objection1");
phase.raise_objection(this); 
#50;
phase.drop_objection(this);


$display("uvm_objection2");
phase.raise_objection(this); 
#100;
phase.drop_objection(this);


endtask

endclass	


















