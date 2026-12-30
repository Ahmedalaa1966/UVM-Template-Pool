`ifndef TEMPLATE2_EXAMPLE_PKG_SV
  `define TEMPLATE2_EXAMPLE_PKG_SV

  `include "uvm_macros.svh"
  `include "uvm_ext_pkg.sv"
  `include "template2_example_APB_pkg.sv"

  package template2_example_pkg;
    import uvm_pkg::*;
    import uvm_ext_pkg::*;
    import template2_example_APB_pkg::*;

    `include "template2_example_env_config.sv"
    `include "template2_example_model.sv"
    `include "template2_example_scoreboard.sv"
    `include "template2_example_virtual_sequencer.sv"
    `include "template2_example_env.sv"
    `include "template2_example_virtual_sequence_base.sv"
    `include "template2_example_virtual_sequence_random.sv"
  endpackage

`endif
