class toast_subscriber extends uvm_subscriber #(toast_seq_item);

  `uvm_component_utils(toast_subscriber)

  toast_seq_item item;

  covergroup toast_cg;

    // input coverpoints
    cp_start: coverpoint item.start { bins b[] = {0, 1}; }
    cp_cancel: coverpoint item.cancel { bins b[] = {0, 1}; }
    cp_bagel: coverpoint item.bagel { bins b[] = {0, 1}; }
    cp_defrost: coverpoint item.defrost { bins b[] = {0, 1}; }
    cp_reheat: coverpoint item.reheat { bins b[] = {0, 1}; }
    cp_level: coverpoint item.level { bins b[] = {[0:7]}; }
    cp_temp: coverpoint item.temp {
      bins normal = {[0:250]};
      bins hot = {[251:255]};
    }
    cp_temp_valid: coverpoint item.temp_valid { bins b[] = {0, 1}; }
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    toast_cg = new();
  endfunction

  function void write(toast_seq_item t);
    item = t;
    toast_cg.sample();
  endfunction

  function void report_phase(uvm_phase phase);
    `uvm_info("COV", $sformatf("functional coverage: %0.2f%%", toast_cg.get_coverage()), UVM_LOW)
  endfunction

endclass