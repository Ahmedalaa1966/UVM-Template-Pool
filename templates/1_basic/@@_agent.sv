`include "uvm_macros.svh"

class @@_agent extends uvm_agent;

    `uvm_component_utils(@@_agent)                                 // factory registration

    @@_driver    drvh;                                             // driver handle
    @@_monitor   monh;                                             // monitor handle
    @@_sequencer sqrh;                                             // sequencer handle
    virtual @@_if vif;                                             // virtual interface handle

    function new(string name = "@@_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // get the virtual interface from the top through the config db
        if (!uvm_config_db#(virtual @@_if)::get(this, "", "vif", vif))
            `uvm_fatal("NO_VIF", "virtual interface not received")

        monh = @@_monitor::type_id::create("monh", this);          // monitor always created

        if (get_is_active() == UVM_ACTIVE) begin                   // driver + sequencer only if active
            drvh = @@_driver   ::type_id::create("drvh", this);
            sqrh = @@_sequencer::type_id::create("sqrh", this);
        end
    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        monh.vif = vif;                                            // pass vif to the monitor

        if (get_is_active() == UVM_ACTIVE) begin
            drvh.seq_item_port.connect(sqrh.seq_item_export);      // driver <-> sequencer TLM connection
            drvh.vif = vif;                                        // pass vif to the driver
        end
    endfunction : connect_phase

endclass : @@_agent
