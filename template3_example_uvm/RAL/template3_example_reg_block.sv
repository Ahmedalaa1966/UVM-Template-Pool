`ifndef TEMPLATE3_EXAMPLE_REG_BLOCK_SV
  `define TEMPLATE3_EXAMPLE_REG_BLOCK_SV

  //Register block - add your registers here
  class template3_example_reg_block extends uvm_reg_block;

    //Registers
    rand template3_example_reg_ctrl CTRL;
    template3_example_reg_status    STATUS;

    `uvm_object_utils(template3_example_reg_block)

    function new(string name = "");
      super.new(name, UVM_NO_COVERAGE);
    endfunction

    virtual function void build();
      default_map = create_map(.name("map"), .base_addr('h0000), .n_bytes(4), .endian(UVM_LITTLE_ENDIAN), .byte_addressing(1));

      CTRL = template3_example_reg_ctrl::type_id::create("CTRL", null, get_full_name());
      CTRL.configure(this);
      CTRL.build();

      STATUS = template3_example_reg_status::type_id::create("STATUS", null, get_full_name());
      STATUS.configure(this);
      STATUS.build();

      //              register, offset, access
      default_map.add_reg(CTRL,   'h0000, "RW");
      default_map.add_reg(STATUS, 'h0004, "RO");

      lock_model();
    endfunction

  endclass

`endif
