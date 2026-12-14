class consumer_wap extends uvm_component;
`uvm_component_utils(consumer_wap)
`NEW_COMP
uvm_analysis_export#(seq_item) a_exp;

seq_item seq;
consumer con;


function void build_phase(uvm_phase phase);
super.build_phase(phase);
a_exp=new("a_exp_A",this);
con =consumer::type_id::create("con",this);
endfunction


function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	a_exp.connect(con.a_imp);
endfunction
endclass
