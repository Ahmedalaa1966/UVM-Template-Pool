`ifndef @U@_TEST_RANDOM_SV
  `define @U@_TEST_RANDOM_SV

  //Random traffic on every agent
  class @@_test_random extends @@_test_base;

    `uvm_component_utils(@@_test_random)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
      @@_virtual_sequence_random seq = @@_virtual_sequence_random::type_id::create("seq");

      phase.raise_objection(this, "TEST_DONE");

      #(100ns);

      void'(seq.randomize());
      seq.start(env.virtual_sequencer);

      #(100ns);

      phase.drop_objection(this, "TEST_DONE");
    endtask

  endclass

`endif
