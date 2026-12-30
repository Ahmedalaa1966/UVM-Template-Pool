`ifndef @U@_RBUS_REG_ADAPTER_SV
  `define @U@_RBUS_REG_ADAPTER_SV

  //Converts between the register model operations and the register bus items
  class @@_rbus_reg_adapter extends uvm_reg_adapter;

    `uvm_object_utils(@@_rbus_reg_adapter)

    function new(string name = "");
      super.new(name);
    endfunction

    //Register operation -> bus item (used by the RAL to drive the bus)
    virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
      @@_rbus_item_drv item = @@_rbus_item_drv::type_id::create("item");

      void'(item.randomize() with {
        item.dir  == ((rw.kind == UVM_WRITE) ? @U@_RBUS_WRITE : @U@_RBUS_READ);
        item.addr == rw.addr;
        item.data == rw.data;
      });

      return item;
    endfunction

    //Monitored bus item -> register operation (used by the predictor)
    virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
      @@_rbus_item_mon item_mon;

      if($cast(item_mon, bus_item) == 0) begin
        `uvm_fatal("ALGORITHM_ISSUE", $sformatf("Class not supported: %0s", bus_item.get_type_name()))
      end

      rw.kind   = (item_mon.dir == @U@_RBUS_WRITE) ? UVM_WRITE : UVM_READ;
      rw.addr   = item_mon.addr;
      rw.data   = item_mon.data;
      rw.status = (item_mon.response == @U@_RBUS_OKAY) ? UVM_IS_OK : UVM_NOT_OK;
    endfunction

  endclass

`endif
