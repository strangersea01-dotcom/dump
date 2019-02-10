# test_idx=0 | seed=1000 | num_insts=50 | chain_prob=40%
    .word 0x10389a93  # sha256sig1 x21, x17
    .word 0x237a85b3  # aes32esi x11, x21, x23, 0
    .word 0x08f69893  # zip x17, x13
    .word 0x10141693  # sha256sum1 x13, x8
    .word 0x419af733  # andn x14, x21, x25
    .word 0x418cecb3  # orn x25, x25, x24
    .word 0x08fc9713  # zip x14, x25
    .word 0x60975933  # ror x18, x14, x9
    .word 0x0ac912b3  # clmul x5, x18, x12
    .word 0x0af639b3  # clmulh x19, x12, x15
    .word 0x26d987b3  # aes32esmi x15, x19, x13, 0
    .word 0x08fc5793  # unzip x15, x24
    .word 0x08f4d913  # unzip x18, x9
    .word 0x10391913  # sha256sig1 x18, x18
    .word 0x27490ab3  # aes32esmi x21, x18, x20, 0
    .word 0x26638b33  # aes32esmi x22, x7, x6, 0
    .word 0x406ce7b3  # orn x15, x25, x6
    .word 0x41764733  # xnor x14, x12, x23
    .word 0x0ad49733  # clmul x14, x9, x13
    .word 0x40b742b3  # xnor x5, x14, x11
    .word 0x08f2d313  # unzip x6, x5
    .word 0x10231593  # sha256sig0 x11, x6
    .word 0x22b58a33  # aes32esi x20, x11, x11, 0
    .word 0x60e357b3  # ror x15, x6, x14
    .word 0x10179a13  # sha256sum1 x20, x15
    .word 0x275a0a33  # aes32esmi x20, x20, x21, 0
    .word 0x411cccb3  # xnor x25, x25, x17
    .word 0x102b1c13  # sha256sig0 x24, x22
    .word 0x606c9633  # rol x12, x25, x6
    .word 0x414a6833  # orn x16, x20, x20
    .word 0x40d3f433  # andn x8, x7, x13
    .word 0x10241b13  # sha256sig0 x22, x8
    .word 0x08fb72b3  # packh x5, x22, x15
    .word 0x4142c533  # xnor x10, x5, x20
    .word 0x10151313  # sha256sum1 x6, x10
    .word 0x22a58633  # aes32esi x12, x11, x10, 0
    .word 0x40f2e5b3  # orn x11, x5, x15
    .word 0x60941333  # rol x6, x8, x9
    .word 0x60731433  # rol x8, x6, x7
    .word 0x0b85b9b3  # clmulh x19, x11, x24
    .word 0x4119fc33  # andn x24, x19, x17
    .word 0x0b9516b3  # clmul x13, x10, x25
    .word 0x60c51a33  # rol x20, x10, x12
    .word 0x08fc9413  # zip x8, x25
    .word 0x08f41693  # zip x13, x8
    .word 0x0942c833  # pack x16, x5, x20
    .word 0x0b251a33  # clmul x20, x10, x18
    .word 0x60531cb3  # rol x25, x6, x5
    .word 0x22dc8c33  # aes32esi x24, x25, x13, 0
    .word 0x102c1913  # sha256sig0 x18, x24
