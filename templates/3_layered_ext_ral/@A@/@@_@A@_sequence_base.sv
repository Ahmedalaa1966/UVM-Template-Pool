`ifndef @U@_@AU@_SEQUENCE_BASE_SV
  `define @U@_@AU@_SEQUENCE_BASE_SV

  //Base class for all the sequences of the @A@ agent
  class @@_@A@_sequence_base extends uvm_sequence#(.REQ(@@_@A@_item_drv));

    `uvm_declare_p_sequencer(uvm_ext_sequencer#(.ITEM_DRV(@@_@A@_item_drv)))

    `uvm_object_utils(@@_@A@_sequence_base)

    function new(string name = "");
      super.new(name);
    endfunction

  endclass

`endif
