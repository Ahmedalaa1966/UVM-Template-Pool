`ifndef TEMPLATE3_EXAMPLE_REG_PKG_SV
  `define TEMPLATE3_EXAMPLE_REG_PKG_SV

  `include "uvm_macros.svh"

  package template3_example_reg_pkg;
    import uvm_pkg::*;

    `include "template3_example_reg_ctrl.sv"
    `include "template3_example_reg_status.sv"
    `include "template3_example_reg_block.sv"
  endpackage

`endif
