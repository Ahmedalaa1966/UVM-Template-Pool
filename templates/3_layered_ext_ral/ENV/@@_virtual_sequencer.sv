`ifndef @U@_VIRTUAL_SEQUENCER_SV
  `define @U@_VIRTUAL_SEQUENCER_SV

  //Virtual sequencer: gives the virtual sequences access to every agent's sequencer
  class @@_virtual_sequencer extends uvm_sequencer;

    //Sequencers of the agents
    uvm_ext_sequencer#(.ITEM_DRV(@@_@A@_item_drv)) @A@_sequencer;

    //Sequencer of the register bus agent
    uvm_ext_sequencer#(.ITEM_DRV(@@_rbus_item_drv)) rbus_sequencer;

    //Pointer to the model
    @@_model model;

    `uvm_component_utils(@@_virtual_sequencer)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

  endclass

`endif
