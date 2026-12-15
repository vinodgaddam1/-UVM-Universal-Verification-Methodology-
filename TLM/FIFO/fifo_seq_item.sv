class fifo_seq_item extends uvm_sequence_item;
`uvm_object_utils(fifo_seq_item)
`NEW_OBJ
rand int data;
constraint cg{
data inside {[10:500]};
} 
endclass
