`include "uvm_macros.svh"

class @@_driver extends uvm_driver #(@@_sequence_item);

    `uvm_component_utils(@@_driver)

    virtual @@_if vif;      // assigned by the agent in connect_phase

    function new(string name = "@@_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction : new

    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        if (vif == null)
            `uvm_fatal("NO_VIF", "virtual interface not assigned to driver")
    endfunction : end_of_elaboration_phase

    virtual task run_phase(uvm_phase phase);
        @@_sequence_item trn;
        forever begin
            seq_item_port.get_next_item(trn);
            // drive the interface signals here
            seq_item_port.item_done();
        end
    endtask : run_phase

endclass : @@_driver
