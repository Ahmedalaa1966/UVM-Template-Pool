`ifndef TEMPLATE3_EXAMPLE_RBUS_ITEM_MON_SV
  `define TEMPLATE3_EXAMPLE_RBUS_ITEM_MON_SV

  //Item collected by the monitor
  class template3_example_rbus_item_mon extends template3_example_rbus_item_base;

    //Response
    template3_example_rbus_response response;

    //Length, in clock cycles, of the transfer
    int unsigned length;

    //Number of clock cycles from the previous item
    int unsigned prev_item_delay;

    `uvm_object_utils(template3_example_rbus_item_mon)

    function new(string name = "");
      super.new(name);
    endfunction

    //Fields recorded as a UVM transaction (shown in the waveform)
    virtual function void do_record(uvm_recorder recorder);
      super.do_record(recorder);

      recorder.record_string("dir",            dir.name());
      recorder.record_field("addr",            addr,            `TEMPLATE3_EXAMPLE_RBUS_ADDR_WIDTH, UVM_HEX);
      recorder.record_string("resp",           response.name());
      recorder.record_field("data",            data,            `TEMPLATE3_EXAMPLE_RBUS_DATA_WIDTH, UVM_HEX);
      recorder.record_field("length",          length,          32, UVM_DEC);
      recorder.record_field("prev_item_delay", prev_item_delay, 32, UVM_DEC);
    endfunction

    virtual function string convert2string();
      return $sformatf("%0s, response: %0s, length: %0d, prev_item_delay: %0d", super.convert2string(), response.name(), length, prev_item_delay);
    endfunction

  endclass

`endif
