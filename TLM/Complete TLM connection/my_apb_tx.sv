class my_apb_tx extends uvm_sequence_item;
	rand bit [31:0] paddr;
	rand bit[31:0] pwdata;
	rand bit pwrite;
`uvm_object_utils(my_apb_tx)
`NEW_OBJ
endclass
