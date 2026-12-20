`define NEW_COMP \
function new(string name="",uvm_component parent=null); \
super.new(name,parent); \
endfunction



`define NEW_OBJ \
function new(string name=""); \
	super.new(name); \
endfunction

`define N 300

class common;
static int num_mismatches;
static int num_matches;
endclass
