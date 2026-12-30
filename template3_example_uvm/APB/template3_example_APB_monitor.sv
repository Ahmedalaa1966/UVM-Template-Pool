`ifndef TEMPLATE3_EXAMPLE_APB_MONITOR_SV
  `define TEMPLATE3_EXAMPLE_APB_MONITOR_SV

  //Monitor of the APB agent
  class template3_example_APB_monitor extends uvm_ext_monitor#(.VIRTUAL_INTF(template3_example_APB_vif), .ITEM_MON(template3_example_APB_item_mon));

    //Pointer to the agent configuration
    template3_example_APB_agent_config agent_config;

    `uvm_component_utils(template3_example_APB_monitor)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      //Record the collected items as UVM transactions
      recording_detail = UVM_FULL;
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);

      if($cast(agent_config, super.agent_config) == 0) begin
        `uvm_fatal("ALGORITHM_ISSUE", $sformatf("Could not cast %0s to %0s",
          super.agent_config.get_type_name(), template3_example_APB_agent_config::type_id::type_name))
      end
    endfunction

    //Task which collects one single item from the bus
    protected virtual task collect_transaction();
      template3_example_APB_vif vif = agent_config.get_vif();
      template3_example_APB_item_mon item = template3_example_APB_item_mon::type_id::create("item");

      while(vif.valid !== 1) begin
        @(posedge vif.clk);
        item.prev_item_delay++;
      end

      item.data   = vif.data;
      item.length = 1;

      //The text shown in the box of the transaction in the waveform
      item.set_name($sformatf("data:%0h", item.data));
      void'(begin_tr(item, "APB_ITEM", item.get_name()));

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
