class toast_reset_sequencer extends uvm_sequencer #(toast_reset_item);

  `uvm_component_utils(toast_reset_sequencer)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

endclass