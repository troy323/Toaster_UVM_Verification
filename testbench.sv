`include "uvm_macros.svh"
`include "toast_if.sv"
`include "toast_pkg.sv"
module top;

  import uvm_pkg::*;
  import toast_pkg::*;

  bit clk;
  always #5 clk = ~clk;

  toast_if vif(clk);

  toaster_ctrl #(
    .T_UNIT(T_UNIT),
    .T_REHEAT(T_REHEAT),
    .TEMP_LIMIT(TEMP_LIMIT),
    .BEEP_LEN(BEEP_LEN)
  ) dut (
    .clk(clk),
    .rst_n(vif.rst_n),
    .start(vif.start),
    .cancel(vif.cancel),
    .bagel(vif.bagel),
    .defrost(vif.defrost),
    .reheat(vif.reheat),
    .level(vif.level),
    .temp(vif.temp),
    .temp_valid(vif.temp_valid),
    .heater_outer_en(vif.heater_outer_en),
    .heater_inner_en(vif.heater_inner_en),
    .eject(vif.eject),
    .busy_led(vif.busy_led),
    .bagel_led(vif.bagel_led),
    .defrost_led(vif.defrost_led),
    .err_led(vif.err_led),
    .beep(vif.beep)
  );

  initial begin
    uvm_config_db #(virtual toast_if)::set(null, "*", "vif", vif);
    run_test("toast_reset_mid_test");
  end

endmodule