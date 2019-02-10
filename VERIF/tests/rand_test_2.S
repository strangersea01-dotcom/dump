# test_idx=2 | seed=1002 | num_insts=50 | chain_prob=40%
    .word 0x6103db33  # ror x22, x7, x16
    .word 0x0a9b1933  # clmul x18, x22, x9
    .word 0x0ae93933  # clmulh x18, x18, x14
    .word 0x40fa69b3  # orn x19, x20, x15
    .word 0x60859433  # rol x8, x11, x8
    .word 0x101c9493  # sha256sum1 x9, x25
    .word 0x0b439cb3  # clmul x25, x7, x20
    .word 0x097bcc33  # pack x24, x23, x23
    .word 0x090c77b3  # packh x15, x24, x16
    .word 0x08fb5b93  # unzip x23, x22
    .word 0x22ab82b3  # aes32esi x5, x23, x10, 0
    .word 0x10129c93  # sha256sum1 x25, x5
    .word 0x08f71993  # zip x19, x14
    .word 0x10359893  # sha256sig1 x17, x11
    .word 0x272c0bb3  # aes32esmi x23, x24, x18, 0
    .word 0x61295ab3  # ror x21, x18, x18
    .word 0x08f45a13  # unzip x20, x8
    .word 0x100b9c93  # sha256sum0 x25, x23
    .word 0x22eb8633  # aes32esi x12, x23, x14, 0
    .word 0x22ba05b3  # aes32esi x11, x20, x11, 0
    .word 0x6164d4b3  # ror x9, x9, x22
    .word 0x100a9293  # sha256sum0 x5, x21
    .word 0x08f2d793  # unzip x15, x5
    .word 0x08f7d993  # unzip x19, x15
    .word 0x4149e333  # orn x6, x19, x20
    .word 0x41337433  # andn x8, x6, x19
    .word 0x40744c33  # xnor x24, x8, x7
    .word 0x26a68433  # aes32esmi x8, x13, x10, 0
    .word 0x0b2419b3  # clmul x19, x8, x18
    .word 0x416a4633  # xnor x12, x20, x22
    .word 0x08f61513  # zip x10, x12
    .word 0x091543b3  # pack x7, x10, x17
    .word 0x4197c2b3  # xnor x5, x15, x25
    .word 0x10329813  # sha256sig1 x16, x5
    .word 0x613bd633  # ror x12, x23, x19
    .word 0x08f65713  # unzip x14, x12
    .word 0x40b776b3  # andn x13, x14, x11
    .word 0x40c6e7b3  # orn x15, x13, x12
    .word 0x27078633  # aes32esmi x12, x15, x16, 0
    .word 0x0a9614b3  # clmul x9, x12, x9
    .word 0x273c0c33  # aes32esmi x24, x24, x19, 0
    .word 0x0a98bcb3  # clmulh x25, x17, x9
    .word 0x40ccc433  # xnor x8, x25, x12
    .word 0x60945633  # ror x12, x8, x9
    .word 0x10239c93  # sha256sig0 x25, x7
    .word 0x10171b13  # sha256sum1 x22, x14
    .word 0x098b44b3  # pack x9, x22, x24
    .word 0x40b4ec33  # orn x24, x9, x11
    .word 0x415c42b3  # xnor x5, x24, x21
    .word 0x0962cc33  # pack x24, x5, x22
