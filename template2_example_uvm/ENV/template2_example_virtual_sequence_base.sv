`ifndef TEMPLATE2_EXAMPLE_VIRTUAL_SEQUENCE_BASE_SV
  `define TEMPLATE2_EXAMPLE_VIRTUAL_SEQUENCE_BASE_SV

  //Base class for all the virtual sequences
  class template2_example_virtual_sequence_base extends uvm_sequence;

    `uvm_declare_p_sequencer(template2_example_virtual_sequencer)

    `uvm_object_utils(template2_example_virtual_sequence_base)

    function new(string name = "");
      super.new(name);
    endfunction

  endclass

`endif
