`ifndef TEMPLATE2_EXAMPLE_APB_TYPES_SV
  `define TEMPLATE2_EXAMPLE_APB_TYPES_SV

  //Virtual interface type
  typedef virtual template2_example_APB_if template2_example_APB_vif;

  //Data type
  typedef bit[`TEMPLATE2_EXAMPLE_APB_DATA_WIDTH-1:0] template2_example_APB_data;

`endif
