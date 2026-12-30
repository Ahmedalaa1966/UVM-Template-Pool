`ifndef @U@_RBUS_SEQUENCE_SIMPLE_SV
  `define @U@_RBUS_SEQUENCE_SIMPLE_SV

  //Sequence sending one item - constrain it with `uvm_do_with(seq, {item.dir == ...; item.addr == ...;})
  class @@_rbus_sequence_simple extends @@_rbus_sequence_base;

    //Item to drive
    rand @@_rbus_item_drv item;

    `uvm_object_utils(@@_rbus_sequence_simple)

    function new(string name = "");
      super.new(name);

      item = @@_rbus_item_drv::type_id::create("item");
    endfunction

    virtual task body();
      `uvm_send(item)
    endtask

  endclass

`endif
