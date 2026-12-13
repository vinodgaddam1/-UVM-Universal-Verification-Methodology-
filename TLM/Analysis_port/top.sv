`include "uvm_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "common.sv"
`include "seq_item.sv"
`include "consumer_C.sv"
`include "consumer_B.sv"
`include "consumer_A.sv"
`include "producer.sv"
`include "my_env.sv"
`include "my_test.sv"
module top;
initial begin
run_test("my_test");
end
endmodule


















