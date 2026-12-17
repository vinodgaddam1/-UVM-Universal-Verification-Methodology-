class my_stim extends uvm_component;
`uvm_component_utils(my_stim)
`NEW_COMP
uvm_blocking_put_port #(my_mem_tx) put_port;
my_mem_tx mem_tx;

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
$display("STIMULAS");
	put_port=new("put_port",this);
endfunction	


task run_phase(uvm_phase phase);
super.run_phase(phase);
phase.raise_objection(this);
repeat (10)begin
mem_tx=my_mem_tx::type_id::create("mem_tx"); 
assert(mem_tx.randomize());
`uvm_info("STIM",$sformatf("MEM:addr = %0h | data = %0h write = %0d",mem_tx.addr,mem_tx.wdata,mem_tx.write),UVM_LOW);
put_port.put(mem_tx);
end
phase.drop_objection(this);
endtask
endclass
