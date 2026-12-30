`ifndef TEMPLATE3_EXAMPLE_PKG_SV
  `define TEMPLATE3_EXAMPLE_PKG_SV

  `include "uvm_macros.svh"
  `include "uvm_ext_pkg.sv"
  `include "template3_example_APB_pkg.sv"
  `include "template3_example_rbus_pkg.sv"
  `include "template3_example_reg_pkg.sv"

  package template3_example_pkg;
    import uvm_pkg::*;
    import uvm_ext_pkg::*;
    import template3_example_APB_pkg::*;
    import template3_example_rbus_pkg::*;
    import template3_example_reg_pkg::*;

    `include "template3_example_env_config.sv"
    `include "template3_example_model.sv"
    `include "template3_example_scoreboard.sv"
    `include "template3_example_virtual_sequencer.sv"
    `include "template3_example_env.sv"
    `include "template3_example_virtual_sequence_base.sv"
    `include "template3_example_virtual_sequence_random.sv"
    `include "template3_example_virtual_sequence_reg_access.sv"
  endpackage

`endif
