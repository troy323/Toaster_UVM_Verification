class toast_driver extends uvm_driver #(toast_seq_item);

  `uvm_component_utils(toast_driver)

  virtual toast_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db #(virtual toast_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface not set for toast_driver")
  endfunction

  task run_phase(uvm_phase phase);
    vif.level <= 0;
    vif.temp <= 0;
    drive_idle();
    @(posedge vif.clk iff vif.rst_n);
    forever begin
      seq_item_port.get_next_item(req);
      vif.start <= req.start;
      vif.cancel <= req.cancel;
      vif.bagel <= req.bagel;
      vif.defrost <= req.defrost;
      vif.reheat <= req.reheat;
      vif.level <= req.level;
      vif.temp <= req.temp;
      vif.temp_valid <= req.temp_valid;
      @(posedge vif.clk);
      drive_idle();
      seq_item_port.item_done();
    end
  endtask

  task drive_idle();
    vif.start <= 0;
    vif.cancel <= 0;
    vif.bagel <= 0;
    vif.defrost <= 0;
    vif.reheat <= 0;
    vif.temp_valid <= 0;
  endtask

endclass