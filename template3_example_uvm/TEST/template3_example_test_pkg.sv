`ifndef TEMPLATE3_EXAMPLE_TEST_PKG_SV
  `define TEMPLATE3_EXAMPLE_TEST_PKG_SV

  `include "uvm_macros.svh"
  `include "template3_example_pkg.sv"

  package template3_example_test_pkg;
    import uvm_pkg::*;
    import template3_example_pkg::*;
    import template3_example_APB_pkg::*;

    `include "template3_example_test_base.sv"
    `include "template3_example_test_random.sv"
    `include "template3_example_test_reg_access.sv"
  endpackage

`endif
