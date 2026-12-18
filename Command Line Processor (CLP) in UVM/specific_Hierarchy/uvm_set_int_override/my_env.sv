class my_env extends uvm_env;
	`uvm_component_utils(my_env)
	`NEW_COMP
	my_agent ag1;
function void build();
	$display("my_env");
	ag1= my_agent::type_id::create("ag1",this);
endfunction
endclass 
