vlog com.sv +incdir+C:/uvm-1.2/uvm-1.2/src 
vsim -novopt -suppress 12110 top \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi   \
-l sim.log   +UVM_TESTNAME=my_test   \
+uvm_set_config_string=uvm_test_top.env,name,VAMSI
run -all 
