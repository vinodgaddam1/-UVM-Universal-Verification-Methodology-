class my_env extends uvm_env;
`uvm_component_utils(my_env)
`NEW_COMP

my_agent_A agent_A;
my_agent_B agent_B;
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	agent_A= my_agent_A::type_id::create("agent_A",this);
	agent_B= my_agent_B::type_id::create("agent_B",this);
	$display("my_env");
endfunction

endclass
