import uvm_pkg::*;
`include "uvm_macros.svh"
class mem_com extends uvm_component;
	`uvm_component_utils(mem_com)

	function new(string name="mem_com",uvm_component parent = null);
		super.new(name,parent);
	endfunction


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		$display("VNOD KUMAR");
      `uvm_info ("VINOD","sample",UVM_LOW)
	endfunction


endclass

module top;
initial begin

	run_test("mem_com");
end
endmodule
























