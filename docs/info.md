## How it works

This combinational calculator takes two unsigned 4-bit operands. `ui_in[3:0]` holds A and `ui_in[7:4]` holds B. `uio_in[1:0]` selects the operation. `uo_out[7:0]` shows the result after the inputs settle.

| Opcode | Operation | Result |
| --- | --- | --- |
| `00` | Add | A + B, including the carry in result bit 4 |
| `01` | Subtract | A − B as an 8-bit two’s-complement value |
| `10` | Multiply | A × B |
| `11` | Divide | A ÷ B rounded down |

`uio_out[2]` goes high when division is selected and B is zero. The result is zero in that case. The project uses no clock or reset.

## How to test

Set `ui_in` to `0x98` (A = 8, B = 9) and `uio_in[1:0]` to `00`. Check that `uo_out` is `0x11` (17). Keep the operands and select `10` to get `0x48` (72). The included cocotb tests cover all 1,024 operand and opcode combinations.
