`ifndef TEMPLATE3_EXAMPLE_RBUS_DRIVER_SV
  `define TEMPLATE3_EXAMPLE_RBUS_DRIVER_SV

  //Driver of the rbus agent
  class template3_example_rbus_driver extends uvm_ext_driver#(.VIRTUAL_INTF(template3_example_rbus_vif), .ITEM_DRV(template3_example_rbus_item_drv));

    //Pointer to the agent configuration
    template3_example_rbus_agent_config agent_config;

    `uvm_component_utils(template3_example_rbus_driver)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);

      if($cast(agent_config, super.agent_config) == 0) begin
        `uvm_fatal("ALGORITHM_ISSUE", $sformatf("Could not cast %0s to %0s",
          super.agent_config.get_type_name(), template3_example_rbus_agent_config::type_id::type_name))
      end
    endfunction

    //Task which drives one single item on the bus
    protected virtual task drive_transaction(template3_example_rbus_item_drv item);
      template3_example_rbus_vif vif = agent_config.get_vif();

      `uvm_info("DEBUG", $sformatf("Driving \"%0s\": %0s", item.get_full_name(), item.convert2string()), UVM_HIGH)

      repeat(item.pre_drive_delay) begin
        @(posedge vif.clk);
      end

      vif.valid <= 1;
      vif.write <= bit'(item.dir);
      vif.addr  <= item.addr;
      vif.data  <= (item.dir == TEMPLATE3_EXAMPLE_RBUS_WRITE) ? item.data : 0;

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
      template3_example_rbus_vif vif = agent_config.get_vif();

      super.handle_reset(phase);

      vif.valid <= 0;
      vif.write <= 0;
      vif.addr  <= 0;
      vif.data  <= 0;
    endfunction

  endclass

`endif
