`ifndef TEMPLATE2_EXAMPLE_APB_ITEM_MON_SV
  `define TEMPLATE2_EXAMPLE_APB_ITEM_MON_SV

  //Item collected by the monitor
  class template2_example_APB_item_mon extends template2_example_APB_item_base;

    //Length, in clock cycles, of the transfer
    int unsigned length;

    //Number of clock cycles from the previous item
    int unsigned prev_item_delay;

    `uvm_object_utils(template2_example_APB_item_mon)

    function new(string name = "");
      super.new(name);
    endfunction

    //Fields recorded as a UVM transaction (shown in the waveform)
    virtual function void do_record(uvm_recorder recorder);
      super.do_record(recorder);

      recorder.record_field("data",            data,            `TEMPLATE2_EXAMPLE_APB_DATA_WIDTH, UVM_HEX);
      recorder.record_field("length",          length,          32, UVM_DEC);
      recorder.record_field("prev_item_delay", prev_item_delay, 32, UVM_DEC);
    endfunction

    virtual function string convert2string();
      return $sformatf("%0s, length: %0d, prev_item_delay: %0d", super.convert2string(), length, prev_item_delay);
    endfunction

  endclass

`endif
