`ifndef TEMPLATE3_EXAMPLE_RBUS_ITEM_BASE_SV
  `define TEMPLATE3_EXAMPLE_RBUS_ITEM_BASE_SV

  //Fields common to the driven and the monitored items
  class template3_example_rbus_item_base extends uvm_sequence_item;

    //Direction
    rand template3_example_rbus_dir dir;

    //Address
    rand template3_example_rbus_addr addr;

    //Data - write data, or the read data in a monitored read
    rand template3_example_rbus_data data;

    `uvm_object_utils(template3_example_rbus_item_base)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual function string convert2string();
      return $sformatf("dir: %0s, addr: 'h%0h, data: 'h%0h", dir.name(), addr, data);
    endfunction

  endclass

`endif
