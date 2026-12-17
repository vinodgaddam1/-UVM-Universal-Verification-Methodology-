class my_mem_tx extends uvm_sequence_item;
	rand bit [31:0] addr;
	rand bit[31:0] wdata;
	rand bit write;
`uvm_object_utils(my_mem_tx);
`NEW_OBJ
endclass
