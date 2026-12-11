class toast_base_seq extends uvm_sequence #(toast_seq_item);

  `uvm_object_utils(toast_base_seq)

  rand bit [2:0] level = 3;
  bit [7:0] temp = 150;

  constraint c_level { level inside {[1:7]}; }

  function new(string name = "toast_base_seq");
    super.new(name);
  endfunction


  task cycle(bit start = 0, bit cancel = 0, bit bagel = 0, bit defrost = 0, bit reheat = 0, bit valid = 1);
    req = toast_seq_item::type_id::create("req");
    start_item(req);
    req.start = start;
    req.cancel = cancel;
    req.bagel = bagel;
    req.defrost = defrost;
    req.reheat = reheat;
    req.level = level;
    req.temp = temp;
    req.temp_valid = valid;
    finish_item(req);
  endtask

  task idle(int n);
    repeat (n) cycle();
  endtask

  task press_start();
    cycle(.start(1));
  endtask

  task press_cancel();
    cycle(.cancel(1));
  endtask

  task press_bagel();
    cycle(.bagel(1));
  endtask

  task press_defrost();
    cycle(.defrost(1));
  endtask

  task press_reheat();
    cycle(.reheat(1));
  endtask

  function int toast_len(bit defrost = 0, bit reheat = 0);
    int base = level * T_UNIT;
    if (reheat) return T_REHEAT;
    if (defrost) return base + base / 2;
    return base;
  endfunction

endclass


class toast_normal_seq extends toast_base_seq;

  `uvm_object_utils(toast_normal_seq)

  function new(string name = "toast_normal_seq");
    super.new(name);
  endfunction

  task body();
    press_start();
    idle(toast_len() + BEEP_LEN + 1);
  endtask

endclass


class toast_bagel_seq extends toast_base_seq;

  `uvm_object_utils(toast_bagel_seq)

  function new(string name = "toast_bagel_seq");
    super.new(name);
  endfunction

  task body();
    press_bagel();
    press_start();
    idle(toast_len() + BEEP_LEN + 1);
  endtask

endclass


class toast_defrost_seq extends toast_base_seq;

  `uvm_object_utils(toast_defrost_seq)

  function new(string name = "toast_defrost_seq");
    super.new(name);
  endfunction

  task body();
    press_defrost();
    press_start();
    idle(toast_len(.defrost(1)) + BEEP_LEN + 1);
  endtask

endclass


class toast_reheat_seq extends toast_base_seq;

  `uvm_object_utils(toast_reheat_seq)

  function new(string name = "toast_reheat_seq");
    super.new(name);
  endfunction

  task body();
    press_reheat();
    press_start();
    idle(toast_len(.reheat(1)) + BEEP_LEN + 1);
  endtask

endclass


class toast_cancel_seq extends toast_base_seq;

  `uvm_object_utils(toast_cancel_seq)

  rand int n;

  constraint c_n { n inside {[1:level * T_UNIT - 1]}; }

  function new(string name = "toast_cancel_seq");
    super.new(name);
  endfunction

  task body();
    press_start();
    idle(n);
    press_cancel();
    idle(5);
  endtask

endclass



class toast_overtemp_seq extends toast_base_seq;

  `uvm_object_utils(toast_overtemp_seq)

  rand int n;

  constraint c_n { n inside {[1:level * T_UNIT - 1]}; }

  function new(string name = "toast_overtemp_seq");
    super.new(name);
  endfunction

  task body();
    press_start();
    idle(n);
    temp = TEMP_LIMIT + 1;
    idle(5);
  endtask

endclass