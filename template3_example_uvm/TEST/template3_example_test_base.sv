`ifndef TEMPLATE3_EXAMPLE_TEST_BASE_SV
  `define TEMPLATE3_EXAMPLE_TEST_BASE_SV

  //Base class for all the tests
  class template3_example_test_base extends uvm_test;

    //Environment
    template3_example_env env;

    `uvm_component_utils(template3_example_test_base)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      env = template3_example_env::type_id::create("env", this);
    endfunction

  endclass

`endif
