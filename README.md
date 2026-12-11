# Toaster controller UVM verification

UVM testbench for a toaster controller chip, run on EDA Playground (Questa, UVM 1.2).

## Files

- `design.sv` - DUT (`toaster_ctrl`)
- `testbench.sv` - top module, includes `toast_if.sv` and `toast_pkg.sv`
- `toast_pkg.sv` - includes every class file in compile order

## Testbench

- toast agent: sequencer, driver, monitor (buttons, level, temp)
- reset agent: sequencer, driver, monitor (`rst_n`)
- virtual sequencer with handles to both sequencers
- scoreboard: works out the expected heaters, LEDs, beep and err_led from the inputs and compares them at each eject

## Tests

Pick one with `+UVM_TESTNAME=`:

- `toast_normal_test` - one toast to timeout
- `toast_reset_mid_test` - reset in the middle of a toast
- `toast_cancel_test` - cancel part way through
- `toast_overtemp_test` - temperature over the limit part way through
