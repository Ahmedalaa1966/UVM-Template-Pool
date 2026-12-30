`ifndef TEMPLATE2_EXAMPLE_APB_AGENT_SV
  `define TEMPLATE2_EXAMPLE_APB_AGENT_SV

  //The APB agent - the base class creates the components, this class only picks their types
  class template2_example_APB_agent extends uvm_ext_agent#(.VIRTUAL_INTF(template2_example_APB_vif), .ITEM_MON(template2_example_APB_item_mon), .ITEM_DRV(template2_example_APB_item_drv));

    `uvm_component_utils(template2_example_APB_agent)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      uvm_ext_agent_config#(.VIRTUAL_INTF(template2_example_APB_vif))::type_id::set_inst_override(template2_example_APB_agent_config::get_type(), "agent_config", this);
      uvm_ext_monitor#(.VIRTUAL_INTF(template2_example_APB_vif), .ITEM_MON(template2_example_APB_item_mon))::type_id::set_inst_override(template2_example_APB_monitor::get_type(), "monitor", this);
      uvm_ext_coverage#(.VIRTUAL_INTF(template2_example_APB_vif), .ITEM_MON(template2_example_APB_item_mon))::type_id::set_inst_override(template2_example_APB_coverage::get_type(), "coverage", this);
      uvm_ext_driver#(.VIRTUAL_INTF(template2_example_APB_vif), .ITEM_DRV(template2_example_APB_item_drv))::type_id::set_inst_override(template2_example_APB_driver::get_type(), "driver", this);
    endfunction

  endclass

`endif
