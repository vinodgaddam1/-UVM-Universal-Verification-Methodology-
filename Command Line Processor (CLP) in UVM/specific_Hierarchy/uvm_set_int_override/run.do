vlog com.sv +incdir+C:/uvm-1.2/uvm-1.2/src 
vsim -novopt -suppress 12110 top \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi  +UVM_RESOURCE_DB_TRACE \
-l sim.log   +UVM_TESTNAME=my_test +uvm_set_inst_override=normal_driver,special_driver,uvm_test_top.env.ag1.*
run -all 
