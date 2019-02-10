# test_idx=3 | seed=1003 | num_insts=50 | chain_prob=40%
    .word 0x0a5bb633  # clmulh x12, x23, x5
    .word 0x08f65613  # unzip x12, x12
    .word 0x0aecb9b3  # clmulh x19, x25, x14
    .word 0x0a899a33  # clmul x20, x19, x8
    .word 0x274a0b33  # aes32esmi x22, x20, x20, 0
    .word 0x413b47b3  # xnor x15, x22, x19
    .word 0x08f55313  # unzip x6, x10
    .word 0x411365b3  # orn x11, x6, x17
    .word 0x10099713  # sha256sum0 x14, x19
    .word 0x102b1713  # sha256sig0 x14, x22
    .word 0x10061a13  # sha256sum0 x20, x12
    .word 0x60fa1a33  # rol x20, x20, x15
    .word 0x102a1613  # sha256sig0 x12, x20
    .word 0x10361b13  # sha256sig1 x22, x12
    .word 0x0b8732b3  # clmulh x5, x14, x24
    .word 0x0ab49c33  # clmul x24, x9, x11
    .word 0x416c6ab3  # orn x21, x24, x22
    .word 0x10279a13  # sha256sig0 x20, x15
    .word 0x0aeb1733  # clmul x14, x22, x14
    .word 0x0974f533  # packh x10, x9, x23
    .word 0x08fbc5b3  # pack x11, x23, x15
    .word 0x61259c33  # rol x24, x11, x18
    .word 0x617c5433  # ror x8, x24, x23
    .word 0x40646cb3  # orn x25, x8, x6
    .word 0x0ad51a33  # clmul x20, x10, x13
    .word 0x100a1b13  # sha256sum0 x22, x20
    .word 0x0adb12b3  # clmul x5, x22, x13
    .word 0x08fc1913  # zip x18, x24
    .word 0x60595ab3  # ror x21, x18, x5
    .word 0x103b9c93  # sha256sig1 x25, x23
    .word 0x100c9513  # sha256sum0 x10, x25
    .word 0x0b953533  # clmulh x10, x10, x25
    .word 0x60dcdcb3  # ror x25, x25, x13
    .word 0x089cf433  # packh x8, x25, x9
    .word 0x0af417b3  # clmul x15, x8, x15
    .word 0x6177d733  # ror x14, x15, x23
    .word 0x0ab71833  # clmul x16, x14, x11
    .word 0x40e849b3  # xnor x19, x16, x14
    .word 0x22fb07b3  # aes32esi x15, x22, x15, 0
    .word 0x0ac93733  # clmulh x14, x18, x12
    .word 0x08f91b93  # zip x23, x18
    .word 0x089772b3  # packh x5, x14, x9
    .word 0x4124f933  # andn x18, x9, x18
    .word 0x40b943b3  # xnor x7, x18, x11
    .word 0x26540cb3  # aes32esmi x25, x8, x5, 0
    .word 0x60ecd4b3  # ror x9, x25, x14
    .word 0x235b83b3  # aes32esi x7, x23, x21, 0
    .word 0x27340833  # aes32esmi x16, x8, x19, 0
    .word 0x230806b3  # aes32esi x13, x16, x16, 0
    .word 0x08f6d693  # unzip x13, x13
