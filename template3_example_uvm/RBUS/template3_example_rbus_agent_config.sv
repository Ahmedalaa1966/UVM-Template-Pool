`ifndef TEMPLATE3_EXAMPLE_RBUS_AGENT_CONFIG_SV
  `define TEMPLATE3_EXAMPLE_RBUS_AGENT_CONFIG_SV

  //Configuration of the rbus agent
  class template3_example_rbus_agent_config extends uvm_ext_agent_config#(.VIRTUAL_INTF(template3_example_rbus_vif));

    `uvm_component_utils(template3_example_rbus_agent_config)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    //Task for waiting the reset to start
    virtual task wait_reset_start();
      if(vif.rst_n !== 0) begin
        @(negedge vif.rst_n);
      end
    endtask

    //Task for waiting the reset to be finished
    virtual task wait_reset_end();
      while(vif.rst_n == 0) begin
        @(posedge vif.clk);
      end
    endtask

  endclass

`endif
