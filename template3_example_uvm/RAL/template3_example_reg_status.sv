`ifndef TEMPLATE3_EXAMPLE_REG_STATUS_SV
  `define TEMPLATE3_EXAMPLE_REG_STATUS_SV

  //Example status register - replace the fields with the ones from your specification
  class template3_example_reg_status extends uvm_reg;

    //Busy flag
    uvm_reg_field BUSY;

    //Level
    uvm_reg_field LEVEL;

    `uvm_object_utils(template3_example_reg_status)

    function new(string name = "");
      super.new(.name(name), .n_bits(32), .has_coverage(UVM_NO_COVERAGE));
    endfunction

    virtual function void build();
      BUSY  = uvm_reg_field::type_id::create("BUSY",  null, get_full_name());
      LEVEL = uvm_reg_field::type_id::create("LEVEL", null, get_full_name());

      //          parent, size, lsb_pos, access, volatile, reset, has_reset, is_rand, individually_accessible
      BUSY.configure (this, 1, 0, "RO", 1, 0, 1, 0, 0);
      LEVEL.configure(this, 8, 8, "RO", 1, 0, 1, 0, 0);
    endfunction

  endclass

`endif
