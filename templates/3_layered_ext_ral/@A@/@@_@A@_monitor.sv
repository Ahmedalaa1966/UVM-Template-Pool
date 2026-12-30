`ifndef @U@_@AU@_MONITOR_SV
  `define @U@_@AU@_MONITOR_SV

  //Monitor of the @A@ agent
  class @@_@A@_monitor extends uvm_ext_monitor#(.VIRTUAL_INTF(@@_@A@_vif), .ITEM_MON(@@_@A@_item_mon));

    //Pointer to the agent configuration
    @@_@A@_agent_config agent_config;

    `uvm_component_utils(@@_@A@_monitor)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      //Record the collected items as UVM transactions
      recording_detail = UVM_FULL;
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);

      if($cast(agent_config, super.agent_config) == 0) begin
        `uvm_fatal("ALGORITHM_ISSUE", $sformatf("Could not cast %0s to %0s",
          super.agent_config.get_type_name(), @@_@A@_agent_config::type_id::type_name))
      end
    endfunction

    //Task which collects one single item from the bus
    protected virtual task collect_transaction();
      @@_@A@_vif vif = agent_config.get_vif();
      @@_@A@_item_mon item = @@_@A@_item_mon::type_id::create("item");

      while(vif.valid !== 1) begin
        @(posedge vif.clk);
        item.prev_item_delay++;
      end

      item.data   = vif.data;
      item.length = 1;

      //The text shown in the box of the transaction in the waveform
      item.set_name($sformatf("data:%0h", item.data));
      void'(begin_tr(item, "@AU@_ITEM", item.get_name()));

      while(vif.ready !== 1) begin
        @(posedge vif.clk);
        item.length++;
      end

      end_tr(item);

      output_port.write(item);

      `uvm_info("DEBUG", $sformatf("Monitored item: %0s", item.convert2string()), UVM_HIGH)

      @(posedge vif.clk);
    endtask

  endclass

`endif
