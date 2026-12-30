`ifndef TEMPLATE2_EXAMPLE_TEST_BASE_SV
  `define TEMPLATE2_EXAMPLE_TEST_BASE_SV

  //Base class for all the tests
  class template2_example_test_base extends uvm_test;

    //Environment
    template2_example_env env;

    `uvm_component_utils(template2_example_test_base)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      env = template2_example_env::type_id::create("env", this);
    endfunction

  endclass

`endif
