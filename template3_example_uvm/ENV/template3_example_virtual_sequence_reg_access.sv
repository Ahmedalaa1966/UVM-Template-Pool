`ifndef TEMPLATE3_EXAMPLE_VIRTUAL_SEQUENCE_REG_ACCESS_SV
  `define TEMPLATE3_EXAMPLE_VIRTUAL_SEQUENCE_REG_ACCESS_SV

  //Random accesses to all the registers through the register model
  class template3_example_virtual_sequence_reg_access extends template3_example_virtual_sequence_base;

    //Number of accesses
    rand int unsigned num_accesses;

    constraint num_accesses_default {
      soft num_accesses inside {[20:50]};
    }

    `uvm_object_utils(template3_example_virtual_sequence_reg_access)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual task body();
      uvm_reg        registers[$];
      uvm_status_e   status;
      uvm_reg_data_t data;

      p_sequencer.model.reg_block.get_registers(registers);

      repeat(num_accesses) begin
        uvm_reg register = registers[$urandom_range(registers.size() - 1, 0)];

        if($urandom_range(1, 0) && (register.get_rights() != "RO")) begin
          void'(register.randomize());
          register.update(status);
        end
        else begin
          register.read(status, data);
        end
      end
    endtask

  endclass

`endif
