`include "uvm_macros.svh"

class @@_sequencer extends uvm_sequencer #(@@_sequence_item);

    `uvm_component_utils(@@_sequencer)                             // registration in the UVM factory

    function new(string name = "@@_sequencer", uvm_component parent = null);
        super.new(name, parent);
    endfunction : new

endclass : @@_sequencer
