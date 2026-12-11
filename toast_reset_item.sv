class toast_reset_item extends uvm_sequence_item;

  rand bit rst_n = 1;

  `uvm_object_utils_begin(toast_reset_item)
    `uvm_field_int(rst_n, UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name = "toast_reset_item");
    super.new(name);
  endfunction

endclass