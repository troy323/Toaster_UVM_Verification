class toast_reset_driver extends uvm_driver #(toast_reset_item);

  `uvm_component_utils(toast_reset_driver)

  virtual toast_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db #(virtual toast_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface not set for toast_reset_driver")
  endfunction

  task run_phase(uvm_phase phase);
    vif.rst_n <= 0;
    forever begin
      seq_item_port.get_next_item(req);
      vif.rst_n <= req.rst_n;
      @(posedge vif.clk);
      seq_item_port.item_done();
    end
  endtask

endclass