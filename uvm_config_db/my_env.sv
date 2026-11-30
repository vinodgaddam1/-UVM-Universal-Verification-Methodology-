class my_env extends uvm_env;
my_agent agent;
	`uvm_component_utils(my_env)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
         super.build_phase(phase);
        $display("my_env");
	
	//Set data form database case-1
	uvm_config_db#(int)::set(null,"*","data",100);
	//uvm_config_db#(string)::set(null,"*","name","VINOD KUMAR");
	
	agent=my_agent::type_id::create("agent",this);
         

	endfunction



endclass
