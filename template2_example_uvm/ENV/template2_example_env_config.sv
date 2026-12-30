`ifndef TEMPLATE2_EXAMPLE_ENV_CONFIG_SV
  `define TEMPLATE2_EXAMPLE_ENV_CONFIG_SV

  //Configuration of the environment
  class template2_example_env_config extends uvm_component;

    //Switch to enable the checks
    local bit has_checks;

    `uvm_component_utils(template2_example_env_config)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);

      has_checks = 1;
    endfunction

    virtual function bit get_has_checks();
      return has_checks;
    endfunction

    virtual function void set_has_checks(bit value);
      has_checks = value;
    endfunction

  endclass

`endif
