`ifndef @U@_RBUS_DRIVER_SV
  `define @U@_RBUS_DRIVER_SV

  //Driver of the rbus agent
  class @@_rbus_driver extends uvm_ext_driver#(.VIRTUAL_INTF(@@_rbus_vif), .ITEM_DRV(@@_rbus_item_drv));

    //Pointer to the agent configuration
    @@_rbus_agent_config agent_config;

    `uvm_component_utils(@@_rbus_driver)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);

      if($cast(agent_config, super.agent_config) == 0) begin
        `uvm_fatal("ALGORITHM_ISSUE", $sformatf("Could not cast %0s to %0s",
          super.agent_config.get_type_name(), @@_rbus_agent_config::type_id::type_name))
      end
    endfunction

    //Task which drives one single item on the bus
    protected virtual task drive_transaction(@@_rbus_item_drv item);
      @@_rbus_vif vif = agent_config.get_vif();

      `uvm_info("DEBUG", $sformatf("Driving \"%0s\": %0s", item.get_full_name(), item.convert2string()), UVM_HIGH)

      repeat(item.pre_drive_delay) begin
        @(posedge vif.clk);
      end

      vif.valid <= 1;
      vif.write <= bit'(item.dir);
      vif.addr  <= item.addr;
      vif.data  <= (item.dir == @U@_RBUS_WRITE) ? item.data : 0;

      @(posedge vif.clk);

      while(vif.ready !== 1) begin
        @(posedge vif.clk);
      end

      vif.valid <= 0;
      vif.write <= 0;
      vif.addr  <= 0;
      vif.data  <= 0;

      repeat(item.post_drive_delay) begin
        @(posedge vif.clk);
      end
    endtask

    //Function to handle the reset
    virtual function void handle_reset(uvm_phase phase);
      @@_rbus_vif vif = agent_config.get_vif();

      super.handle_reset(phase);

      vif.valid <= 0;
      vif.write <= 0;
      vif.addr  <= 0;
      vif.data  <= 0;
    endfunction

  endclass

`endif
