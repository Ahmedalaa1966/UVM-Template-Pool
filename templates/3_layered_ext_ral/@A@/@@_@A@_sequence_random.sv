`ifndef @U@_@AU@_SEQUENCE_RANDOM_SV
  `define @U@_@AU@_SEQUENCE_RANDOM_SV

  //Sequence sending a random number of random items
  class @@_@A@_sequence_random extends @@_@A@_sequence_base;

    //Number of items to send
    rand int unsigned num_items;

    constraint num_items_default {
      soft num_items inside {[10:20]};
    }

    `uvm_object_utils(@@_@A@_sequence_random)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual task body();
      for(int i = 0; i < num_items; i++) begin
        @@_@A@_sequence_simple seq;

        `uvm_do(seq)
      end
    endtask

  endclass

`endif
