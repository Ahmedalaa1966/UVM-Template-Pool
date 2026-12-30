`include "uvm_macros.svh"

class template1_example_sequence_item extends uvm_sequence_item;

    `uvm_object_utils(template1_example_sequence_item)                    // registration to the UVM factory

    // add your fields here

    function new(string name = "template1_example_sequence_item");
        super.new(name);
    endfunction : new

    virtual function string convert2string();
        return "";
    endfunction : convert2string

endclass : template1_example_sequence_item
