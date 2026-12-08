class my_env extends uvm_env;
`uvm_component_utils(my_env)
`NEW_COMP

producer pro;
consumer con;
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	pro=producer::type_id::create("pro",this);
	con=consumer::type_id::create("con",this);
endfunction

function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
con.tlm_get.connect(pro.tlm_imp);
endfunction
endclass
