`ifndef @U@_RBUS_PKG_SV
  `define @U@_RBUS_PKG_SV

  `include "uvm_macros.svh"
  `include "uvm_ext_pkg.sv"
  `include "@@_rbus_if.sv"

  package @@_rbus_pkg;
    import uvm_pkg::*;
    import uvm_ext_pkg::*;

    `include "@@_rbus_types.sv"
    `include "@@_rbus_item_base.sv"
    `include "@@_rbus_item_drv.sv"
    `include "@@_rbus_item_mon.sv"
    `include "@@_rbus_agent_config.sv"
    `include "@@_rbus_monitor.sv"
    `include "@@_rbus_coverage.sv"
    `include "@@_rbus_driver.sv"
    `include "@@_rbus_sequence_base.sv"
    `include "@@_rbus_sequence_simple.sv"
    `include "@@_rbus_sequence_random.sv"
    `include "@@_rbus_agent.sv"
    `include "@@_rbus_reg_adapter.sv"
  endpackage

`endif
