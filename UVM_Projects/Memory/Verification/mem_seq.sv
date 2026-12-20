class mem_base_seq extends uvm_sequence#(mem_tx);
`uvm_object_utils(mem_base_seq)
`NEW_OBJ
mem_tx tx,txQ[$];
uvm_phase phase;
task pre_body();
    phase = get_starting_phase();
    if(phase != null) begin
        phase.raise_objection(this);
        `uvm_info("SEQ","Sequence Started",UVM_NONE)
    end
endtask

task post_body();
    phase = get_starting_phase();
    if(phase != null) begin
        phase.drop_objection(this);
        `uvm_info("SEQ","Sequence Completed",UVM_NONE)
    end
endtask
endclass

//1 write 1 read 
class mem_wr_seq extends mem_base_seq;
`uvm_object_utils(mem_wr_seq)
`NEW_OBJ
task body();
//write
`uvm_do_with(req,{req.wr_rd==1'b1;})
tx = new req;
//read
`uvm_do_with(req,{req.wr_rd==1'b0;req.addr==tx.addr;})
endtask
endclass


class mem_n_seq extends mem_base_seq;
`uvm_object_utils(mem_n_seq)
`NEW_OBJ
task body();
//write
repeat(`N)begin
`uvm_do_with(req,{req.wr_rd==1'b1;})
tx = new req;
txQ.push_back(tx);
end
//read
repeat(`N)begin
tx=txQ.pop_front();
`uvm_do_with(req,{req.wr_rd==1'b0;req.addr==tx.addr;})
end
endtask
endclass








