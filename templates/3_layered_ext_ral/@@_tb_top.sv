`timescale 1ns/1ps

`include "uvm_macros.svh"
`include "@@_test_pkg.sv"

module @@_tb_top;
  import uvm_pkg::*;
  import @@_test_pkg::*;

  //Clock - 10 ns period
  reg clk;

  initial begin
    clk = 0;
    forever begin
      clk = #5ns ~clk;
    end
  end

  //Interfaces
  @@_@A@_if @A@_if(.clk(clk));
  @@_rbus_if rbus_if(.clk(clk));
  //Reset, active low
  initial begin
    @A@_if.rst_n = 1;
    rbus_if.rst_n = 1;
    #3ns;

    @A@_if.rst_n = 0;
    rbus_if.rst_n = 0;
    #30ns;

    @A@_if.rst_n = 1;
    rbus_if.rst_n = 1;
  end

  //DUT - instantiate your design here and connect it to the interfaces.
  //Until then the handshake is closed here so that the testbench runs.
  assign @A@_if.ready = 1'b1;
  assign rbus_if.ready  = 1'b1;
  assign rbus_if.rdata  = '0;
  assign rbus_if.err    = 1'b0;
  initial begin
    uvm_config_db#(virtual @@_@A@_if)::set(null, "uvm_test_top.env.@A@_agent", "vif", @A@_if);
    uvm_config_db#(virtual @@_rbus_if)::set(null, "uvm_test_top.env.rbus_agent", "vif", rbus_if);
    //+UVM_TESTNAME on the command line chooses the test
    run_test("");
  end

endmodule
