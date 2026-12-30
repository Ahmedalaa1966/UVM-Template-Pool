`ifndef @U@_VIRTUAL_SEQUENCE_RANDOM_SV
  `define @U@_VIRTUAL_SEQUENCE_RANDOM_SV

  //Runs a random sequence on every agent in parallel
  class @@_virtual_sequence_random extends @@_virtual_sequence_base;

    `uvm_object_utils(@@_virtual_sequence_random)

    function new(string name = "");
      super.new(name);
    endfunction

    virtual task body();
      fork
//>>FOR_EACH_AGENT
        begin
          @@_@A@_sequence_random seq_@A@;

          `uvm_do_on(seq_@A@, p_sequencer.@A@_sequencer)
        end
//<<END_FOR_EACH_AGENT
      join
    endtask

  endclass

`endif
