class my_env extends uvm_env;
	`uvm_component_utils(my_env)
	`NEW_COMP
	my_agent1 ag1;
	my_agent2 ag2;
function void build();
	$display("my_env");
	ag1= my_agent1::type_id::create("ag1",this);
	ag2= my_agent2::type_id::create("ag2",this);
endfunction
endclass 
