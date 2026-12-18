
class my_agent2 extends uvm_agent;
`uvm_component_utils(my_agent2)
`NEW_COMP

task run();
	$display("agent-2");
	`uvm_info("MSG1","msg-low",UVM_LOW);
	`uvm_info("MSG2","msg-medium",UVM_MEDIUM);
	`uvm_info("MSG3","msg-high",UVM_HIGH);
	`uvm_info("MSG4","msg-full",UVM_FULL);
	`uvm_info("MSG5","msg-debug",UVM_DEBUG);
endtask
endclass


