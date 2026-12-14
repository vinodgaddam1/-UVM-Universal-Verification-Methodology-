class my_test  extends uvm_test;
`uvm_component_utils(my_test)
`NEW_COMP
my_env env;
function void build_phase(uvm_phase phase);
	$display("my_test");
	super.build_phase(phase);
	env=my_env::type_id::create("env",this);
endfunction

function void end_of_elaboration_phase(uvm_phase phase);
	super.end_of_elaboration_phase(phase);
uvm_top.print_topology();
endfunction

task run_phase(uvm_phase phase);
	super.run_phase(phase);
	phase.raise_objection(this);
	#200;
	phase.drop_objection(this);

endtask
endclass
