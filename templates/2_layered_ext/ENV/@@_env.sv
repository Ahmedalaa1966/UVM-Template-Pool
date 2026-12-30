`ifndef @U@_ENV_SV
  `define @U@_ENV_SV

  //Top environment
  class @@_env extends uvm_env;

    //Configuration
    @@_env_config env_config;

    //Agents
    @@_@A@_agent @A@_agent;

    //Reference model
    @@_model model;

    //Scoreboard
    @@_scoreboard scoreboard;

    //Virtual sequencer
    @@_virtual_sequencer virtual_sequencer;

    `uvm_component_utils(@@_env)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      env_config        = @@_env_config::type_id::create("env_config", this);
      @A@_agent = @@_@A@_agent::type_id::create("@A@_agent", this);
      model             = @@_model::type_id::create("model", this);
      scoreboard        = @@_scoreboard::type_id::create("scoreboard", this);
      virtual_sequencer = @@_virtual_sequencer::type_id::create("virtual_sequencer", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);

      model.env_config      = env_config;
      scoreboard.env_config = env_config;

      model.port_out_exp.connect(scoreboard.port_in_exp);

//>>FOR_EACH_AGENT
      @A@_agent.monitor.output_port.connect(model.port_in_@A@);
      @A@_agent.monitor.output_port.connect(scoreboard.port_in_@A@);
      virtual_sequencer.@A@_sequencer = @A@_agent.sequencer;

//<<END_FOR_EACH_AGENT
      virtual_sequencer.model = model;
    endfunction

  endclass

`endif
