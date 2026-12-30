`ifndef TEMPLATE2_EXAMPLE_APB_SEQUENCE_RANDOM_SV
  `define TEMPLATE2_EXAMPLE_APB_SEQUENCE_RANDOM_SV

  //Sequence sending a random number of random items
  class template2_example_APB_sequence_random extends template2_example_APB_sequence_base;

    //Number of items to send
    rand int unsigned num_items;

    constraint num_items_default {
      soft num_items inside {[10:20]};
    }

    `uvm_object_utils(template2_example_APB_sequence_random)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual task body();
      for(int i = 0; i < num_items; i++) begin
        template2_example_APB_sequence_simple seq;

        `uvm_do(seq)
      end
    endtask

  endclass

`endif
