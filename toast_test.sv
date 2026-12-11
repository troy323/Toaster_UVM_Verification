class toast_base_test extends uvm_test;

  `uvm_component_utils(toast_base_test)

  toast_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = toast_env::type_id::create("env", this);
  endfunction

endclass


class toast_normal_test extends toast_base_test;

  `uvm_component_utils(toast_normal_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    toast_normal_vseq vseq = toast_normal_vseq::type_id::create("vseq");
    phase.raise_objection(this);
    vseq.start(env.vsqr);
    phase.drop_objection(this);
  endtask

endclass


class toast_reset_mid_test extends toast_base_test;

  `uvm_component_utils(toast_reset_mid_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    toast_reset_mid_vseq vseq = toast_reset_mid_vseq::type_id::create("vseq");
    phase.raise_objection(this);
    vseq.start(env.vsqr);
    phase.drop_objection(this);
  endtask

endclass


class toast_cancel_test extends toast_base_test;

  `uvm_component_utils(toast_cancel_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    toast_cancel_vseq vseq = toast_cancel_vseq::type_id::create("vseq");
    phase.raise_objection(this);
    vseq.start(env.vsqr);
    phase.drop_objection(this);
  endtask

endclass


class toast_overtemp_test extends toast_base_test;

  `uvm_component_utils(toast_overtemp_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    toast_overtemp_vseq vseq = toast_overtemp_vseq::type_id::create("vseq");
    phase.raise_objection(this);
    vseq.start(env.vsqr);
    phase.drop_objection(this);
  endtask

endclass