class my_convert extends uvm_component;
`uvm_component_utils(my_convert)
`NEW_COMP
//convert have two connections one is get_port and put_port connection
uvm_blocking_get_port#(my_mem_tx) get_port;
uvm_blocking_put_port#(my_apb_tx) put_port;

my_mem_tx mem_tx;
my_apb_tx apb_tx;

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("my_converter");
	get_port=new("get_port",this);
	put_port=new("put_port",this);
endfunction 

task run_phase(uvm_phase phase);
	super.run_phase(phase);
	forever begin
get_port.get(mem_tx);
	apb_tx = my_apb_tx::type_id::create("apb_tx");
apb_tx.paddr= mem_tx.addr;
apb_tx.pwdata= mem_tx.wdata;
apb_tx.pwrite= mem_tx.write;

`uvm_info ("CONVERT",$sformatf("APB_TX: ADDR = %0d | WDATA = %0d | WRITE_READ = %0d",apb_tx.paddr,apb_tx.pwdata,apb_tx.pwrite),UVM_LOW);

put_port.put(apb_tx);
end
endtask

endclass
