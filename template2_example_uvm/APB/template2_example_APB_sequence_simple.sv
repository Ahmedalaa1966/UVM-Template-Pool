`ifndef TEMPLATE2_EXAMPLE_APB_SEQUENCE_SIMPLE_SV
  `define TEMPLATE2_EXAMPLE_APB_SEQUENCE_SIMPLE_SV

  //Sequence sending one item - constrain it with `uvm_do_with(seq, {item.data == ...;})
  class template2_example_APB_sequence_simple extends template2_example_APB_sequence_base;

    //Item to drive
    rand template2_example_APB_item_drv item;

    `uvm_object_utils(template2_example_APB_sequence_simple)

    function new(string name = "");
      super.new(name);

      item = template2_example_APB_item_drv::type_id::create("item");
    endfunction

    virtual task body();
      `uvm_send(item)
    endtask

  endclass

`endif
