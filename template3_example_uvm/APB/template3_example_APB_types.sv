`ifndef TEMPLATE3_EXAMPLE_APB_TYPES_SV
  `define TEMPLATE3_EXAMPLE_APB_TYPES_SV

  //Virtual interface type
  typedef virtual template3_example_APB_if template3_example_APB_vif;

  //Data type
  typedef bit[`TEMPLATE3_EXAMPLE_APB_DATA_WIDTH-1:0] template3_example_APB_data;

`endif
