class fifo_base_seq extends uvm_sequence #(fifo_tx);
`uvm_object_utils(fifo_base_seq)
`NEW_OBJ
//case-4
int num_reads;
int num_writes;
task pre_body();
	if(starting_phase !=null)begin
		starting_phase.raise_objection(this);
	`uvm_info("SEQ","Sequence Started",UVM_LOW)
end
endtask
task post_body();
	if(starting_phase !=null)begin
		starting_phase.drop_objection(this);
	`uvm_info("SEQ","Sequence Completed",UVM_LOW)
end
endtask
endclass


/*
//sequence layring
class fifo_wr_seq extends fifo_base_seq;
`uvm_object_utils(fifo_wr_seq)
`NEW_OBJ
//rand bit [3:0] wr_set;
// bit [3:0] rand_delay_f;
fifo_tx req;
task body();
        //case-1,2,3
	//repeat (`NUM_WR_RD) begin
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_writes",num_writes,this))
begin
`uvm_error("WRITE","num_writes not found")
end
	repeat (num_writes) begin
//`uvm_do_with(req,{req.wr_en==1;req.rd_en==0;})
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0; req.wr_delay==0;})
//	uvm_resource_db #(int)::read_by_name("GLOBLE","RAND_DELAY",rand_delay_f,this);
/*	repeat(num_writes)begin
//`uvm_do_with(req,{req.wr_en==1;req.rd_en==0; req.wr_delay==0;});
if(rand_delay_f==1) begin
	this.randomize();
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0; req.wr_delay==wr_set;})
end
else begin
       	wr_set = 0;
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0; req.wr_delay==wr_set;})
end
`uvm_info("WRITE_SEQ",  $sformatf("WRITE DATA = %0h", req.data),UVM_MEDIUM)
end
endtask
endclass


class fifo_rd_seq extends fifo_base_seq;
`uvm_object_utils(fifo_rd_seq)
`NEW_OBJ
//rand bit [3:0] rd_set;
//bit [3:0] rand_delay_f;
fifo_tx req;
task body();
	//case-1,2,3
//	repeat (`NUM_WR_RD)begin
	if(!uvm_resource_db #(int)::read_by_name("GLOBLE","num_reads",num_reads,this))
begin
`uvm_error("WRITE","num_reads not found")
end
	repeat (num_reads)begin
//`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;})
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;req.rd_delay==0;})
	/*uvm_resource_db #(int)::read_by_name("GLOBLE","RAND_DELAY",rand_delay_f,this);
	repeat (num_reads)begin
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;req.rd_delay==0;});
if(rand_delay_f == 1) begin
   this.randomize();
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;req.rd_delay==rd_set;})
end
else begin 
	rd_set = 0;
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;req.rd_delay==rd_set;})
end
`uvm_info("READ_SEQ","Read request generated",UVM_MEDIUM)
 end
endtask
endclass

//5_wr_5_rd
class fifo_5_wr_5_rd_seq extends fifo_base_seq;
`uvm_object_utils(fifo_5_wr_5_rd_seq)
`NEW_OBJ
fifo_wr_seq wr_seq;
fifo_rd_seq rd_seq;
task body();
	repeat (5)begin
		`uvm_do(wr_seq);
	end
	repeat (5)begin
		`uvm_do(rd_seq);
	end

endtask
endclass


class fifo_wr_rd_vir_seq extends uvm_sequence;
`uvm_object_utils(fifo_wr_rd_vir_seq)
`NEW_OBJ
`uvm_declare_p_sequencer(fifo_vir)
task body();
fifo_wr_seq wr_seq;
fifo_rd_seq rd_seq;
fork
`uvm_do_on(wr_seq,p_sequencer.wr_seqr_i)
`uvm_do_on(rd_seq,p_sequencer.rd_seqr_i)
join
endtask                                                         
endclass


*/

class n_w_seq extends fifo_base_seq;
`uvm_object_utils(n_w_seq)
`NEW_OBJ
task body();
repeat (`NUM_WR_RD)begin
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0;})
end
endtask
endclass
class n_r_seq extends fifo_base_seq;
`uvm_object_utils(n_r_seq)
`NEW_OBJ
task body();
repeat (`NUM_WR_RD)begin
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;})
end
endtask
endclass

class under_w_seq extends fifo_base_seq;
`uvm_object_utils(under_w_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_writes",num_writes,this))begin
`uvm_error("WRITE","num_writes not found")
end
repeat (num_writes)begin
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0;})
end
endtask
endclass


//UnderFlow test cases
class under_r_seq extends fifo_base_seq;
`uvm_object_utils(under_r_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_reads",num_reads,this))begin
`uvm_error("READS","num_writes not found")
end
repeat (num_reads)begin
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;})
end
endtask
endclass

//overflow
class over_w_seq extends fifo_base_seq;
`uvm_object_utils(over_w_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_writes",num_writes,this))begin
`uvm_error("WRITE","num_writes not found")
end
repeat (num_writes)begin
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0;})
end
endtask
endclass

class over_r_seq extends fifo_base_seq;
`uvm_object_utils(over_r_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_reads",num_reads,this))begin
`uvm_error("READS","num_writes not found")
end
repeat (num_reads)begin
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;})
end
endtask
endclass


//full
class full_w_seq extends fifo_base_seq;
`uvm_object_utils(full_w_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_writes",num_writes,this))begin
`uvm_error("WRITE","num_writes not found")
end
repeat (num_writes)begin
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0;})
end
endtask
endclass

class full_r_seq extends fifo_base_seq;
`uvm_object_utils(full_r_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_reads",num_reads,this))begin
`uvm_error("READS","num_writes not found")
end
repeat (num_reads)begin
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;})
end
endtask
endclass


//full
class empty_w_seq extends fifo_base_seq;
`uvm_object_utils(empty_w_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_writes",num_writes,this))begin
`uvm_error("WRITE","num_writes not found")
end
repeat (num_writes)begin
`uvm_do_with(req,{req.wr_en==1;req.rd_en==0;})
end
endtask
endclass

class empty_r_seq extends fifo_base_seq;
`uvm_object_utils(empty_r_seq)
`NEW_OBJ
task body();
	if(!uvm_resource_db#(int)::read_by_name("GLOBLE","num_reads",num_reads,this))begin
`uvm_error("READS","num_writes not found")
end
repeat (num_reads)begin
`uvm_do_with(req,{req.wr_en==0;req.rd_en==1;})
end
endtask
endclass





























































