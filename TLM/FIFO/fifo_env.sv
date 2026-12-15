class fifo_env extends uvm_env;
`uvm_component_utils(fifo_env)
`NEW_COMP

fifo_producer pro;
fifo_consumer con;

uvm_tlm_fifo #(fifo_seq_item) fifo;
function void build_phase(uvm_phase phase);
super.build_phase(phase);
$display("fifo_env");
pro=fifo_producer::type_id::create("pro",this);
con=fifo_consumer::type_id::create("con",this);
fifo=new("fifo",this,10);// here inc the fifo size
endfunction


function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	pro.put_port.connect(fifo.put_export);
	con.get_port.connect(fifo.get_export);
endfunction

task run_phase(uvm_phase phase);
	super.run_phase(phase);
	#1;
//find the fifo "size"
`uvm_info ("FIFO_SIZE",$sformatf("FIFO_SIZE = %0d",fifo.size()),UVM_LOW);



//I'm finding fifo how many locations "used"
`uvm_info ("FIFO_USED",$sformatf("FIFO_USED = %0d",fifo.used()),UVM_NONE);

//check is fifo empty or not 
`uvm_info ("FIFO_USED",$sformatf("FIFO_USED = %0d",fifo.is_empty()),UVM_NONE);
//check is fifo full or not
`uvm_info ("FIFO_USED",$sformatf("FIFO_USED = %0d",fifo.is_full()),UVM_NONE);


endtask
endclass
