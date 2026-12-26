class fifo_scb extends uvm_subscriber #(fifo_tx);
    bit [`WIDTH-1:0] dataQ[$];
    `uvm_component_utils(fifo_scb)
    `NEW_COMP
    int exp_data;
    function void write(fifo_tx t);
        // WRITE 
        if (t.wr_en) begin
            dataQ.push_back(t.data);
            `uvm_info("SBD",
                $sformatf("PUSH DATA=%0h QUEUE=%0p",
                t.data, dataQ),
                UVM_MEDIUM)
        end
        // READ 
        else if (t.rd_en) begin
            if (dataQ.size() == 0) begin
                `uvm_error("SBD", "Unexpected FIFO read: Queue is empty")
            end
            else begin
                exp_data = dataQ.pop_front();
                `uvm_info("SBD",
                    $sformatf("POP DATA=%0h QUEUE=%0p",
                    exp_data, dataQ),
                    UVM_MEDIUM)
                if (t.data == exp_data) begin
                    num_matches++;
                    `uvm_info("SBD",
                     $sformatf("DATA MATCH: EXP=%0h ACT=%0h",
                        exp_data, t.data),
                        UVM_MEDIUM)
                end

                else begin

                    num_mismatches++;

                    `uvm_error("SBD",
                        $sformatf("DATA MISMATCH: EXP=%0h ACT=%0h",
                        exp_data, t.data))
                end
            end
        end
    endfunction
endclass
