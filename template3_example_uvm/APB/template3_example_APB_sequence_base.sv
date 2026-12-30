`ifndef TEMPLATE3_EXAMPLE_APB_SEQUENCE_BASE_SV
  `define TEMPLATE3_EXAMPLE_APB_SEQUENCE_BASE_SV

  //Base class for all the sequences of the APB agent
  class template3_example_APB_sequence_base extends uvm_sequence#(.REQ(template3_example_APB_item_drv));

    `uvm_declare_p_sequencer(uvm_ext_sequencer#(.ITEM_DRV(template3_example_APB_item_drv)))

    `uvm_object_utils(template3_example_APB_sequence_base)

    function new(string name = "");
      super.new(name);
    endfunction

  endclass

`endif
