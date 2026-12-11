class toast_reset_seq extends uvm_sequence #(toast_reset_item);

  `uvm_object_utils(toast_reset_seq)

  int delay = 0;  

  function new(string name = "toast_reset_seq");
    super.new(name);
  endfunction

  task body();
    repeat (delay) `uvm_do_with(req, {rst_n == 1;})
    repeat (3) `uvm_do_with(req, {rst_n == 0;})
    `uvm_do_with(req, {rst_n == 1;})
  endtask

endclass