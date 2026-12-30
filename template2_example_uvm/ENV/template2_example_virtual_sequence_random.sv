`ifndef TEMPLATE2_EXAMPLE_VIRTUAL_SEQUENCE_RANDOM_SV
  `define TEMPLATE2_EXAMPLE_VIRTUAL_SEQUENCE_RANDOM_SV

  //Runs a random sequence on every agent in parallel
  class template2_example_virtual_sequence_random extends template2_example_virtual_sequence_base;

    `uvm_object_utils(template2_example_virtual_sequence_random)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual task body();
      fork
        begin
          template2_example_APB_sequence_random seq_APB;

          `uvm_do_on(seq_APB, p_sequencer.APB_sequencer)
        end
      join
    endtask

  endclass

`endif
