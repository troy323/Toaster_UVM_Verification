class toast_virtual_sequencer extends uvm_sequencer;

  `uvm_component_utils(toast_virtual_sequencer)

  toast_sequencer toast_sqr;
  toast_reset_sequencer rst_sqr;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

endclass