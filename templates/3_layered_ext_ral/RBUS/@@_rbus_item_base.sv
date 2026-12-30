`ifndef @U@_RBUS_ITEM_BASE_SV
  `define @U@_RBUS_ITEM_BASE_SV

  //Fields common to the driven and the monitored items
  class @@_rbus_item_base extends uvm_sequence_item;

    //Direction
    rand @@_rbus_dir dir;

    //Address
    rand @@_rbus_addr addr;

    //Data - write data, or the read data in a monitored read
    rand @@_rbus_data data;

    `uvm_object_utils(@@_rbus_item_base)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual function string convert2string();
      return $sformatf("dir: %0s, addr: 'h%0h, data: 'h%0h", dir.name(), addr, data);
    endfunction

  endclass

`endif
