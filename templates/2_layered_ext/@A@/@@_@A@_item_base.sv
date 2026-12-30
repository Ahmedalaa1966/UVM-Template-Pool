`ifndef @U@_@AU@_ITEM_BASE_SV
  `define @U@_@AU@_ITEM_BASE_SV

  //Fields common to the driven and the monitored items
  class @@_@A@_item_base extends uvm_sequence_item;

    //Data
    rand @@_@A@_data data;

    `uvm_object_utils(@@_@A@_item_base)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual function string convert2string();
      return $sformatf("data: 'h%0h", data);
    endfunction

  endclass

`endif
