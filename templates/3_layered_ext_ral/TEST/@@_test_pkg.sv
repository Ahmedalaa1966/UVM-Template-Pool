`ifndef @U@_TEST_PKG_SV
  `define @U@_TEST_PKG_SV

  `include "uvm_macros.svh"
  `include "@@_pkg.sv"

  package @@_test_pkg;
    import uvm_pkg::*;
    import @@_pkg::*;
    import @@_@A@_pkg::*;

    `include "@@_test_base.sv"
    `include "@@_test_random.sv"
    `include "@@_test_reg_access.sv"
  endpackage

`endif
