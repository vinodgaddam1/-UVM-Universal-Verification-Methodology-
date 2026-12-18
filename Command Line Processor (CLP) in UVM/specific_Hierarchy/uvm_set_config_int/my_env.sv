class my_env extends uvm_env;
	`uvm_component_utils(my_env)
	`NEW_COMP
	int data;
	function  void build_phase(uvm_phase phase);
		super.build_phase(phase);
		$display("my_env");
		
		get_config_int("data",data);
         `uvm_info("MSG",$sformatf("data=%0d",data),UVM_LOW);
	endfunction
	
endclass
