class seq_item extends uvm_sequence_item;
`uvm_object_utils(seq_item)
`NEW_OBJ
rand int value;

constraint val_c{
value inside {[10:30]};
}
endclass
