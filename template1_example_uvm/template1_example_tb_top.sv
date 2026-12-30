`timescale 1ns/1ps

module tb_top;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import template1_example_tb_pkg::*;

    // ---------------------------------------------------
    // Clock
    // ---------------------------------------------------
    logic clk = 1'b0;
    always #5 clk = ~clk;                 // 10 ns period

    // ---------------------------------------------------
    // Interface
    // ---------------------------------------------------
    template1_example_if template1_example_vif (clk);

    // ---------------------------------------------------
    // DUT
    // ---------------------------------------------------


    // ---------------------------------------------------
    // Reset (active high)
    // ---------------------------------------------------

    // ---------------------------------------------------
    // UVM start
    // ---------------------------------------------------
    initial begin
        uvm_config_db#(virtual template1_example_if)::set(null, "*", "vif", template1_example_vif);
        run_test("template1_example_test");            // +UVM_TESTNAME on the command line overrides this
    end

endmodule : tb_top
