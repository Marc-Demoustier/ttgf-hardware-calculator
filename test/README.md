# Carry-chain experiment

Open the latest `test` run under GitHub Actions, download the `test-results` artifact, and open `tb.fst` in Surfer or GTKWave. In the RTL waveform, expand `tb.user_project` and add `a`, `b`, `carry`, `sum`, and `uo_out` to the view.

The first few microseconds contain three additions after an initial zero vector. Predict the carry bits before looking at the trace.

| Inputs | `carry[4:0]` | `uo_out` |
| --- | --- | --- |
| 8 + 9 | `10000` | 17 |
| 7 + 1 | `01110` | 8 |
| 15 + 1 | `11110` | 16 |

`carry[0]` starts at zero. `carry[4]` is the carry out of the fourth stage. RTL simulation shows the settled logic values at each stimulus time. Gate propagation delays require a timing simulation.

## Run locally

With Icarus Verilog installed, run these commands from the repository root. Use a Python environment with the packages in `test/requirements.txt` installed.

```sh
cd test
make
python -m cocotb_tools.check_results results.xml
surfer tb.fst
```

For GTKWave, run `gtkwave tb.fst tb.gtkw`. To run the same tests against the synthesized design, copy the gate-level Verilog to `test/gate_level_netlist.v`, set `PDK_ROOT`, and run `make GATES=yes` from `test`.
