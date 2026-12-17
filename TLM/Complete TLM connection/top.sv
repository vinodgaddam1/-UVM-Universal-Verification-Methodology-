`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "common.sv"
`include "my_mem_tx.sv"
`include "my_apb_tx.sv"

`include "my_driver.sv"
`include "my_consumer.sv"
`include "my_convert.sv"
`include "my_stim.sv"
`include "my_producer.sv"
`include "my_env.sv"
`include "my_test.sv"
module top;
initial begin
	run_test("my_test");
end
endmodule





































