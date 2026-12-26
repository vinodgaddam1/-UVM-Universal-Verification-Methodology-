class fifo_base_test  extends uvm_test;
`uvm_component_utils(fifo_base_test)
`NEW_COMP
fifo_env env;

function void build();
	super.build();
	env= fifo_env::type_id::create("env",this);
endfunction


function void end_of_elaboration();
uvm_factory factory;
	super.end_of_elaboration();
factory = uvm_factory::get();
uvm_top.print_topology();
factory.print(); //it prints all definitions infactory and any changes done in the factory 
endfunction

function void report();
	super.report();
	if(num_matches == 10 && num_mismatches==0)begin
`uvm_info("STATUS",$sformatf("%s Test passed",get_type_name()),UVM_NONE);
end
else begin
`uvm_error("STATUS",$sformatf("%s Test faild | num_matches = %0d | num_mismatches = %0d",get_type_name(),num_matches,num_mismatches));
end
endfunction
endclass

class n_wr_test extends fifo_base_test;
`uvm_component_utils(n_wr_test)
`NEW_COMP
task run_phase(uvm_phase phase);
n_r_seq r_seq=n_r_seq::type_id::create("r_seq");
n_w_seq w_seq=n_w_seq::type_id::create("w_seq");
super.run_phase(phase);
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	w_seq.start(env.wr_ag.wr_seqr);
	r_seq.start(env.rd_ag.rd_seqr);
	phase.drop_objection(this);
endtask
endclass

class fifo_underflow_test extends fifo_base_test;
`uvm_component_utils(fifo_underflow_test)
`NEW_COMP
function void build();
	super.build();
	uvm_resource_db#(int)::set("GLOBLE","num_writes",10,null);
	uvm_resource_db#(int)::set("GLOBLE","num_reads",11,null);
endfunction
task run_phase(uvm_phase phase);
under_r_seq r_seq=under_r_seq::type_id::create("r_seq");
under_w_seq w_seq=under_w_seq::type_id::create("w_seq");
super.run_phase(phase);
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	w_seq.start(env.wr_ag.wr_seqr);
	r_seq.start(env.rd_ag.rd_seqr);
	phase.drop_objection(this);
endtask
endclass


class fifo_overflow_test extends fifo_base_test;
`uvm_component_utils(fifo_overflow_test)
`NEW_COMP
function void build();
	super.build();
	uvm_resource_db#(int)::set("GLOBLE","num_writes",`DEPTH+1,null);
	uvm_resource_db#(int)::set("GLOBLE","num_reads",0,null);
endfunction
task run_phase(uvm_phase phase);
over_r_seq r_seq=over_r_seq::type_id::create("r_seq");
over_w_seq w_seq=over_w_seq::type_id::create("w_seq");
super.run_phase(phase);
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	w_seq.start(env.wr_ag.wr_seqr);
	r_seq.start(env.rd_ag.rd_seqr);
	phase.drop_objection(this);
endtask
endclass

//fifo full test
class fifo_full_test extends fifo_base_test;
`uvm_component_utils(fifo_full_test)
`NEW_COMP
function void build();
	super.build();
	uvm_resource_db#(int)::set("GLOBLE","num_writes",`DEPTH+10,null);
	uvm_resource_db#(int)::set("GLOBLE","num_reads",0,null);
endfunction
task run_phase(uvm_phase phase);
full_r_seq r_seq=full_r_seq::type_id::create("r_seq");
full_w_seq w_seq=full_w_seq::type_id::create("w_seq");
super.run_phase(phase);
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	w_seq.start(env.wr_ag.wr_seqr);
	r_seq.start(env.rd_ag.rd_seqr);
	phase.drop_objection(this);
endtask
endclass

//fifo empty test
class fifo_empty_test extends fifo_base_test;
`uvm_component_utils(fifo_empty_test)
`NEW_COMP
function void build();
	super.build();
	uvm_resource_db#(int)::set("GLOBLE","num_writes",0,null);
	uvm_resource_db#(int)::set("GLOBLE","num_reads",10,null);
endfunction
task run_phase(uvm_phase phase);
empty_r_seq r_seq=empty_r_seq::type_id::create("r_seq");
empty_w_seq w_seq=empty_w_seq::type_id::create("w_seq");
super.run_phase(phase);
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	w_seq.start(env.wr_ag.wr_seqr);
	r_seq.start(env.rd_ag.rd_seqr);
	phase.drop_objection(this);
endtask
endclass




/*
class fifo_wr_rd_test extends fifo_base_test;
`uvm_component_utils(fifo_wr_rd_test)
`NEW_COMP

task run_phase(uvm_phase phase);
	fifo_wr_seq wr_seq;
	fifo_rd_seq rd_seq;
	super.run_phase(phase);
	wr_seq = fifo_wr_seq::type_id::create("wr_seq");
	rd_seq = fifo_rd_seq::type_id::create("rd_seq");
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	wr_seq.start(env.wr_ag.wr_seqr);
	rd_seq.start(env.rd_ag.rd_seqr);
	phase.drop_objection(this);
endtask
endclass


task run_phase(uvm_phase phase);
	fifo_wr_seq wr_seq;
	fifo_rd_seq rd_seq;
	super.run_phase(phase);
	wr_seq = fifo_wr_seq::type_id::create("wr_seq");
	rd_seq = fifo_rd_seq::type_id::create("rd_seq");
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
fork
	wr_seq.start(env.wr_ag.wr_seqr);
	rd_seq.start(env.rd_ag.rd_seqr);
join
	phase.drop_objection(this);
endtask

endclass


//layering
class fifo_5_wr_5_rd_test extends fifo_base_test;
`uvm_component_utils(fifo_5_wr_5_rd_test)
`NEW_COMP

task run_phase(uvm_phase phase);
	fifo_5_wr_5_rd_seq five_seq;
	super.run_phase(phase);
	five_seq = fifo_5_wr_5_rd_seq::type_id::create("five_seq");
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	
	five_seq.start(env.wr_ag.wr_seqr);
//	five_seq.start(env.rd_ag.rd_seqr);
	phase.drop_objection(this);
endtask
endclass

//fifo under_flow test writing 10 reading 11
class fifo_underflow_test extends fifo_wr_rd_test;
`uvm_component_utils(fifo_underflow_test)
`NEW_COMP
function void build();
	super.build();
	//first one is same as reaming test cases like 1,2,3
	uvm_resource_db #(int)::set("GLOBLE","num_writes",10,this);
        //underflow_test
	uvm_resource_db #(int)::set("GLOBLE","num_reads",11,this);
endfunction
endclass



//fifo overflow test  writing depth+1
class fifo_overflow_test extends fifo_wr_rd_test;
`uvm_component_utils(fifo_overflow_test)
`NEW_COMP

function void build();
	super.build();

	uvm_resource_db #(int)::set("GLOBLE","num_writes",`DEPTH+1,this);
	uvm_resource_db #(int)::set("GLOBLE","num_reads",0,this);
endfunction
endclass



//fifo full test
class fifo_full_test extends fifo_wr_rd_test;
`uvm_component_utils(fifo_full_test)
`NEW_COMP

function void build();
	super.build();

	uvm_resource_db #(int)::set("GLOBLE","num_writes",`DEPTH+10,this);
	uvm_resource_db #(int)::set("GLOBLE","num_reads",0,this);
endfunction
endclass


//fifo empty test
class fifo_empty_test extends fifo_wr_rd_test;
`uvm_component_utils(fifo_empty_test)
`NEW_COMP

function void build();
	super.build();

	uvm_resource_db #(int)::set("GLOBLE","num_writes",0,this);
	uvm_resource_db #(int)::set("GLOBLE","num_reads",10,this);
endfunction
endclass



//writes and read are happen parallel add fork join at wr_seq.start()
class fifo_parallel_test extends fifo_wr_rd_test;
`uvm_component_utils(fifo_parallel_test)
`NEW_COMP

function void build();
	super.build();

	uvm_resource_db #(int)::set("GLOBLE","num_writes",50,this);
	uvm_resource_db #(int)::set("GLOBLE","num_reads",50,this);
endfunction
endclass


//test_case 9
class fifo_set_test extends fifo_wr_rd_test;
`uvm_component_utils(fifo_set_test)
`NEW_COMP

function void build();
	super.build();

	uvm_resource_db #(int)::set("GLOBLE","num_writes",100,this);
	uvm_resource_db #(int)::set("GLOBLE","num_reads",100,this);
	uvm_resource_db #(int)::set("GLOBLE","RAND_DELAY",0,this);
endfunction
endclass


class fifo_wr_rd_virtual extends  fifo_base_test;
`uvm_component_utils(fifo_wr_rd_virtual)
`NEW_COMP
task run_phase(uvm_phase phase);
	fifo_wr_rd_vir_seq vir_seq;
	super.run_phase(phase);
	vir_seq = fifo_wr_rd_vir_seq::type_id::create("vir_seq");
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,200);
	vir_seq.start(env.vir);
	phase.drop_objection(this);
endtask

endclass
*/




























































