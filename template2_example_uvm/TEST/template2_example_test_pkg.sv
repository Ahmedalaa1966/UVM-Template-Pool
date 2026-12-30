`ifndef TEMPLATE2_EXAMPLE_TEST_PKG_SV
  `define TEMPLATE2_EXAMPLE_TEST_PKG_SV

  `include "uvm_macros.svh"
  `include "template2_example_pkg.sv"

  package template2_example_test_pkg;
    import uvm_pkg::*;
    import template2_example_pkg::*;
    import template2_example_APB_pkg::*;

    `include "template2_example_test_base.sv"
    `include "template2_example_test_random.sv"
  endpackage

`endif
