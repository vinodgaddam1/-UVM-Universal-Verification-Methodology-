class fifo_wr_drv extends uvm_driver #(fifo_tx);
virtual fifo_intf vif;
fifo_tx req;
`uvm_component_utils(fifo_wr_drv)
`NEW_COMP


task run();
	super.run();
if (!uvm_resource_db #(virtual fifo_intf)::read_by_name("GLOBLE","VIF",vif,this))begin
`uvm_error("DRV","DRV interface not fount")
end
wait (vif.rst==1'b1);
	forever begin
	seq_item_port.get_next_item(req);
`uvm_info("WRITE_DRV", $sformatf("WR_EN=%0b DATA=%0h",req.wr_en, req.data),UVM_MEDIUM)	
	req.print();
	driver_tx(req);
        seq_item_port.item_done();
//	repeat (req.wr_delay) @(posedge vif.wr_clk);
end
endtask

task driver_tx(fifo_tx tx);
wait (vif.full==0);
@(negedge vif.wr_clk);
vif.wdata = tx.data;
vif.wr_en = 1;
@(negedge vif.wr_clk);
vif.wdata = 0;
vif.wr_en = 0;

endtask
endclass



















