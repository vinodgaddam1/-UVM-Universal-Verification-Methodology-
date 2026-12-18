vlog com.sv +incdir+C:/uvm-1.2/uvm-1.2/src 
vsim -novopt -suppress 12110 top \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi  \
   +UVM_TESTNAME=my_test  +uvm_set_severity=uvm_test_top.env,MSG1,UVM_ERROR,UVM_INFO   
run -all 
