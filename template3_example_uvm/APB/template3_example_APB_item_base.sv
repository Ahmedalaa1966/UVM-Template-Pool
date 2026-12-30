`ifndef TEMPLATE3_EXAMPLE_APB_ITEM_BASE_SV
  `define TEMPLATE3_EXAMPLE_APB_ITEM_BASE_SV

  //Fields common to the driven and the monitored items
  class template3_example_APB_item_base extends uvm_sequence_item;

    //Data
    rand template3_example_APB_data data;

    `uvm_object_utils(template3_example_APB_item_base)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual function string convert2string();
      return $sformatf("data: 'h%0h", data);
    endfunction

  endclass

`endif
