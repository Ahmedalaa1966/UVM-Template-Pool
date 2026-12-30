`ifndef @U@_REG_PKG_SV
  `define @U@_REG_PKG_SV

  `include "uvm_macros.svh"

  package @@_reg_pkg;
    import uvm_pkg::*;

    `include "@@_reg_ctrl.sv"
    `include "@@_reg_status.sv"
    `include "@@_reg_block.sv"
  endpackage

`endif
