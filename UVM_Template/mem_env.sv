class mem_env extends uvm_env;
`uvm_component_utils(mem_env)
`NEW_COMP

mem_sbd sbd;
mem_agent ag;
function void build();
	super.build();
	sbd=mem_sbd::type_id::create("sbd",this);
        ag=mem_agent::type_id::create("ag",this);
endfunction
endclass
