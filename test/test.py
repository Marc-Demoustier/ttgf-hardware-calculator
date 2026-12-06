# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

from itertools import product

import cocotb
from cocotb.triggers import Timer


def initialize(dut):
    dut.clk.value = 0
    dut.rst_n.value = 1
    dut.ena.value = 1


async def apply_inputs(dut, a, b, op):
    dut.ui_in.value = (b << 4) | a
    dut.uio_in.value = op
    await Timer(1, unit="us")


@cocotb.test()
async def carry_waveform(dut):
    initialize(dut)
    for a, b, expected in [(0, 0, 0), (8, 9, 17), (7, 1, 8), (15, 1, 16)]:
        await apply_inputs(dut, a, b, 0)
        assert int(dut.uo_out.value) == expected, f"{a} + {b} should be {expected}"


@cocotb.test()
async def all_operations(dut):
    initialize(dut)
    for a, b in product(range(16), repeat=2):
        expected_results = (a + b, (a - b) & 0xFF, a * b, a // b if b else 0)
        for op, expected in enumerate(expected_results):
            await apply_inputs(dut, a, b, op)
            case = f"A={a}, B={b}, opcode={op:02b}"
            assert int(dut.uo_out.value) == expected, case
            assert int(dut.uio_out.value) == (0x04 if op == 3 and b == 0 else 0), case
            assert int(dut.uio_oe.value) == 0x04, case
