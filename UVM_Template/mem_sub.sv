class mem_sub extends uvm_subscriber#(mem_tx);
`uvm_component_utils(mem_sub)
`NEW_COMP
function void write(mem_tx t);
endfunction
endclass
