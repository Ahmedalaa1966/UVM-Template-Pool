`ifndef @U@_ENV_CONFIG_SV
  `define @U@_ENV_CONFIG_SV

  //Configuration of the environment
  class @@_env_config extends uvm_component;

    //Switch to enable the checks
    local bit has_checks;

    `uvm_component_utils(@@_env_config)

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
