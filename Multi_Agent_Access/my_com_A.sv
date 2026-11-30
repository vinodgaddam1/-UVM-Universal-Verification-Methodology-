class my_com_A extends uvm_component;
`uvm_component_utils(my_com_A)
`NEW_COMP
int data;
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	$display("com_A");
	//case-1
	//uvm_config_db#(int)::get(this,"","data",data);
	
	uvm_resource_db#(int)::read_by_name("uvm_test_top.env.agent_A.*","data",data,this);
	`uvm_info("SAMPLE",$sformatf("DATA=%0d",data),UVM_LOW);
endfunction
endclass
