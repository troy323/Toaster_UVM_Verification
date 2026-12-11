class toast_sequencer extends uvm_sequencer #(toast_seq_item);

  `uvm_component_utils(toast_sequencer)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

endclass
