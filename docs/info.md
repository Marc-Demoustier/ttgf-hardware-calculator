## How it works

The initial design uses the Tiny Tapeout template's combinational adder to verify the GF180 build. It adds the unsigned bytes on `ui_in` and `uio_in` and drives the low eight bits of the sum on `uo_out`. All eight bidirectional pins are configured as inputs.

## How to test

Drive `ui_in` with `20` and `uio_in` with `30`. After the inputs settle, check that `uo_out` is `50`. The included cocotb test checks the same example.
