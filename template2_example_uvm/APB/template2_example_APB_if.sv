`ifndef TEMPLATE2_EXAMPLE_APB_IF_SV
  `define TEMPLATE2_EXAMPLE_APB_IF_SV

  `ifndef TEMPLATE2_EXAMPLE_APB_DATA_WIDTH
    `define TEMPLATE2_EXAMPLE_APB_DATA_WIDTH 32
  `endif

  //Interface of the APB agent.
  //A generic valid/ready handshake - replace the signals with the ones of your protocol.
  interface template2_example_APB_if(input clk);

    //Reset, active low
    logic rst_n;

    //Transfer request
    logic valid;

    //Transfer data
    logic[`TEMPLATE2_EXAMPLE_APB_DATA_WIDTH-1:0] data;

    //Transfer accepted
    logic ready;

  endinterface

`endif
