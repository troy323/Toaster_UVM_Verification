class toast_env extends uvm_env;

  `uvm_component_utils(toast_env)

  toast_agent agent;
  toast_reset_agent reset_agent;
  toast_scoreboard sb;
  toast_virtual_sequencer vsqr;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent = toast_agent::type_id::create("agent", this);
    reset_agent = toast_reset_agent::type_id::create("reset_agent", this);
    sb = toast_scoreboard::type_id::create("sb", this);
    vsqr = toast_virtual_sequencer::type_id::create("vsqr", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    agent.monitor.ap.connect(sb.main_fifo.analysis_export);
    reset_agent.monitor.ap.connect(sb.rst_fifo.analysis_export);
    vsqr.toast_sqr = agent.sequencer;
    vsqr.rst_sqr = reset_agent.sequencer;
  endfunction

endclass