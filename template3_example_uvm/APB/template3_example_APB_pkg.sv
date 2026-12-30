`ifndef TEMPLATE3_EXAMPLE_APB_PKG_SV
  `define TEMPLATE3_EXAMPLE_APB_PKG_SV

  `include "uvm_macros.svh"
  `include "uvm_ext_pkg.sv"
  `include "template3_example_APB_if.sv"

  package template3_example_APB_pkg;
    import uvm_pkg::*;
    import uvm_ext_pkg::*;

    `include "template3_example_APB_types.sv"
    `include "template3_example_APB_item_base.sv"
    `include "template3_example_APB_item_drv.sv"
    `include "template3_example_APB_item_mon.sv"
    `include "template3_example_APB_agent_config.sv"
    `include "template3_example_APB_monitor.sv"
    `include "template3_example_APB_coverage.sv"
    `include "template3_example_APB_driver.sv"
    `include "template3_example_APB_sequence_base.sv"
    `include "template3_example_APB_sequence_simple.sv"
    `include "template3_example_APB_sequence_random.sv"
    `include "template3_example_APB_agent.sv"
  endpackage

`endif
