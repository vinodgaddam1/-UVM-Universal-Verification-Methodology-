class my_env extends uvm_env;
	`uvm_component_utils(my_env)
	`NEW_COMP
	string name;
	function  void build_phase(uvm_phase phase);
		super.build_phase(phase);
		$display("my_env");
		
		get_config_string("name",name);
         `uvm_info("MSG",$sformatf("data=%0s",name),UVM_LOW);
	endfunction
	
endclass
