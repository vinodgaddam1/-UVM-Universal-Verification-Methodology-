class my_agent1 extends uvm_agent;
`uvm_component_utils(my_agent1)
`NEW_COMP
task run();
	//super.run_phase(phase);

//	phase.raise_objection(this);
	$display("agent-1");
	`uvm_info("MSG1","msg-low",UVM_LOW);
	`uvm_info("MSG2","msg-medium",UVM_MEDIUM);
	`uvm_info("MSG3","msg-high",UVM_HIGH);
	`uvm_info("MSG4","msg-full",UVM_FULL);
	`uvm_info("MSG5","msg-debug",UVM_DEBUG);
   //`uvm_info("PATH", $sformatf("My path = %s", get_full_name()), UVM_LOW)
//	phase.drop_objection(this);
endtask
endclass


/*

# UVM_INFO @ 0: reporter [RNTST] Running test my_test...
# my_test
# UVM_INFO my_test.sv(8) @ 0: uvm_test_top [MSG1] UVM_LOW
# UVM_INFO my_test.sv(9) @ 0: uvm_test_top [MSG2] UVM_MEDIUM
# UVM_INFO my_test.sv(10) @ 0: uvm_test_top [MSG1] UVM_HIGH
# my_env
# agent-2
# UVM_INFO my_agent2.sv(8) @ 0: uvm_test_top.env.ag2 [MSG1] msg-low
# UVM_INFO my_agent2.sv(9) @ 0: uvm_test_top.env.ag2 [MSG2] msg-medium
# UVM_INFO my_agent2.sv(10) @ 0: uvm_test_top.env.ag2 [MSG3] msg-high
# agent-1
# UVM_INFO my_agent1.sv(9) @ 0: uvm_test_top.env.ag1 [MSG1] msg-low
# UVM_INFO my_agent1.sv(10) @ 0: uvm_test_top.env.ag1 [MSG2] msg-medium
# UVM_INFO my_agent1.sv(11) @ 0: uvm_test_top.env.ag1 [MSG3] msg-high
# UVM_INFO my_agent1.sv(12) @ 0: uvm_test_top.env.ag1 [MSG4] msg-full
*/




