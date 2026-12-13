class my_env extends uvm_env;
`uvm_component_utils(my_env)
`NEW_COMP

producer pro;
consumer_A con_A;
consumer_B con_B;
consumer_C con_C;

function void build_phase(uvm_phase phase);

	$display("my_env");
	super.build_phase(phase);
	pro=producer::type_id::create("pro",this);
	con_A=consumer_A::type_id::create("con_A",this);
	con_B=consumer_B::type_id::create("con_B",this);
	con_C=consumer_C::type_id::create("con_C",this);
endfunction


function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
pro.a_put.connect(con_A.a_imp_A);
pro.a_put.connect(con_B.a_imp_B);
pro.a_put.connect(con_C.a_imp_C);
endfunction
endclass
