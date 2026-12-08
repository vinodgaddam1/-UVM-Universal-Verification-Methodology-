class consumer extends uvm_component;
	int value;
	`uvm_component_utils(consumer)
	`NEW_COMP
	uvm_blocking_get_port#(int) tlm_get;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		tlm_get=new("tlm_get",this);
	endfunction


	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		tlm_get.get(value);
                `uvm_info("CONSUMER",$sformatf("value =%0d",value),UVM_LOW);
	endtask
endclass









