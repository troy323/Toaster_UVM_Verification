interface toast_if(input bit clk);

  logic rst_n;

  // inputs to the DUT
  logic start;
  logic cancel;
  logic bagel;
  logic defrost;
  logic reheat;
  logic [2:0] level;
  logic [7:0] temp;
  logic temp_valid;

  // outputs from the DUT
  logic heater_outer_en;
  logic heater_inner_en;
  logic eject;
  logic busy_led;
  logic bagel_led;
  logic defrost_led;
  logic err_led;
  logic beep;

  // assertions

  `include "toast_params.svh"

  // start in idle turns the heaters on
  property p_start;
    @(posedge clk) disable iff (!rst_n)
    $rose(start) && !heater_inner_en && !err_led && !(temp_valid && temp > TEMP_LIMIT) |-> ##[1:2] heater_inner_en;
  endproperty
  a_start: assert property (p_start)
  else
    $error("%0t FAIL a_start", $time);

  // bagel: only the inner heater is on
  property p_bagel_heaters;
    @(posedge clk) disable iff (!rst_n)
    heater_inner_en && bagel_led |-> !heater_outer_en;
  endproperty
  a_bagel_heaters: assert property (p_bagel_heaters)
  else
    $error("%0t FAIL a_bagel_heaters", $time);

  // other modes: both heaters are on together
  property p_both_heaters;
    @(posedge clk) disable iff (!rst_n)
    (heater_outer_en || heater_inner_en) && !bagel_led |-> heater_outer_en && heater_inner_en;
  endproperty
  a_both_heaters: assert property (p_both_heaters)
  else
    $error("%0t FAIL a_both_heaters", $time);

  // cancel stops the heaters, ejects, no beep
  property p_cancel;
    @(posedge clk) disable iff (!rst_n)
    $rose(cancel) && heater_inner_en && !(temp_valid && temp > TEMP_LIMIT) |=> !heater_inner_en && eject && !beep;
  endproperty
  a_cancel: assert property (p_cancel)
  else
    $error("%0t FAIL a_cancel", $time);

  // over-temp: heaters off within 2 clocks, eject, err_led on
  property p_hot_off;
    @(posedge clk) disable iff (!rst_n)
    (temp_valid && temp > TEMP_LIMIT) && heater_inner_en |-> ##[1:2] !heater_inner_en;
  endproperty
  a_hot_off: assert property (p_hot_off)
  else
    $error("%0t FAIL a_hot_off", $time);

  property p_hot_err;
    @(posedge clk) disable iff (!rst_n)
    (temp_valid && temp > TEMP_LIMIT) && heater_inner_en |-> ##[1:2] err_led;
  endproperty
  a_hot_err: assert property (p_hot_err)
  else
    $error("%0t FAIL a_hot_err", $time);

  property p_hot_eject;
    @(posedge clk) disable iff (!rst_n)
    (temp_valid && temp > TEMP_LIMIT) && heater_inner_en |-> ##[1:2] eject;
  endproperty
  a_hot_eject: assert property (p_hot_eject)
  else
    $error("%0t FAIL a_hot_eject", $time);

  // err_led stays on until reset, and keeps the heaters off
  property p_err_hold;
    @(posedge clk) disable iff (!rst_n)
    err_led |=> err_led;
  endproperty
  a_err_hold: assert property (p_err_hold)
  else
    $error("%0t FAIL a_err_hold", $time);

  property p_err_off;
    @(posedge clk) disable iff (!rst_n)
    err_led |-> !heater_inner_en;
  endproperty
  a_err_off: assert property (p_err_off)
  else
    $error("%0t FAIL a_err_off", $time);

  // eject is a one clock pulse, and comes when the heaters turn off
  property p_eject_pulse;
    @(posedge clk) disable iff (!rst_n)
    eject |=> !eject;
  endproperty
  a_eject_pulse: assert property (p_eject_pulse)
  else
    $error("%0t FAIL a_eject_pulse", $time);

  property p_eject_end;
    @(posedge clk) disable iff (!rst_n)
    $fell(heater_inner_en) |-> eject;
  endproperty
  a_eject_end: assert property (p_eject_end)
  else
    $error("%0t FAIL a_eject_end", $time);

  // beep stays on for BEEP_LEN clocks
  property p_beep_width;
    @(posedge clk) disable iff (!rst_n)
    $rose(beep) |-> beep [*BEEP_LEN] ##1 !beep;
  endproperty
  a_beep_width: assert property (p_beep_width)
  else
    $error("%0t FAIL a_beep_width", $time);

  // beep only with eject, never with an error
  property p_beep_eject;
    @(posedge clk) disable iff (!rst_n)
    $rose(beep) |-> eject;
  endproperty
  a_beep_eject: assert property (p_beep_eject)
  else
    $error("%0t FAIL a_beep_eject", $time);

  property p_beep_err;
    @(posedge clk) disable iff (!rst_n)
    beep |-> !err_led;
  endproperty
  a_beep_err: assert property (p_beep_err)
  else
    $error("%0t FAIL a_beep_err", $time);

  // all outputs low in reset; rst_n falls on the negedge, so at the next posedge this
  // only holds if the reset is asynchronous
  property p_reset;
    @(posedge clk) disable iff (0)
    !rst_n |-> !heater_outer_en && !heater_inner_en && !eject && !beep && !err_led && !busy_led;
  endproperty
  a_reset: assert property (p_reset)
  else
    $error("%0t FAIL a_reset", $time);

endinterface