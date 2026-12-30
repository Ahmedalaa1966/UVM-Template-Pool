`include "uvm_macros.svh"

class @@_env extends uvm_env;

    `uvm_component_utils(@@_env)

    @@_agent      agenth;
    @@_scoreboard scbh;
    @@_coverage   covh;

    function new(string name = "@@_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agenth = @@_agent     ::type_id::create("agenth", this);   // agent
        scbh   = @@_scoreboard::type_id::create("scbh",   this);   // scoreboard
        covh   = @@_coverage  ::type_id::create("covh",   this);   // coverage collector
        `uvm_info(get_type_name(), "@@ Environment build phase", UVM_LOW)
    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agenth.monh.mon_ap.connect(scbh.analysis_export);          // monitor -> scoreboard
        agenth.monh.mon_ap.connect(covh.analysis_export);          // monitor -> coverage
    endfunction : connect_phase

endclass : @@_env
