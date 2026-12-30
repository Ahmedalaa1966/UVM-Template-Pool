`ifndef TEMPLATE3_EXAMPLE_TEST_RANDOM_SV
  `define TEMPLATE3_EXAMPLE_TEST_RANDOM_SV

  //Random traffic on every agent
  class template3_example_test_random extends template3_example_test_base;

    `uvm_component_utils(template3_example_test_random)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
      template3_example_virtual_sequence_random seq = template3_example_virtual_sequence_random::type_id::create("seq");

      phase.raise_objection(this, "TEST_DONE");

      #(100ns);

      void'(seq.randomize());
      seq.start(env.virtual_sequencer);

      #(100ns);

      phase.drop_objection(this, "TEST_DONE");
    endtask

  endclass

`endif
