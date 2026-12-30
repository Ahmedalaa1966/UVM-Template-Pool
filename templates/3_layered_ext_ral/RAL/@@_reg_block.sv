`ifndef @U@_REG_BLOCK_SV
  `define @U@_REG_BLOCK_SV

  //Register block - add your registers here
  class @@_reg_block extends uvm_reg_block;

    //Registers
    rand @@_reg_ctrl CTRL;
    @@_reg_status    STATUS;

    `uvm_object_utils(@@_reg_block)

    function new(string name = "");
      super.new(name, UVM_NO_COVERAGE);
    endfunction

    virtual function void build();
      default_map = create_map(.name("map"), .base_addr('h0000), .n_bytes(4), .endian(UVM_LITTLE_ENDIAN), .byte_addressing(1));

      CTRL = @@_reg_ctrl::type_id::create("CTRL", null, get_full_name());
      CTRL.configure(this);
      CTRL.build();

      STATUS = @@_reg_status::type_id::create("STATUS", null, get_full_name());
      STATUS.configure(this);
      STATUS.build();

      //              register, offset, access
      default_map.add_reg(CTRL,   'h0000, "RW");
      default_map.add_reg(STATUS, 'h0004, "RO");

      lock_model();
    endfunction

  endclass

`endif
