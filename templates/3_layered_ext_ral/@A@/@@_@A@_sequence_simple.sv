`ifndef @U@_@AU@_SEQUENCE_SIMPLE_SV
  `define @U@_@AU@_SEQUENCE_SIMPLE_SV

  //Sequence sending one item - constrain it with `uvm_do_with(seq, {item.data == ...;})
  class @@_@A@_sequence_simple extends @@_@A@_sequence_base;

    //Item to drive
    rand @@_@A@_item_drv item;

    `uvm_object_utils(@@_@A@_sequence_simple)

    function new(string name = "");
      super.new(name);

      item = @@_@A@_item_drv::type_id::create("item");
    endfunction

    virtual task body();
      `uvm_send(item)
    endtask

  endclass

`endif
