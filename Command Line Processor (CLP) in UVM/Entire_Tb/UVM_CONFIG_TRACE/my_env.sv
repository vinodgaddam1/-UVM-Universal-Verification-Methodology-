class my_env extends uvm_env;
	`uvm_component_utils(my_env)
	`NEW_COMP
	int data;
	function  void build();
		$display("my_env");
		
		uvm_config_db#(int)::get(this," ","data",data);
         `uvm_info("MSG",$sformatf("data=%0d",data),UVM_LOW);
	endfunction
	
endclass
