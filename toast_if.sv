interface toast_if(input bit clk);

  logic rst_n;

  // inputs 
  logic start;
  logic cancel;
  logic bagel;
  logic defrost;
  logic reheat;
  logic [2:0] level;
  logic [7:0] temp;
  logic temp_valid;

  // outputs 
  logic heater_outer_en;
  logic heater_inner_en;
  logic eject;
  logic busy_led;
  logic bagel_led;
  logic defrost_led;
  logic err_led;
  logic beep;

endinterface