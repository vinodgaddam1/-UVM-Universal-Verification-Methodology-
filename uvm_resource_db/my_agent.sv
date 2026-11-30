class my_agent extends uvm_agent;
my_driver drv;
	`uvm_component_utils(my_agent)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
         super.build_phase(phase);
        $display("my_agent");
	drv=my_driver::type_id::create("drv",this);
	endfunction
endclass
