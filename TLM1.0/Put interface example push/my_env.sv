class my_env extends uvm_env;
producer pro;
consumer con;
`uvm_component_utils(my_env)
`NEW_COMP
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	pro=producer::type_id::create("pro",this);
	con=consumer::type_id::create("con",this);
endfunction



function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	pro.tlm_put.connect(con.tlm_imp);//consumer is slaver and producer is maters	
endfunction
endclass

