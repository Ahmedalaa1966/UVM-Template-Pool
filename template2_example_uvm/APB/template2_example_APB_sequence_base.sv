`ifndef TEMPLATE2_EXAMPLE_APB_SEQUENCE_BASE_SV
  `define TEMPLATE2_EXAMPLE_APB_SEQUENCE_BASE_SV

  //Base class for all the sequences of the APB agent
  class template2_example_APB_sequence_base extends uvm_sequence#(.REQ(template2_example_APB_item_drv));

    `uvm_declare_p_sequencer(uvm_ext_sequencer#(.ITEM_DRV(template2_example_APB_item_drv)))

    `uvm_object_utils(template2_example_APB_sequence_base)

    function new(string name = "");
      super.new(name);
    endfunction

  endclass

`endif
