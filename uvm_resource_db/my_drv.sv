class my_driver extends uvm_driver;
	int data;
	string name;
	`uvm_component_utils(my_driver)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
         super.build_phase(phase);
	 //lets retrive back by name
	// uvm_resource_db #(int)::read_by_name("uvm_top.env.agent.drv","DATA",data,this);
	 uvm_resource_db #(int)::read_by_name("*","DATA",data,this);
	  uvm_resource_db #(string)::read_by_name("*","NAME",name,this);
	 // uvm_resource_db #(int)::read_by_name("uvm_top.env.agent.*","DATA",data,this);
	 // This all ways to retrive back the ressource data and also it will
	 // possible set up in the hierachy get down in the hierarcy 
        
        
           //Let's retrive back by type	
	   //uvm_resource_db #(int)::read_by_type("uvm_top.env.agent.drv",data,this);
	   //uvm_resource_db #(string)::read_by_type("*",name,this); //check data type is int what happend?
	
           //Let's updata the value by name  ()
	  // uvm_resource_db #(int)::read_by_type("*",data,this); // -->100--->200
           
	   //Let's updata the value by name()
	   //uvm_resource_db #(int)::read_by_type("*",data,this); // -->100--->500
	   //uvm_resource_db #(string)::read_by_type("*",name,this); // -->VINOD KUMAR--->VLSI 

         	$display("my_driver");
         	//`uvm_info("DATA",$sformatf("DATA=%0d",data),UVM_LOW)
         	//`uvm_info("NAME",$sformatf("NAME=%0s",name),UVM_LOW)

endfunction
endclass


