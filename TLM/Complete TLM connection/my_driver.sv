class my_driver extends uvm_component;
`uvm_component_utils(my_driver)
`NEW_COMP
uvm_blocking_get_port#(my_apb_tx) get_port;

my_apb_tx apb_tx;
function void build_phase (uvm_phase phase);
super.build_phase(phase);
get_port = new("get_port",this);
endfunction

task run_phase(uvm_phase phase);
	super.run_phase(phase);
	apb_tx=my_apb_tx::type_id::create("apb_tx");
	forever begin
get_port.get(apb_tx);

`uvm_info ("DRIVER",$sformatf("APB_TX: ADDR = %0d | WDATA = %0d | WRITE_READ = %0d",apb_tx.paddr,apb_tx.pwdata,apb_tx.pwrite),UVM_LOW);
#10;
end
endtask

endclass
