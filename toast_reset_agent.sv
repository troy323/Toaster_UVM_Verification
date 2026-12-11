class toast_reset_agent extends uvm_agent;

  `uvm_component_utils(toast_reset_agent)

  toast_reset_sequencer sequencer;
  toast_reset_driver driver;
  toast_reset_monitor monitor;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sequencer = toast_reset_sequencer::type_id::create("sequencer", this);
    driver = toast_reset_driver::type_id::create("driver", this);
    monitor = toast_reset_monitor::type_id::create("monitor", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction

endclass