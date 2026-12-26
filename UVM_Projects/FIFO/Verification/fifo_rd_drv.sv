class fifo_rd_drv extends uvm_driver #(fifo_tx);
virtual fifo_intf vif;
fifo_tx req;
`uvm_component_utils(fifo_rd_drv)
`NEW_COMP


task run();
	super.run();
	if (!uvm_resource_db #(virtual fifo_intf)::read_by_name("GLOBLE","VIF",vif,this))begin
`uvm_error("DRV","DRV interface not fount")
	end
	wait (vif.rst==1'b1);
	forever begin
	seq_item_port.get_next_item(req);
	req.print();
	driver_tx(req);
        seq_item_port.item_done();
//	repeat (req.rd_delay) @(posedge vif.rd_clk);
end
endtask

task driver_tx(fifo_tx tx);
wait (vif.empty==0); //fifoshould not be empty
@(negedge vif.rd_clk);
vif.rd_en = 1;
@(negedge  vif.rd_clk);
vif.rd_en = 0;
tx.data = vif.rdata;//this is optional
 `uvm_info("READ_DRV",
  $sformatf("ACTUAL FIFO READ DATA = %0h", tx.data),
  UVM_MEDIUM)
endtask
endclass
