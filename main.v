(* top *) module home_security(
  (* iopad_external_pin *) input wire ARM,
  (* iopad_external_pin *) input wire PIR,
  (* iopad_external_pin *) input wire DOOR,
  (* iopad_external_pin *) output wire BLUE_LED,
  (* iopad_external_pin *) output wire GREEN_LED,
  (* iopad_external_pin *) output wire BLUE_LED_EN,
  (* iopad_external_pin *) output wire GREEN_LED_EN
);
  wire SENSOR_ACTIVE;
  assign BLUE_LED_EN = 1'b1;
  assign GREEN_LED_EN = 1'b1;
  assign SENSOR_ACTIVE = PIR|DOOR;
  assign  BLUE_LED = ARM & SENSOR_ACTIVE;
  assign GREEN_LED = ~SENSOR_ACTIVE;
endmodule  