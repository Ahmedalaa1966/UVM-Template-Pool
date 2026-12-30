`ifndef TEMPLATE3_EXAMPLE_RBUS_COVERAGE_SV
  `define TEMPLATE3_EXAMPLE_RBUS_COVERAGE_SV

  //Coverage of the rbus agent
  class template3_example_rbus_coverage extends uvm_ext_coverage#(.VIRTUAL_INTF(template3_example_rbus_vif), .ITEM_MON(template3_example_rbus_item_mon));

    //Wrapper covering the bits of the data which were 1
    uvm_ext_cover_index_wrapper#(`TEMPLATE3_EXAMPLE_RBUS_DATA_WIDTH) wrap_cover_data_1;

    `uvm_component_utils(template3_example_rbus_coverage)

    covergroup cover_item with function sample(template3_example_rbus_item_mon item);
      option.per_instance = 1;

      length : coverpoint item.length {
        option.comment = "Length of the transfer";
        bins one     = {1};
        bins short_  = {[2:5]};
        bins long_   = {[6:$]};
      }

      direction : coverpoint item.dir {
        option.comment = "Direction of the access";
      }

      response : coverpoint item.response {
        option.comment = "Response of the access";
      }

      direction_x_response : cross direction, response;

      prev_item_delay : coverpoint item.prev_item_delay {
        option.comment = "Delay from the previous transfer";
        bins back2back = {0};
        bins short_    = {[1:5]};
        bins long_     = {[6:$]};
      }

      //Add your coverpoints here
    endgroup

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      cover_item = new();
      cover_item.set_inst_name($sformatf("%0s_%0s", get_full_name(), "cover_item"));
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      wrap_cover_data_1 = uvm_ext_cover_index_wrapper#(`TEMPLATE3_EXAMPLE_RBUS_DATA_WIDTH)::type_id::create("wrap_cover_data_1", this);
    endfunction

    //Called for every item collected by the monitor
    virtual function void write_item(template3_example_rbus_item_mon item);
      cover_item.sample(item);

      for(int i = 0; i < `TEMPLATE3_EXAMPLE_RBUS_DATA_WIDTH; i++) begin
        if(item.data[i]) begin
          wrap_cover_data_1.sample(i);
        end
      end
    endfunction

    virtual function void report_phase(uvm_phase phase);
      super.report_phase(phase);

      `uvm_info("COVERAGE", $sformatf("cover_item: %03.2f%%%0s", cover_item.get_inst_coverage(), coverage2string()), UVM_LOW)
    endfunction

  endclass

`endif
