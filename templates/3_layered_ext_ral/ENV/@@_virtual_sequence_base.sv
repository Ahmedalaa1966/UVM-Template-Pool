`ifndef @U@_VIRTUAL_SEQUENCE_BASE_SV
  `define @U@_VIRTUAL_SEQUENCE_BASE_SV

  //Base class for all the virtual sequences
  class @@_virtual_sequence_base extends uvm_sequence;

    `uvm_declare_p_sequencer(@@_virtual_sequencer)

    `uvm_object_utils(@@_virtual_sequence_base)

    function new(string name = "");
      super.new(name);
    endfunction

  endclass

`endif
