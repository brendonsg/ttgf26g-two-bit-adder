## How it works

This project implements a combinational unsigned 2-bit binary adder.

The two operands are supplied on the dedicated input pins:
- `ui[0]`: A0 (least significant bit of A)
- `ui[1]`: A1 (most significant bit of A)
- `ui[2]`: B0 (least significant bit of B)
- `ui[3]`: B1 (most significant bit of B)

The circuit adds A and B. The 3-bit result is presented on:
- `uo[0]`: SUM0 (least significant sum bit)
- `uo[1]`: SUM1
- `uo[2]`: CARRY (carry-out)

All other dedicated outputs are held low. The bidirectional outputs are disabled and held low. The design does not require a clock or reset.

## How to test

Set `ui[1:0]` to operand A and `ui[3:2]` to operand B. Read the 3-bit result from `uo[2:0]`. For example, A = 2'b11 and B = 2'b01 produces 3'b100.

The Cocotb test checks all 16 combinations of A and B and verifies that the unused bidirectional outputs remain low.

## External hardware

No external hardware is required.
