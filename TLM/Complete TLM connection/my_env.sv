class my_env extends uvm_env;
`uvm_component_utils(my_env)
`NEW_COMP
my_producer pro;
my_consumer con;


function void build_phase(uvm_phase phase);
	super.build_phase(phase);
pro=my_producer::type_id::create("pro",this);
con=my_consumer::type_id::create("con",this);
endfunction


function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);

	//connect convert to consumer  C and D
pro.convert.put_port.connect(con.con_fifo.put_export);	
endfunction

task run_phase(uvm_phase phase);
	super.run_phase(phase);
	phase.raise_objection(this);
	#100;
	phase.drop_objection(this);
endtask
endclass
