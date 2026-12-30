`ifndef TEMPLATE3_EXAMPLE_RBUS_PKG_SV
  `define TEMPLATE3_EXAMPLE_RBUS_PKG_SV

  `include "uvm_macros.svh"
  `include "uvm_ext_pkg.sv"
  `include "template3_example_rbus_if.sv"

  package template3_example_rbus_pkg;
    import uvm_pkg::*;
    import uvm_ext_pkg::*;

    `include "template3_example_rbus_types.sv"
    `include "template3_example_rbus_item_base.sv"
    `include "template3_example_rbus_item_drv.sv"
    `include "template3_example_rbus_item_mon.sv"
    `include "template3_example_rbus_agent_config.sv"
    `include "template3_example_rbus_monitor.sv"
    `include "template3_example_rbus_coverage.sv"
    `include "template3_example_rbus_driver.sv"
    `include "template3_example_rbus_sequence_base.sv"
    `include "template3_example_rbus_sequence_simple.sv"
    `include "template3_example_rbus_sequence_random.sv"
    `include "template3_example_rbus_agent.sv"
    `include "template3_example_rbus_reg_adapter.sv"
  endpackage

`endif
