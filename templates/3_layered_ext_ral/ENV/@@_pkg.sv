`ifndef @U@_PKG_SV
  `define @U@_PKG_SV

  `include "uvm_macros.svh"
  `include "uvm_ext_pkg.sv"
  `include "@@_@A@_pkg.sv"
  `include "@@_rbus_pkg.sv"
  `include "@@_reg_pkg.sv"

  package @@_pkg;
    import uvm_pkg::*;
    import uvm_ext_pkg::*;
    import @@_@A@_pkg::*;
    import @@_rbus_pkg::*;
    import @@_reg_pkg::*;

    `include "@@_env_config.sv"
    `include "@@_model.sv"
    `include "@@_scoreboard.sv"
    `include "@@_virtual_sequencer.sv"
    `include "@@_env.sv"
    `include "@@_virtual_sequence_base.sv"
    `include "@@_virtual_sequence_random.sv"
    `include "@@_virtual_sequence_reg_access.sv"
  endpackage

`endif
