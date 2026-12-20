class mem_agent extends uvm_agent;
`uvm_component_utils(mem_agent)
`NEW_COMP

mem_seqr seqr;
mem_drv drv;
mem_mon mon;
mem_sub sub;

function void build();
super.build();
seqr=mem_seqr::type_id::create("seqr",this);
drv=mem_drv::type_id::create("drv",this);
mon=mem_mon::type_id::create("mon",this);
sub=mem_sub::type_id::create("sub",this);
endfunction

endclass
