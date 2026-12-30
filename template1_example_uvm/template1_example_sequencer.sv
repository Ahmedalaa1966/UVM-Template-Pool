`include "uvm_macros.svh"

class template1_example_sequencer extends uvm_sequencer #(template1_example_sequence_item);

    `uvm_component_utils(template1_example_sequencer)                             // registration in the UVM factory

    function new(string name = "template1_example_sequencer", uvm_component parent = null);
        super.new(name, parent);
    endfunction : new

endclass : template1_example_sequencer
