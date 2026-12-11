class toast_reset_monitor extends uvm_monitor;

  `uvm_component_utils(toast_reset_monitor)

  virtual toast_if vif;
  uvm_analysis_port #(toast_reset_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ap = new("ap", this);
    if (!uvm_config_db #(virtual toast_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface not set for toast_reset_monitor")
  endfunction

  task run_phase(uvm_phase phase);
    toast_reset_item item;
    forever begin
      @(posedge vif.clk);
      item = toast_reset_item::type_id::create("item");
      item.rst_n = vif.rst_n;
      ap.write(item);
    end
  endtask

endclass