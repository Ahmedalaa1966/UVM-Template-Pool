`ifndef TEMPLATE3_EXAMPLE_RBUS_TYPES_SV
  `define TEMPLATE3_EXAMPLE_RBUS_TYPES_SV

  //Virtual interface type
  typedef virtual template3_example_rbus_if template3_example_rbus_vif;

  //Direction
  typedef enum bit {TEMPLATE3_EXAMPLE_RBUS_READ = 0, TEMPLATE3_EXAMPLE_RBUS_WRITE = 1} template3_example_rbus_dir;

  //Response
  typedef enum bit {TEMPLATE3_EXAMPLE_RBUS_OKAY = 0, TEMPLATE3_EXAMPLE_RBUS_ERR = 1} template3_example_rbus_response;

  //Address type
  typedef bit[`TEMPLATE3_EXAMPLE_RBUS_ADDR_WIDTH-1:0] template3_example_rbus_addr;

  //Data type
  typedef bit[`TEMPLATE3_EXAMPLE_RBUS_DATA_WIDTH-1:0] template3_example_rbus_data;

`endif
