`ifndef TEMPLATE3_EXAMPLE_RBUS_SEQUENCE_SIMPLE_SV
  `define TEMPLATE3_EXAMPLE_RBUS_SEQUENCE_SIMPLE_SV

  //Sequence sending one item - constrain it with `uvm_do_with(seq, {item.dir == ...; item.addr == ...;})
  class template3_example_rbus_sequence_simple extends template3_example_rbus_sequence_base;

    //Item to drive
    rand template3_example_rbus_item_drv item;

    `uvm_object_utils(template3_example_rbus_sequence_simple)

    function new(string name = "");
      super.new(name);

      item = template3_example_rbus_item_drv::type_id::create("item");
    endfunction

    virtual task body();
      `uvm_send(item)
    endtask

  endclass

`endif
