class my_test extends uvm_test;
	`uvm_component_utils(my_test)
	`NEW_COMP

task run_phase(uvm_phase phase);
	super.run_phase(phase);
/*
	$display("**********************----Texecution <= Ttimeout----************************");
phase.raise_objection(this); 
#1000; //time execution = 1000  and Ttimeout is 2000  1000<=2000  //execute normaly (1000 ns)
phase.drop_objection(this);

*/	
$display("**********************----Texecution <= Ttimeout----************************");
phase.raise_objection(this); 
#2000; //time execution = 2000  and Ttimeout is 1000  2000 <= 1000  //the simulation terminate at 1000ns   (1000 ns)
phase.drop_objection(this);

endtask
endclass	


















