`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "common.sv"
`include "fifo_seq_item.sv"
`include "fifo_consumer.sv"
`include "fifo_producer.sv"
`include "fifo_env.sv"
`include "fifo_test.sv"

module top;
initial begin
	run_test("fifo_test");
end
endmodule






















