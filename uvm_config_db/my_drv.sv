class my_driver extends uvm_driver;
	int data;
	string name;
	`uvm_component_utils_begin(my_driver)
	`uvm_field_int(data,UVM_ALL_ON)
	`uvm_component_utils_end
	`NEW_COMP

	function void build_phase(uvm_phase phase);
         super.build_phase(phase);
	 //get the data from db complete methods case-1
	/* uvm_config_db#(int)::get(this,"","data",data);
	 uvm_config_db#(string)::get(this,"","name",name);
	 `uvm_info ("SAMPLE1",$sformatf("data=%0d",data),UVM_LOW)
	 `uvm_info ("SAMPLE2",$sformatf("name=%0s",name),UVM_LOW)

	 $display("-------------------EXISTS------------------------");
	 
	 
	 if(uvm_config_db#(int)::exists(this,"","data"))
	 `uvm_info("CONFIG","data is found",UVM_LOW)
         else
	 `uvm_info("CONFIG","data not found",UVM_LOW)

	 
	 if(uvm_config_db#(string)::exists(this,"","name"))
	 `uvm_info("CONFIG","name is found",UVM_LOW)
         else
	 `uvm_info("CONFIG","name not found",UVM_LOW)
	 */
           

      //case-2 declaring top module  geting driver
         /*
	 uvm_config_db#(int)::get(this,"","data",data);
	 `uvm_info ("SAMPLE1",$sformatf("data=%0d",data),UVM_LOW)
       */

      //case-3 Auto retrival 
       //-->follow three steps one is declare same variable with same name
       //-->register to the factory 
       //-->call super.build
       //then you follow this steps you can get the data witout using get
       //methoed but,it will possable only int,byte,string,
       //this will not work in class type even you this things,you complesirly
       //define get method
       //case_4
       //uvm_resource_db#(int)::read_by_name("uvm_test_top.env.agent.*","DATA",data,this);
       //$display("driver"); 
	//`uvm_info ("SAMPLE1",$sformatf("data=%0d",data),UVM_LOW)


         endfunction
endclass


