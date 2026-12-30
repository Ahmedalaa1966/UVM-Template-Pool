`ifndef @U@_RBUS_IF_SV
  `define @U@_RBUS_IF_SV

  `ifndef @U@_RBUS_DATA_WIDTH
    `define @U@_RBUS_DATA_WIDTH 32
  `endif

  `ifndef @U@_RBUS_ADDR_WIDTH
    `define @U@_RBUS_ADDR_WIDTH 16
  `endif

  //Interface of the register bus (rbus) agent.
  //A generic register bus - replace the signals with the ones of your protocol (APB, AXI-Lite, ...).
  interface @@_rbus_if(input clk);

    //Reset, active low
    logic rst_n;

    //Transfer request
    logic valid;

    //Direction: 1 - write, 0 - read
    logic write;

    //Address
    logic[`@U@_RBUS_ADDR_WIDTH-1:0] addr;

    //Write data
    logic[`@U@_RBUS_DATA_WIDTH-1:0] data;

    //Read data
    logic[`@U@_RBUS_DATA_WIDTH-1:0] rdata;

    //Transfer accepted
    logic ready;

    //Error response, valid when ready is 1
    logic err;

  endinterface

`endif
