`ifndef @U@_SCOREBOARD_SV
  `define @U@_SCOREBOARD_SV

  `uvm_analysis_imp_decl(_exp)
  `uvm_analysis_imp_decl(_sb_@A@)

  //Scoreboard: compares the expected items from the model with the ones seen by the agents
  class @@_scoreboard extends uvm_component;

    //Pointer to the environment configuration
    @@_env_config env_config;

    //Port receiving the expected items from the model
    uvm_analysis_imp_exp#(uvm_sequence_item, @@_scoreboard) port_in_exp;

    //Ports receiving the items collected by the agents
    uvm_analysis_imp_sb_@A@#(@@_@A@_item_mon, @@_scoreboard) port_in_@A@;

    //Expected items not yet matched
    protected uvm_sequence_item exp_items[$];

    //Results
    protected int unsigned num_matches;
    protected int unsigned num_mismatches;

    `uvm_component_utils(@@_scoreboard)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      port_in_exp = new("port_in_exp", this);
      port_in_@A@ = new("port_in_@A@", this);
    endfunction

    //Expected item from the model
    virtual function void write_exp(uvm_sequence_item item);
      exp_items.push_back(item);
    endfunction

//>>FOR_EACH_AGENT
    //Item collected by the @A@ agent - compare it here with the expected one:
    //if(env_config.get_has_checks()) begin ... num_matches++ / num_mismatches++ and `uvm_error ... end
    virtual function void write_sb_@A@(@@_@A@_item_mon item);
    endfunction

//<<END_FOR_EACH_AGENT
    virtual function void check_phase(uvm_phase phase);
      super.check_phase(phase);

      if(env_config.get_has_checks() && (exp_items.size() != 0)) begin
        `uvm_error("DUT_ERROR", $sformatf("%0d expected item(s) were never received", exp_items.size()))
      end
    endfunction

    virtual function void report_phase(uvm_phase phase);
      super.report_phase(phase);

      `uvm_info("RESULTS", $sformatf("matches: %0d, mismatches: %0d", num_matches, num_mismatches), UVM_NONE)
    endfunction

  endclass

`endif
