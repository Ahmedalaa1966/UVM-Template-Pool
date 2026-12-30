`ifndef @U@_@AU@_AGENT_SV
  `define @U@_@AU@_AGENT_SV

  //The @A@ agent - the base class creates the components, this class only picks their types
  class @@_@A@_agent extends uvm_ext_agent#(.VIRTUAL_INTF(@@_@A@_vif), .ITEM_MON(@@_@A@_item_mon), .ITEM_DRV(@@_@A@_item_drv));

    `uvm_component_utils(@@_@A@_agent)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      uvm_ext_agent_config#(.VIRTUAL_INTF(@@_@A@_vif))::type_id::set_inst_override(@@_@A@_agent_config::get_type(), "agent_config", this);
      uvm_ext_monitor#(.VIRTUAL_INTF(@@_@A@_vif), .ITEM_MON(@@_@A@_item_mon))::type_id::set_inst_override(@@_@A@_monitor::get_type(), "monitor", this);
      uvm_ext_coverage#(.VIRTUAL_INTF(@@_@A@_vif), .ITEM_MON(@@_@A@_item_mon))::type_id::set_inst_override(@@_@A@_coverage::get_type(), "coverage", this);
      uvm_ext_driver#(.VIRTUAL_INTF(@@_@A@_vif), .ITEM_DRV(@@_@A@_item_drv))::type_id::set_inst_override(@@_@A@_driver::get_type(), "driver", this);
    endfunction

  endclass

`endif
