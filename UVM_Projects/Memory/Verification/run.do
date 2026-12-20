vlog -cover bcesft -sv \
+incdir+C:/uvm-1.2/uvm-1.2/src \
mem_top.sv
vsim -coverage -novopt -suppress 12110 top \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
+UVM_TESTNAME=mem_n_test  -l sim.log

do exclusion.do
do wave.do
#add wave -divider "CLOCK AND RESET"
#add wave sim:/top/clk
#add wave sim:/top/rst
#
#add wave -divider "MEMORY CONTROL SIGNALS"
#add wave sim:/top/pif/wr_rd
#add wave sim:/top/pif/valid
#add wave sim:/top/pif/ready
#
#add wave -divider "MEMORY ADDRESS SIGNALS"
#add wave sim:/top/pif/addr
#
#add wave -divider "WRITE DATA SIGNALS"
#add wave sim:/top/pif/wdata
#
#add wave -divider "READ DATA SIGNALS"
#add wave sim:/top/pif/rdata
run -all

coverage save n_wr.ucdb

coverage report -details -all -output coverage_report.txt























