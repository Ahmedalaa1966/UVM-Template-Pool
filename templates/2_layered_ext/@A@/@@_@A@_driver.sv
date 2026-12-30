`ifndef @U@_@AU@_DRIVER_SV
  `define @U@_@AU@_DRIVER_SV

  //Driver of the @A@ agent
  class @@_@A@_driver extends uvm_ext_driver#(.VIRTUAL_INTF(@@_@A@_vif), .ITEM_DRV(@@_@A@_item_drv));

    //Pointer to the agent configuration
    @@_@A@_agent_config agent_config;

    `uvm_component_utils(@@_@A@_driver)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);

      if($cast(agent_config, super.agent_config) == 0) begin
        `uvm_fatal("ALGORITHM_ISSUE", $sformatf("Could not cast %0s to %0s",
          super.agent_config.get_type_name(), @@_@A@_agent_config::type_id::type_name))
      end
    endfunction

    //Task which drives one single item on the bus
    protected virtual task drive_transaction(@@_@A@_item_drv item);
      @@_@A@_vif vif = agent_config.get_vif();

      `uvm_info("DEBUG", $sformatf("Driving \"%0s\": %0s", item.get_full_name(), item.convert2string()), UVM_HIGH)

      repeat(item.pre_drive_delay) begin
        @(posedge vif.clk);
      end

      vif.valid <= 1;
      vif.data  <= item.data;

      @(posedge vif.clk);

      while(vif.ready !== 1) begin
        @(posedge vif.clk);
      end

      vif.valid <= 0;
      vif.data  <= 0;

      repeat(item.post_drive_delay) begin
        @(posedge vif.clk);
      end
    endtask

    //Function to handle the reset
    virtual function void handle_reset(uvm_phase phase);
      @@_@A@_vif vif = agent_config.get_vif();

      super.handle_reset(phase);

      vif.valid <= 0;
      vif.data  <= 0;
    endfunction

  endclass

`endif
