`ifndef TEMPLATE3_EXAMPLE_RBUS_AGENT_SV
  `define TEMPLATE3_EXAMPLE_RBUS_AGENT_SV

  //The rbus agent - the base class creates the components, this class only picks their types
  class template3_example_rbus_agent extends uvm_ext_agent#(.VIRTUAL_INTF(template3_example_rbus_vif), .ITEM_MON(template3_example_rbus_item_mon), .ITEM_DRV(template3_example_rbus_item_drv));

    `uvm_component_utils(template3_example_rbus_agent)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      uvm_ext_agent_config#(.VIRTUAL_INTF(template3_example_rbus_vif))::type_id::set_inst_override(template3_example_rbus_agent_config::get_type(), "agent_config", this);
      uvm_ext_monitor#(.VIRTUAL_INTF(template3_example_rbus_vif), .ITEM_MON(template3_example_rbus_item_mon))::type_id::set_inst_override(template3_example_rbus_monitor::get_type(), "monitor", this);
      uvm_ext_coverage#(.VIRTUAL_INTF(template3_example_rbus_vif), .ITEM_MON(template3_example_rbus_item_mon))::type_id::set_inst_override(template3_example_rbus_coverage::get_type(), "coverage", this);
      uvm_ext_driver#(.VIRTUAL_INTF(template3_example_rbus_vif), .ITEM_DRV(template3_example_rbus_item_drv))::type_id::set_inst_override(template3_example_rbus_driver::get_type(), "driver", this);
    endfunction

  endclass

`endif
