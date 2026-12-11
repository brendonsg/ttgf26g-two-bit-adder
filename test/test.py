# SPDX-FileCopyrightText: © 2026 Brendon Choo
# SPDX-License-Identifier: Apache-2.0

import cocotb


@cocotb.test()
async def test_all_two_bit_additions(dut):
    """Check all 16 combinations of two unsigned 2-bit operands."""

    dut.ena.value = 1
    dut.clk.value = 0
    dut.rst_n.value = 1
    dut.uio_in.value = 0

    for a in range(4):
        for b in range(4):
            dut.ui_in.value = (b << 2) | a
            await cocotb.triggers.Timer(1, unit="ns")

            expected = a + b
            actual = int(dut.uo_out.value)

            assert actual == expected, (
                f"A={a:02b}, B={b:02b}: "
                f"expected {expected:03b}, got {actual:08b}"
            )

            assert int(dut.uio_out.value) == 0
            assert int(dut.uio_oe.value) == 0
