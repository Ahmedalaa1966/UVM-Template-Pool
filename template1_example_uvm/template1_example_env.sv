`include "uvm_macros.svh"

class template1_example_env extends uvm_env;

    `uvm_component_utils(template1_example_env)

    template1_example_agent      agenth;
    template1_example_scoreboard scbh;
    template1_example_coverage   covh;

    function new(string name = "template1_example_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agenth = template1_example_agent     ::type_id::create("agenth", this);   // agent
        scbh   = template1_example_scoreboard::type_id::create("scbh",   this);   // scoreboard
        covh   = template1_example_coverage  ::type_id::create("covh",   this);   // coverage collector
        `uvm_info(get_type_name(), "template1_example Environment build phase", UVM_LOW)
    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agenth.monh.mon_ap.connect(scbh.analysis_export);          // monitor -> scoreboard
        agenth.monh.mon_ap.connect(covh.analysis_export);          // monitor -> coverage
    endfunction : connect_phase

endclass : template1_example_env
