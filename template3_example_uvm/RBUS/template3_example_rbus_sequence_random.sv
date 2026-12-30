`ifndef TEMPLATE3_EXAMPLE_RBUS_SEQUENCE_RANDOM_SV
  `define TEMPLATE3_EXAMPLE_RBUS_SEQUENCE_RANDOM_SV

  //Sequence sending a random number of random items
  class template3_example_rbus_sequence_random extends template3_example_rbus_sequence_base;

    //Number of items to send
    rand int unsigned num_items;

    constraint num_items_default {
      soft num_items inside {[10:20]};
    }

    `uvm_object_utils(template3_example_rbus_sequence_random)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual task body();
      for(int i = 0; i < num_items; i++) begin
        template3_example_rbus_sequence_simple seq;

        `uvm_do(seq)
      end
    endtask

  endclass

`endif
