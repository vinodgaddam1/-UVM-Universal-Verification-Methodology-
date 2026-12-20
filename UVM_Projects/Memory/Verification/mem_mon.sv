class mem_mon extends uvm_monitor;
`uvm_component_utils(mem_mon)
`NEW_COMP
mem_tx tx;
virtual mem_interface vif;
uvm_analysis_port#(mem_tx) ap_port;
function void build();
super.build();
 if(!uvm_resource_db#(virtual mem_interface)::read_by_name("GLOBLE","VIF",vif,this))
`uvm_error("MON","Interface Handle not found")
ap_port=new("ap_port",this);
endfunction

task run();
forever begin
@(vif.mon_cb);
if(vif.mon_cb.valid==1 && vif.mon_cb.ready==1)begin
tx=mem_tx::type_id::create("tx");
tx.addr=vif.mon_cb.addr;
tx.wdata=vif.mon_cb.wdata;
tx.wr_rd=vif.mon_cb.wr_rd;
if(tx.wr_rd==0)begin
@(vif.mon_cb);
tx.rdata=vif.mon_cb.rdata;
end
else begin
tx.rdata=0;
tx.wdata=vif.mon_cb.wdata;
`uvm_info("MON","monitor signal",UVM_NONE)
end
tx.print();
ap_port.write(tx);
end
end
endtask
endclass
