class my_agent_A extends uvm_agent;
`uvm_component_utils(my_agent_A)
`NEW_COMP
my_com_A com_A;
my_com_B com_B;
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	com_A= my_com_A::type_id::create("com_A",this);
	com_B= my_com_B::type_id::create("com_B",this);
	$display("my_agent_A");
endfunction

endclass
