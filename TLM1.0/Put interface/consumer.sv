class consumer extends uvm_component;
uvm_blocking_put_imp #(int,consumer) tlm_imp;
`uvm_component_utils(consumer)
`NEW_COMP
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	tlm_imp = new("tlm_imp",this);
endfunction

 task put(input int value);
	`uvm_info ("CONSUMER",$sformatf("Recived value = %0h",value),UVM_LOW);
endtask

/* function bit try_put( int value);
	`uvm_info ("CONSUMER",$sformatf("Recived try_put value  = %0h",value),UVM_LOW);
return 1;
endfunction


 function bit can_put( );
	`uvm_info ("CONSUMER","Inside can_put",UVM_LOW);
return 1;
endfunction

*/


endclass

