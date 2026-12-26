class fifo_mon extends uvm_monitor;
`uvm_component_utils(fifo_mon)
`NEW_COMP
fifo_tx wr_tx,rd_tx;
virtual fifo_intf vif;
uvm_analysis_port #(fifo_tx) ap_port;
function void build();
super.build();
ap_port = new("ap_port",this);

endfunction
task run();
	
if (!uvm_resource_db #(virtual fifo_intf)::read_by_name("GLOBLE","VIF",vif,this))begin
`uvm_error("MON","MON interface not fount")
end
fork
	forever begin
		@(posedge vif.wr_clk);
		if(vif.wr_en==1)begin
               wr_tx=fifo_tx::type_id::create("wr_tx");
	       wr_tx.wr_en = 1;
	       wr_tx.data = vif.wdata;
`uvm_info("MON", $sformatf("WRITE: wr_en=%0b wdata=%0h", vif.wr_en, vif.wdata), UVM_MEDIUM)
	       ap_port.write(wr_tx);
		end
	end
	//@(posedge wr_clk or posedge rd_clk);this is not suggest
	forever begin
		@(posedge vif.rd_clk );
		if(vif.rd_en==1)begin
               rd_tx=fifo_tx::type_id::create("rd_tx");
	      rd_tx.rd_en = 1;
		@(negedge vif.rd_clk );
	       rd_tx.data = vif.rdata;
`uvm_info("MON",
            $sformatf("READ: DATA=%0h", rd_tx.data),
            UVM_MEDIUM)
	       ap_port.write(rd_tx);
	end


	end
join
endtask
endclass


















