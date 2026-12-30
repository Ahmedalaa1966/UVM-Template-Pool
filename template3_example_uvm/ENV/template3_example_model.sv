`ifndef TEMPLATE3_EXAMPLE_MODEL_SV
  `define TEMPLATE3_EXAMPLE_MODEL_SV

  //One analysis import per agent
  `uvm_analysis_imp_decl(_in_APB)

  //Reference model: receives what every agent saw and predicts what the DUT should do
  class template3_example_model extends uvm_component;

    //Pointer to the environment configuration
    template3_example_env_config env_config;

    //Register model
    template3_example_reg_block reg_block;

    //Ports receiving the items collected by the agents
    uvm_analysis_imp_in_APB#(template3_example_APB_item_mon, template3_example_model) port_in_APB;

    //Port sending the expected items to the scoreboard
    uvm_analysis_port#(uvm_sequence_item) port_out_exp;

    `uvm_component_utils(template3_example_model)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      port_in_APB = new("port_in_APB", this);
      port_out_exp = new("port_out_exp", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      reg_block = template3_example_reg_block::type_id::create("reg_block", this);
      reg_block.build();
    endfunction

    //Item collected by the APB agent
    virtual function void write_in_APB(template3_example_APB_item_mon item);
      //Predict the behavior of the DUT here and send the expected item(s):
      //port_out_exp.write(exp_item);
    endfunction

  endclass

`endif
