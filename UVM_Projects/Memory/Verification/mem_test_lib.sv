class mem_base_test extends uvm_test;
	`uvm_component_utils(mem_base_test)
	`NEW_COMP
	mem_env env;
	function void build();
		super.build();
		env=mem_env::type_id::create("env",this);
	endfunction

	function void end_of_elaboration();
                uvm_factory factory = uvm_factory::get();
		super.end_of_elaboration();
		uvm_top.print_topology();
                factory.print();
	endfunction

function void report();
super.report();
if(common::num_matches==`N && common::num_mismatches==0)begin
`uvm_info("STATUS",$sformatf("%0s Test Passed Matches = %0d",get_type_name(),common::num_matches),UVM_NONE)
end
else begin
`uvm_info("STATUS",$sformatf("%0s Test Faild Matches = %0d | Mismatches = %0d",get_type_name(),common::num_matches,common::num_mismatches),UVM_NONE)
end
endfunction
endclass

//1 write 1 read
class mem_wr_test extends mem_base_test;
	`uvm_component_utils(mem_wr_test)
	`NEW_COMP
mem_wr_seq wr_seq;
task run_phase(uvm_phase phase);
wr_seq=mem_wr_seq::type_id::create("wr_seq");
super.run_phase(phase);
phase.raise_objection(this);
phase.phase_done.set_drain_time(this,200);
wr_seq.start(env.ag.seqr);
phase.drop_objection(this);
endtask
endclass

class mem_n_test extends mem_base_test;
	`uvm_component_utils(mem_n_test)
	`NEW_COMP
mem_n_seq n_seq;
task run_phase(uvm_phase phase);
n_seq=mem_n_seq::type_id::create("n_seq");
super.run_phase(phase);
phase.raise_objection(this);
phase.phase_done.set_drain_time(this,200);
n_seq.start(env.ag.seqr);
phase.drop_objection(this);
endtask
endclass

