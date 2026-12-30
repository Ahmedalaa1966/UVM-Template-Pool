`timescale 1ns/1ps

`include "uvm_macros.svh"
`include "template2_example_test_pkg.sv"

module template2_example_tb_top;
  import uvm_pkg::*;
  import template2_example_test_pkg::*;

  //Clock - 10 ns period
  reg clk;

  initial begin
    clk = 0;
    forever begin
      clk = #5ns ~clk;
    end
  end

  //Interfaces
  template2_example_APB_if APB_if(.clk(clk));
  //Reset, active low
  initial begin
    APB_if.rst_n = 1;
    #3ns;

    APB_if.rst_n = 0;
    #30ns;

    APB_if.rst_n = 1;
  end

  //DUT - instantiate your design here and connect it to the interfaces.
  //Until then the handshake is closed here so that the testbench runs.
  assign APB_if.ready = 1'b1;
  initial begin
    uvm_config_db#(virtual template2_example_APB_if)::set(null, "uvm_test_top.env.APB_agent", "vif", APB_if);
    //+UVM_TESTNAME on the command line chooses the test
    run_test("");
  end

endmodule
