class my_env extends uvm_env;
`uvm_component_utils(my_env)
`NEW_COMP

producer pro;
consumer_wap con_wap;

function void build_phase(uvm_phase phase);

	$display("my_env");
	super.build_phase(phase);
	pro=producer::type_id::create("pro",this);
	con_wap=consumer_wap::type_id::create("con_wap",this);
endfunction


function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
pro.a_put.connect(con_wap.a_exp);
endfunction
endclass
