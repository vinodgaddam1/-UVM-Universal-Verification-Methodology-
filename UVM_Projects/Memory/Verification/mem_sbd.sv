class mem_sbd extends uvm_scoreboard;
`uvm_component_utils(mem_sbd);
`NEW_COMP
bit [`WIDTH-1:0] data[*];
bit [`WIDTH-1:0] exp_data;

uvm_analysis_imp #(mem_tx,mem_sbd)imp_port;
function void build();
	super.build();
imp_port=new("imp_port",this);
endfunction


function void write(mem_tx t);
if(t.wr_rd)begin
data[t.addr]=t.wdata;
end
else begin
exp_data=data[t.addr];
if(exp_data==t.rdata)begin
common::num_matches++;
`uvm_info("SBD",$sformatf("DATA MATCH: EXP=%0h ACT =%0h",exp_data,t.rdata),UVM_NONE)
end
else  begin
common::num_mismatches++;
`uvm_error("SBD",$sformatf("DATA MATCH: EXP=%0h ACT =%0h",exp_data,t.rdata))
	
end
end
endfunction

function void report();
$display("matches=%0d",common::num_matches);
$display("mismatches=%0d",common::num_mismatches);
endfunction
endclass




