`ifndef TEMPLATE3_EXAMPLE_ENV_SV
  `define TEMPLATE3_EXAMPLE_ENV_SV

  //Top environment
  class template3_example_env extends uvm_env;

    //Configuration
    template3_example_env_config env_config;

    //Agents
    template3_example_APB_agent APB_agent;

    //Reference model
    template3_example_model model;

    //Scoreboard
    template3_example_scoreboard scoreboard;

    //Virtual sequencer
    template3_example_virtual_sequencer virtual_sequencer;

    //Register bus agent
    template3_example_rbus_agent rbus_agent;

    //Register model predictor and adapter
    uvm_reg_predictor#(template3_example_rbus_item_mon) predictor;
    template3_example_rbus_reg_adapter adapter;

    `uvm_component_utils(template3_example_env)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      env_config        = template3_example_env_config::type_id::create("env_config", this);
      APB_agent = template3_example_APB_agent::type_id::create("APB_agent", this);
      model             = template3_example_model::type_id::create("model", this);
      scoreboard        = template3_example_scoreboard::type_id::create("scoreboard", this);
      virtual_sequencer = template3_example_virtual_sequencer::type_id::create("virtual_sequencer", this);
      rbus_agent        = template3_example_rbus_agent::type_id::create("rbus_agent", this);
      predictor         = uvm_reg_predictor#(template3_example_rbus_item_mon)::type_id::create("predictor", this);
      adapter           = template3_example_rbus_reg_adapter::type_id::create("adapter");
    endfunction

    virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);

      model.env_config      = env_config;
      scoreboard.env_config = env_config;

      model.port_out_exp.connect(scoreboard.port_in_exp);

      APB_agent.monitor.output_port.connect(model.port_in_APB);
      APB_agent.monitor.output_port.connect(scoreboard.port_in_APB);
      virtual_sequencer.APB_sequencer = APB_agent.sequencer;

      virtual_sequencer.model = model;

      //Register model: drive through the register bus agent, update the mirror from its monitor
      model.reg_block.default_map.set_sequencer(rbus_agent.sequencer, adapter);
      model.reg_block.default_map.set_auto_predict(0);

      predictor.map     = model.reg_block.default_map;
      predictor.adapter = adapter;
      rbus_agent.monitor.output_port.connect(predictor.bus_in);

      virtual_sequencer.rbus_sequencer = rbus_agent.sequencer;
    endfunction

  endclass

`endif
