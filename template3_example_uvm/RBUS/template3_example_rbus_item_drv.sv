`ifndef TEMPLATE3_EXAMPLE_RBUS_ITEM_DRV_SV
  `define TEMPLATE3_EXAMPLE_RBUS_ITEM_DRV_SV

  //Item sent by the sequences to the driver
  class template3_example_rbus_item_drv extends template3_example_rbus_item_base;

    //Clock cycles to wait before driving the item
    rand int unsigned pre_drive_delay;

    //Clock cycles to wait after driving the item
    rand int unsigned post_drive_delay;

    constraint pre_drive_delay_default {
      soft pre_drive_delay <= 5;
    }

    constraint post_drive_delay_default {
      soft post_drive_delay <= 5;
    }

    `uvm_object_utils(template3_example_rbus_item_drv)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual function string convert2string();
      return $sformatf("%0s, pre_drive_delay: %0d, post_drive_delay: %0d", super.convert2string(), pre_drive_delay, post_drive_delay);
    endfunction

  endclass

`endif
