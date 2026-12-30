`include "uvm_macros.svh"

class @@_sequence_item extends uvm_sequence_item;

    `uvm_object_utils(@@_sequence_item)                    // registration to the UVM factory

    // add your fields here

    function new(string name = "@@_sequence_item");
        super.new(name);
    endfunction : new

    virtual function string convert2string();
        return "";
    endfunction : convert2string

endclass : @@_sequence_item
