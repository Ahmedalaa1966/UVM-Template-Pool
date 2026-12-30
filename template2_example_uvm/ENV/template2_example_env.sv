`ifndef TEMPLATE2_EXAMPLE_ENV_SV
  `define TEMPLATE2_EXAMPLE_ENV_SV

  //Top environment
  class template2_example_env extends uvm_env;

    //Configuration
    template2_example_env_config env_config;

    //Agents
    template2_example_APB_agent APB_agent;

    //Reference model
    template2_example_model model;

    //Scoreboard
    template2_example_scoreboard scoreboard;

    //Virtual sequencer
    template2_example_virtual_sequencer virtual_sequencer;

    `uvm_component_utils(template2_example_env)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      env_config        = template2_example_env_config::type_id::create("env_config", this);
      APB_agent = template2_example_APB_agent::type_id::create("APB_agent", this);
      model             = template2_example_model::type_id::create("model", this);
      scoreboard        = template2_example_scoreboard::type_id::create("scoreboard", this);
      virtual_sequencer = template2_example_virtual_sequencer::type_id::create("virtual_sequencer", this);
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
    endfunction

  endclass

`endif
