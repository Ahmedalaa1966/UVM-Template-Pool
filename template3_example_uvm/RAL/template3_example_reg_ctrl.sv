`ifndef TEMPLATE3_EXAMPLE_REG_CTRL_SV
  `define TEMPLATE3_EXAMPLE_REG_CTRL_SV

  //Example control register - replace the fields with the ones from your specification
  class template3_example_reg_ctrl extends uvm_reg;

    //Enable
    rand uvm_reg_field ENABLE;

    //Mode
    rand uvm_reg_field MODE;

    `uvm_object_utils(template3_example_reg_ctrl)

    function new(string name = "");
      super.new(.name(name), .n_bits(32), .has_coverage(UVM_NO_COVERAGE));
    endfunction

    virtual function void build();
      ENABLE = uvm_reg_field::type_id::create("ENABLE", null, get_full_name());
      MODE   = uvm_reg_field::type_id::create("MODE",   null, get_full_name());

      //          parent, size, lsb_pos, access, volatile, reset, has_reset, is_rand, individually_accessible
      ENABLE.configure(this, 1, 0, "RW", 0, 0, 1, 1, 0);
      MODE.configure  (this, 2, 4, "RW", 0, 0, 1, 1, 0);
    endfunction

  endclass

`endif
