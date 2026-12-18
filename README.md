# Home Security Logic System

An FPGA-based home-security indicator built with **Verilog HDL** for the **Vicharak Shrike Lite**. The design combines ARM, motion, and door-status inputs to control two status LEDs.

## How It Works

- **ARM** — enables or disables the intrusion indication.
- **PIR** — represents motion detection.
- **DOOR** — represents a door event.
- **Blue LED** — turns ON when the system is armed and either sensor is active.
- **Green LED** — turns ON when both sensor inputs are inactive, regardless of ARM.

```text
SENSOR_ACTIVE = PIR | DOOR
BLUE_LED      = ARM & SENSOR_ACTIVE
GREEN_LED     = ~SENSOR_ACTIVE
```

Both LED output-enable signals are held HIGH (`1'b1`). The design is combinational; it has no clock or stored state.

## Truth Table

| ARM | PIR | DOOR | Blue LED | Green LED |
|:---:|:---:|:----:|:--------:|:---------:|
| 0 | 0 | 0 | OFF | ON |
| 0 | 0 | 1 | OFF | OFF |
| 0 | 1 | 0 | OFF | OFF |
| 0 | 1 | 1 | OFF | OFF |
| 1 | 0 | 0 | OFF | ON |
| 1 | 0 | 1 | ON | OFF |
| 1 | 1 | 0 | ON | OFF |
| 1 | 1 | 1 | ON | OFF |

## Hardware

- Vicharak Shrike Lite FPGA board
- Breadboard and jumper wires
- 3 tactile switches (ARM, PIR, DOOR)
- 1 blue LED and 1 green LED
- 330 Ω current-limiting resistors for the LEDs
- USB connection for the board

> **Note:** The prototype uses tactile switches to simulate PIR and door-sensor signals; dedicated sensor modules are not part of the documented build.

## Implementation Procedure

1. **Define the logic:** Write the Boolean equations and prepare the eight-row truth table.
2. **Create the RTL:** Add the `home_security` top-level module in `main.v` using continuous `assign` statements.
3. **Configure the FPGA project:** Open the project in ForgeFPGA Workshop and select `home_security` as the top module.
4. **Map the I/O:** Use the I/O Planner and the official Shrike Lite pinout to assign ARM, PIR, DOOR, BLUE_LED, and GREEN_LED. Keep the project constraints with the source.
5. **Build and inspect:** Run the available lint, synthesis, and implementation checks. Review the resource report and resolve any I/O or place-and-route warnings before programming.
6. **Program the board:** Generate the bitstream and load it onto the Shrike Lite using the supported programming flow.
7. **Test the circuit:** Toggle all three switches through the eight input combinations and compare the LED states with the truth table above.

## Verilog RTL

```verilog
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

assign BLUE_LED_EN  = 1'b1;
assign GREEN_LED_EN = 1'b1;
assign SENSOR_ACTIVE = PIR | DOOR;
assign BLUE_LED = ARM & SENSOR_ACTIVE;
assign GREEN_LED = ~SENSOR_ACTIVE;

endmodule
```

## Implementation Notes

- The project report records **2 CLB LUT5s, 1 CLB, 1 tile, and 5 GPIOs** in the ForgeFPGA resource view.
- The report also records a DOOR input I/O-buffer place-and-route warning. Check the I/O configuration and final implementation log before treating the build as clean.
- Numeric GPIO pad assignments are not included here; use the actual project constraints and the board's official pinout. Verify I/O voltage levels before connecting external hardware.

## Current Scope

This version provides only combinational LED status indication. Debouncing, input filtering, a buzzer, alarm latching, event logging, and wireless notifications are not implemented.
