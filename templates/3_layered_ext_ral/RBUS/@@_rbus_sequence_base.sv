`ifndef @U@_RBUS_SEQUENCE_BASE_SV
  `define @U@_RBUS_SEQUENCE_BASE_SV

  //Base class for all the sequences of the rbus agent
  class @@_rbus_sequence_base extends uvm_sequence#(.REQ(@@_rbus_item_drv));

    `uvm_declare_p_sequencer(uvm_ext_sequencer#(.ITEM_DRV(@@_rbus_item_drv)))

    `uvm_object_utils(@@_rbus_sequence_base)

    function new(string name = "");
      super.new(name);
    endfunction

  endclass

`endif
