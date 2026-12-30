`ifndef @U@_TEST_BASE_SV
  `define @U@_TEST_BASE_SV

  //Base class for all the tests
  class @@_test_base extends uvm_test;

    //Environment
    @@_env env;

    `uvm_component_utils(@@_test_base)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      env = @@_env::type_id::create("env", this);
    endfunction

  endclass

`endif
