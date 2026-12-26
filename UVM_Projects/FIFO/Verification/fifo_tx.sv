class fifo_tx extends uvm_sequence_item;
//case-2 introducing some delay
rand bit [3:0]wr_delay;
rand bit [3:0]rd_delay;
rand bit wr_en;
rand bit rd_en;
rand bit [`WIDTH-1:0] data;
`uvm_object_utils_begin(fifo_tx)
`uvm_field_int(wr_en,UVM_ALL_ON | UVM_NOPACK)
`uvm_field_int(rd_en,UVM_ALL_ON | UVM_NOPACK)
`uvm_field_int(data,UVM_ALL_ON)
`uvm_object_utils_end
`NEW_OBJ

constraint cg{
{wr_en,rd_en}!=2'b11;

}
endclass
