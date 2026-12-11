class toast_base_vseq extends uvm_sequence;

  `uvm_object_utils(toast_base_vseq)
  `uvm_declare_p_sequencer(toast_virtual_sequencer)

  toast_reset_seq rst_seq;

  function new(string name = "toast_base_vseq");
    super.new(name);
  endfunction

  task do_reset();
    rst_seq = toast_reset_seq::type_id::create("rst_seq");
    rst_seq.start(p_sequencer.rst_sqr);
  endtask

endclass


// reset, then one normal toast
class toast_normal_vseq extends toast_base_vseq;

  `uvm_object_utils(toast_normal_vseq)

  toast_normal_seq seq;

  function new(string name = "toast_normal_vseq");
    super.new(name);
  endfunction

  task body();
    do_reset();
    seq = toast_normal_seq::type_id::create("seq");
    if (!seq.randomize()) `uvm_error("VSEQ", "randomize failed")
    seq.start(p_sequencer.toast_sqr);
  endtask

endclass


class toast_reset_mid_vseq extends toast_base_vseq;

  `uvm_object_utils(toast_reset_mid_vseq)

  toast_normal_seq seq;
  int n =7;

  function new(string name = "toast_reset_mid_vseq");
    super.new(name);
  endfunction

  task body();
    do_reset();
    seq = toast_normal_seq::type_id::create("seq");
    if (!seq.randomize()) `uvm_error("VSEQ", "randomize failed")
    fork
      seq.start(p_sequencer.toast_sqr);
      begin
        rst_seq = toast_reset_seq::type_id::create("rst_seq");
        rst_seq.delay = n;
        rst_seq.start(p_sequencer.rst_sqr);
      end
    join
  endtask

endclass


// reset, then a toast cancelled part way
class toast_cancel_vseq extends toast_base_vseq;

  `uvm_object_utils(toast_cancel_vseq)

  toast_cancel_seq seq;

  function new(string name = "toast_cancel_vseq");
    super.new(name);
  endfunction

  task body();
    do_reset();
    seq = toast_cancel_seq::type_id::create("seq");
    if (!seq.randomize()) `uvm_error("VSEQ", "randomize failed")
    seq.start(p_sequencer.toast_sqr);
  endtask

endclass


// reset, then a toast that overheats, then reset to clear the error
class toast_overtemp_vseq extends toast_base_vseq;

  `uvm_object_utils(toast_overtemp_vseq)

  toast_overtemp_seq seq;

  function new(string name = "toast_overtemp_vseq");
    super.new(name);
  endfunction

  task body();
    do_reset();
    seq = toast_overtemp_seq::type_id::create("seq");
    if (!seq.randomize()) `uvm_error("VSEQ", "randomize failed")
    seq.start(p_sequencer.toast_sqr);
    do_reset();
  endtask

endclass