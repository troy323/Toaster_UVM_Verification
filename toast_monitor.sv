class toast_monitor extends uvm_monitor;

  `uvm_component_utils(toast_monitor)

  virtual toast_if vif;
  uvm_analysis_port #(toast_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ap = new("ap", this);
    if (!uvm_config_db #(virtual toast_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface not set for toast_monitor")
  endfunction

  task run_phase(uvm_phase phase);
    toast_seq_item item;
    forever begin
      @(posedge vif.clk);
      item = toast_seq_item::type_id::create("item");
      item.start = vif.start;
      item.cancel = vif.cancel;
      item.bagel = vif.bagel;
      item.defrost = vif.defrost;
      item.reheat = vif.reheat;
      item.level = vif.level;
      item.temp = vif.temp;
      item.temp_valid = vif.temp_valid;
      item.heater_outer_en = vif.heater_outer_en;
      item.heater_inner_en=vif.heater_inner_en;
      item.eject = vif.eject;
      item.busy_led = vif.busy_led;
      item.bagel_led = vif.bagel_led;
      item.defrost_led = vif.defrost_led;
      item.err_led = vif.err_led;
      item.beep = vif.beep;
      ap.write(item);
    end
  endtask

endclass