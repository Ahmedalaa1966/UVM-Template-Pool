`ifndef TEMPLATE3_EXAMPLE_VIRTUAL_SEQUENCER_SV
  `define TEMPLATE3_EXAMPLE_VIRTUAL_SEQUENCER_SV

  //Virtual sequencer: gives the virtual sequences access to every agent's sequencer
  class template3_example_virtual_sequencer extends uvm_sequencer;

    //Sequencers of the agents
    uvm_ext_sequencer#(.ITEM_DRV(template3_example_APB_item_drv)) APB_sequencer;

    //Sequencer of the register bus agent
    uvm_ext_sequencer#(.ITEM_DRV(template3_example_rbus_item_drv)) rbus_sequencer;

    //Pointer to the model
    template3_example_model model;

    `uvm_component_utils(template3_example_virtual_sequencer)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

  endclass

`endif
