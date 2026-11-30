class my_agent_B extends uvm_agent;
`uvm_component_utils(my_agent_B)
`NEW_COMP
my_com_X com_X;
my_com_Y com_Y;
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	com_X= my_com_X::type_id::create("com_X",this);
	com_Y= my_com_Y::type_id::create("com_Y",this);
	$display("my_agent_B");
endfunction
endclass
