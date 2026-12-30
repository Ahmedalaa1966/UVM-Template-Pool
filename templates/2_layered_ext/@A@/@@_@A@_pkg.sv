`ifndef @U@_@AU@_PKG_SV
  `define @U@_@AU@_PKG_SV

  `include "uvm_macros.svh"
  `include "uvm_ext_pkg.sv"
  `include "@@_@A@_if.sv"

  package @@_@A@_pkg;
    import uvm_pkg::*;
    import uvm_ext_pkg::*;

    `include "@@_@A@_types.sv"
    `include "@@_@A@_item_base.sv"
    `include "@@_@A@_item_drv.sv"
    `include "@@_@A@_item_mon.sv"
    `include "@@_@A@_agent_config.sv"
    `include "@@_@A@_monitor.sv"
    `include "@@_@A@_coverage.sv"
    `include "@@_@A@_driver.sv"
    `include "@@_@A@_sequence_base.sv"
    `include "@@_@A@_sequence_simple.sv"
    `include "@@_@A@_sequence_random.sv"
    `include "@@_@A@_agent.sv"
  endpackage

`endif
