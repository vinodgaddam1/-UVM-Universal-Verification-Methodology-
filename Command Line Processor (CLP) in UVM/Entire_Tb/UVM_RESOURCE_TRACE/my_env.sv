class my_env extends uvm_env;
	`uvm_component_utils(my_env)
	`NEW_COMP
	int data;
	function  void build();
		$display("my_env");
		
		uvm_resource_db#(int)::read_by_name("GLOBLE","DATA",data,this);
         //`uvm_info("MSG",$sformatf("data=%0d",data),UVM_LOW);
	endfunction
	
endclass
