class producer extends uvm_component;
seq_item seq;
uvm_analysis_port#(seq_item) a_put;
`uvm_component_utils(producer)
`NEW_COMP

function void build_phase(uvm_phase phase);
	$display("producer");
super.build_phase(phase);
a_put=new("a_put",this);
endfunction

task run_phase(uvm_phase phase);
super.run_phase(phase);
seq=seq_item::type_id::create("seq");
repeat (10) begin
assert (seq.randomize());
`uvm_info("PRODUCER",$sformatf("value = %0d",seq.value),UVM_LOW);
a_put.write(seq);
end
endtask
endclass
