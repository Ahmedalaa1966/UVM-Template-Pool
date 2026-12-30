`ifndef @U@_MODEL_SV
  `define @U@_MODEL_SV

  //One analysis import per agent
  `uvm_analysis_imp_decl(_in_@A@)

  //Reference model: receives what every agent saw and predicts what the DUT should do
  class @@_model extends uvm_component;

    //Pointer to the environment configuration
    @@_env_config env_config;

    //Register model
    @@_reg_block reg_block;

    //Ports receiving the items collected by the agents
    uvm_analysis_imp_in_@A@#(@@_@A@_item_mon, @@_model) port_in_@A@;

    //Port sending the expected items to the scoreboard
    uvm_analysis_port#(uvm_sequence_item) port_out_exp;

    `uvm_component_utils(@@_model)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      port_in_@A@ = new("port_in_@A@", this);
      port_out_exp = new("port_out_exp", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      reg_block = @@_reg_block::type_id::create("reg_block", this);
      reg_block.build();
    endfunction

//>>FOR_EACH_AGENT
    //Item collected by the @A@ agent
    virtual function void write_in_@A@(@@_@A@_item_mon item);
      //Predict the behavior of the DUT here and send the expected item(s):
      //port_out_exp.write(exp_item);
    endfunction

//<<END_FOR_EACH_AGENT
  endclass

`endif
