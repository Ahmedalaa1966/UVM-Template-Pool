`include "uvm_macros.svh"

class @@_coverage extends uvm_component;

    `uvm_component_utils(@@_coverage)

    uvm_analysis_export   #(@@_sequence_item) analysis_export;
    uvm_tlm_analysis_fifo #(@@_sequence_item) fifo;
    @@_sequence_item trn;

    covergroup @@_cg;
        // add your coverpoints here (they can use trn)
    endgroup : @@_cg

    function new(string name = "@@_coverage", uvm_component parent = null);
        super.new(name, parent);
        @@_cg = new();
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        analysis_export = new("analysis_export", this);
        fifo            = new("fifo", this);
    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        analysis_export.connect(fifo.analysis_export);
    endfunction : connect_phase

    virtual task run_phase(uvm_phase phase);
        forever begin
            fifo.get(trn);
            @@_cg.sample();
        end
    endtask : run_phase

endclass : @@_coverage
