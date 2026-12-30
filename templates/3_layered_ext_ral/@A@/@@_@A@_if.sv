`ifndef @U@_@AU@_IF_SV
  `define @U@_@AU@_IF_SV

  `ifndef @U@_@AU@_DATA_WIDTH
    `define @U@_@AU@_DATA_WIDTH 32
  `endif

  //Interface of the @A@ agent.
  //A generic valid/ready handshake - replace the signals with the ones of your protocol.
  interface @@_@A@_if(input clk);

    //Reset, active low
    logic rst_n;

    //Transfer request
    logic valid;

    //Transfer data
    logic[`@U@_@AU@_DATA_WIDTH-1:0] data;

    //Transfer accepted
    logic ready;

  endinterface

`endif
