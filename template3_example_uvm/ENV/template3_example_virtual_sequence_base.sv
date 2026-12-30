`ifndef TEMPLATE3_EXAMPLE_VIRTUAL_SEQUENCE_BASE_SV
  `define TEMPLATE3_EXAMPLE_VIRTUAL_SEQUENCE_BASE_SV

  //Base class for all the virtual sequences
  class template3_example_virtual_sequence_base extends uvm_sequence;

    `uvm_declare_p_sequencer(template3_example_virtual_sequencer)

    `uvm_object_utils(template3_example_virtual_sequence_base)

    function new(string name = "");
      super.new(name);
    endfunction

  endclass

`endif
