 #============================================
 #COMPILE
 #============================================
#vlog -cover bcesft -sv \
#+incdir+C:/uvm-1.2/uvm-1.2/src \
#top.sv
#
#vsim -coverage -novopt -suppress 12110 top \
#-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
#+UVM_RESOURCE_DB_TRACE \
#-l sim.log \
#+UVM_TESTNAME=n_wr_test +UVM_TIMEOUT=1000

#add wave -r /*

#add wave -divider "CLOCK AND RESET"
#add wave sim:/top/wr_clk
#add wave sim:/top/rd_clk
#add wave sim:/top/rst
#
#
#add wave -divider "WRITE SIGNALS"
#add wave sim:/top/fifo_pif/wr_en
#add wave sim:/top/fifo_pif/wdata
#add wave sim:/top/fifo_pif/full
#add wave sim:/top/fifo_pif/overflow
#
#add wave -divider "READ SIGNALS"
#add wave sim:/top/fifo_pif/rd_en
#add wave sim:/top/fifo_pif/rdata
#add wave sim:/top/fifo_pif/empty
#add wave sim:/top/fifo_pif/underflow
#do wave.do
#run -all
#coverage save n_wr.ucdb

#============================================
# COMPILE
#============================================

#vlib work
#
#vlog -cover bcesft -sv \
#+incdir+C:/uvm-1.2/uvm-1.2/src \
#top.sv
#
#============================================
# OPTIMIZE WITH COVERAGE
#============================================
#
#vopt top +cover=fcbest -o top_optimized
#
#============================================
# TEST 1: NORMAL WRITE
#============================================
#
#vsim -coverage -suppress 12110 top_optimized \
#-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
#+UVM_RESOURCE_DB_TRACE \
#+UVM_TESTNAME=n_wr_test \
#+UVM_TIMEOUT=1000 \
#-l n_wr.log
#
#do wave.do
#run -all
#coverage save n_wr.ucdb
#quit -sim
#
#============================================
# TEST 2: FIFO UNDERFLOW
#============================================
#
#vsim -coverage -suppress 12110 top_optimized \
#-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
#+UVM_TESTNAME=fifo_underflow_test \
#+UVM_TIMEOUT=1000 \
#-l underflow.log
#
#do wave.do
#run -all
#coverage save underflow.ucdb
#quit -sim
#
#============================================
# TEST 3: FIFO OVERFLOW
#============================================
#
#vsim -coverage -suppress 12110 top_optimized \
#-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
#+UVM_TESTNAME=fifo_overflow_test \
#+UVM_TIMEOUT=1000 \
#-l overflow.log
#
#do wave.do
#run -all
#coverage save overflow.ucdb
#quit -sim
#
#============================================
# TEST 4: FIFO FULL
#============================================
#
#vsim -coverage -suppress 12110 top_optimized \
#-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
#+UVM_TESTNAME=fifo_full_test \
#+UVM_TIMEOUT=1000 \
#-l full.log
#
#do wave.do
#run -all
#coverage save full.ucdb
#quit -sim
#
#============================================
# TEST 5: FIFO EMPTY
#============================================
#
#vsim -coverage -suppress 12110 top_optimized \
#-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
#+UVM_TESTNAME=fifo_empty_test \
#+UVM_TIMEOUT=1000 \
#-l empty.log
#
#do wave.do
#run -all
#coverage save empty.ucdb
#quit -sim
#
#============================================
# MERGE ALL COVERAGE DATABASES
#============================================
#
#vcover merge -out final.ucdb \
#n_wr.ucdb \
#underflow.ucdb \
#overflow.ucdb \
#full.ucdb \
#empty.ucdb
#
#============================================
# GENERATE FINAL COVERAGE REPORT
#============================================
#
#vcover report -details -all final.ucdb
#
#============================================
# COMPLETION MESSAGE
#============================================
#
#puts "============================================"
#puts "ALL FIVE FIFO UVM TESTS COMPLETED"
#puts "FINAL MERGED COVERAGE: final.ucdb"
#puts "============================================"




#Assertion 
vlib work

vlog -sv +incdir+C:/uvm-1.2/uvm-1.2/src top.sv

vsim -assertdebug -novopt -suppress 12110 \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
work.top +UVM_TESTNAME=n_wr_test -l sim.log

add wave -r sim:/top/*
run -all




