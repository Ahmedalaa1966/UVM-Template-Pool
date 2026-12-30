`ifndef TEMPLATE3_EXAMPLE_RBUS_MONITOR_SV
  `define TEMPLATE3_EXAMPLE_RBUS_MONITOR_SV

  //Monitor of the rbus agent
  class template3_example_rbus_monitor extends uvm_ext_monitor#(.VIRTUAL_INTF(template3_example_rbus_vif), .ITEM_MON(template3_example_rbus_item_mon));

    //Pointer to the agent configuration
    template3_example_rbus_agent_config agent_config;

    `uvm_component_utils(template3_example_rbus_monitor)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      //Record the collected items as UVM transactions
      recording_detail = UVM_FULL;
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);

      if($cast(agent_config, super.agent_config) == 0) begin
        `uvm_fatal("ALGORITHM_ISSUE", $sformatf("Could not cast %0s to %0s",
          super.agent_config.get_type_name(), template3_example_rbus_agent_config::type_id::type_name))
      end
    endfunction

    //Task which collects one single item from the bus
    protected virtual task collect_transaction();
      template3_example_rbus_vif vif = agent_config.get_vif();
      template3_example_rbus_item_mon item = template3_example_rbus_item_mon::type_id::create("item");

      while(vif.valid !== 1) begin
        @(posedge vif.clk);
        item.prev_item_delay++;
      end

      item.dir    = template3_example_rbus_dir'(vif.write);
      item.addr   = vif.addr;
      item.length = 1;

      if(item.dir == TEMPLATE3_EXAMPLE_RBUS_WRITE) begin
        item.data = vif.data;
      end

      //Mark the start - the item is recorded once all its fields are known
      void'(item.begin_tr());

      while(vif.ready !== 1) begin
        @(posedge vif.clk);
        item.length++;
      end

      item.response = template3_example_rbus_response'(vif.err);

      if(item.dir == TEMPLATE3_EXAMPLE_RBUS_READ) begin
        item.data = vif.rdata;
      end

      //The text shown in the box of the transaction in the waveform
      item.set_name($sformatf("%0s addr:%0h data:%0h %0s", item.dir.name(), item.addr, item.data, item.response.name()));
      void'(begin_tr(item, "RBUS_ITEM", item.get_name(), "", item.get_begin_time()));
      end_tr(item);

      output_port.write(item);

      `uvm_info("DEBUG", $sformatf("Monitored item: %0s", item.convert2string()), UVM_HIGH)

      @(posedge vif.clk);
    endtask

  endclass

`endif
