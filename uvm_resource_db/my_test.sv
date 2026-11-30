class my_test extends uvm_test;
my_env env;
	`uvm_component_utils(my_test)

	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		//Store the value 
		uvm_resource_db#(int)::set("*","DATA",100,this);
	      	uvm_resource_db#(string )::set("*","NAME","VINOD KUMAR",this);
               // uvm_resource_db #(int)::write_by_name("*","DATA",200,this); 
               uvm_resource_db #(int)::write_by_type("*",500,this); 
	     	uvm_resource_db#(string )::write_by_type("*","VLSI",this);

		env=my_env::type_id::create("env",this);
	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		uvm_top.print_topology();
	endfunction
	
endclass


























