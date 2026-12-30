`ifndef @U@_RBUS_TYPES_SV
  `define @U@_RBUS_TYPES_SV

  //Virtual interface type
  typedef virtual @@_rbus_if @@_rbus_vif;

  //Direction
  typedef enum bit {@U@_RBUS_READ = 0, @U@_RBUS_WRITE = 1} @@_rbus_dir;

  //Response
  typedef enum bit {@U@_RBUS_OKAY = 0, @U@_RBUS_ERR = 1} @@_rbus_response;

  //Address type
  typedef bit[`@U@_RBUS_ADDR_WIDTH-1:0] @@_rbus_addr;

  //Data type
  typedef bit[`@U@_RBUS_DATA_WIDTH-1:0] @@_rbus_data;

`endif
