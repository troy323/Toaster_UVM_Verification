class toast_scoreboard extends uvm_scoreboard;

  `uvm_component_utils(toast_scoreboard)

  uvm_tlm_analysis_fifo #(toast_seq_item) main_fifo;
  uvm_tlm_analysis_fifo #(toast_reset_item) rst_fifo;

  int toasts, errors;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    main_fifo = new("main_fifo", this);
    rst_fifo = new("rst_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    toast_seq_item m, exp, act;
    toast_reset_item r;
    bit bagel_sel, defrost_sel, toasting, locked;

    forever begin
      main_fifo.get(m);
      rst_fifo.get(r);

      if (!r.rst_n) begin
        bagel_sel = 0;
        defrost_sel = 0;
        toasting = 0;
        locked = 0;
        continue;
      end
      if (!toasting) begin
        if (locked) continue;
        if (m.bagel) bagel_sel = 1;
        if (m.defrost) defrost_sel = 1;
        if (m.reheat) defrost_sel = 0;
        if (m.cancel) begin
          bagel_sel = 0;
          defrost_sel = 0;
        end
        if (m.start) begin
          toasting = 1;
          exp = toast_seq_item::type_id::create("exp");
          act = toast_seq_item::type_id::create("act");
          exp.heater_inner_en = 1;
          exp.heater_outer_en = !bagel_sel;
          exp.bagel_led = bagel_sel;
          exp.defrost_led = defrost_sel;
          exp.eject = 1;
          exp.beep = 1;
        end
        continue;
      end

      if (m.cancel) exp.beep = 0;
      if (m.temp_valid && m.temp > TEMP_LIMIT) begin
        exp.beep = 0;
        exp.err_led = 1;
      end

      act.heater_inner_en |= m.heater_inner_en;
      act.heater_outer_en |= m.heater_outer_en;
      act.bagel_led |= m.bagel_led;
      act.defrost_led |= m.defrost_led;
      act.eject |= m.eject;
      act.beep |= m.beep;
      act.err_led |= m.err_led;

      //  compare
      if (m.eject) begin
        toasts++;
        if (act.heater_inner_en != exp.heater_inner_en) begin errors++; `uvm_error("SB", $sformatf("toast %0d: heater_inner_en %0b, exp %0b", toasts, act.heater_inner_en, exp.heater_inner_en)) end
        if (act.heater_outer_en != exp.heater_outer_en) begin errors++; `uvm_error("SB", $sformatf("toast %0d: heater_outer_en %0b, exp %0b", toasts, act.heater_outer_en, exp.heater_outer_en)) end
        if (act.bagel_led != exp.bagel_led) begin errors++; `uvm_error("SB", $sformatf("toast %0d: bagel_led %0b, exp %0b", toasts, act.bagel_led, exp.bagel_led)) end
        if (act.defrost_led != exp.defrost_led) begin errors++; `uvm_error("SB", $sformatf("toast %0d: defrost_led %0b, exp %0b", toasts, act.defrost_led, exp.defrost_led)) end
        if (act.beep != exp.beep) begin errors++; `uvm_error("SB", $sformatf("toast %0d: beep %0b, exp %0b", toasts, act.beep, exp.beep)) end
        if (act.err_led != exp.err_led) begin errors++; `uvm_error("SB", $sformatf("toast %0d: err_led %0b, exp %0b", toasts, act.err_led, exp.err_led)) end

        toasting = 0;
        locked = exp.err_led;
        bagel_sel = 0;
        defrost_sel = 0;
      end
    end
  endtask

  function void report_phase(uvm_phase phase);
    if (errors == 0)
      `uvm_info("SB", $sformatf("PASS: %0d toasts checked", toasts), UVM_LOW)
    else
      `uvm_error("SB", $sformatf("FAIL: %0d toasts checked, %0d errors", toasts, errors))
  endfunction

endclass