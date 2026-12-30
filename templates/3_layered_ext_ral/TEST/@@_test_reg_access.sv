`ifndef @U@_TEST_REG_ACCESS_SV
  `define @U@_TEST_REG_ACCESS_SV

  //Random register accesses through the register model
  class @@_test_reg_access extends @@_test_base;

    `uvm_component_utils(@@_test_reg_access)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
      @@_virtual_sequence_reg_access seq = @@_virtual_sequence_reg_access::type_id::create("seq");

      phase.raise_objection(this, "TEST_DONE");

      #(100ns);

      void'(seq.randomize());
      seq.start(env.virtual_sequencer);

      #(100ns);

      phase.drop_objection(this, "TEST_DONE");
    endtask

  endclass

`endif
