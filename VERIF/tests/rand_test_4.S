# test_idx=4 | seed=1004 | num_insts=50 | chain_prob=40%
    .word 0x10229793  # sha256sig0 x15, x5
    .word 0x08f49293  # zip x5, x9
    .word 0x26f285b3  # aes32esmi x11, x5, x15, 0
    .word 0x103b1a13  # sha256sig1 x20, x22
    .word 0x608a17b3  # rol x15, x20, x8
    .word 0x610792b3  # rol x5, x15, x16
    .word 0x41994cb3  # xnor x25, x18, x25
    .word 0x40597833  # andn x16, x18, x5
    .word 0x08f2d293  # unzip x5, x5
    .word 0x40767cb3  # andn x25, x12, x7
    .word 0x0b5c9433  # clmul x8, x25, x21
    .word 0x405a79b3  # andn x19, x20, x5
    .word 0x41654ab3  # xnor x21, x10, x22
    .word 0x10361893  # sha256sig1 x17, x12
    .word 0x0878c833  # pack x16, x17, x7
    .word 0x10199713  # sha256sum1 x14, x19
    .word 0x0b471533  # clmul x10, x14, x20
    .word 0x10251b93  # sha256sig0 x23, x10
    .word 0x414bf333  # andn x6, x23, x20
    .word 0x40e373b3  # andn x7, x6, x14
    .word 0x60b6d7b3  # ror x15, x13, x11
    .word 0x08fb9313  # zip x6, x23
    .word 0x10361613  # sha256sig1 x12, x12
    .word 0x41146733  # orn x14, x8, x17
    .word 0x615715b3  # rol x11, x14, x21
    .word 0x10369813  # sha256sig1 x16, x13
    .word 0x10381293  # sha256sig1 x5, x16
    .word 0x0b293bb3  # clmulh x23, x18, x18
    .word 0x09387c33  # packh x24, x16, x19
    .word 0x40ac7a33  # andn x20, x24, x10
    .word 0x60ecd4b3  # ror x9, x25, x14
    .word 0x40d576b3  # andn x13, x10, x13
    .word 0x10269b93  # sha256sig0 x23, x13
    .word 0x41086ab3  # orn x21, x16, x16
    .word 0x60a39b33  # rol x22, x7, x10
    .word 0x40f36533  # orn x10, x6, x15
    .word 0x419569b3  # orn x19, x10, x25
    .word 0x08cb7ab3  # packh x21, x22, x12
    .word 0x0875fc33  # packh x24, x11, x7
    .word 0x08dc7533  # packh x10, x24, x13
    .word 0x610513b3  # rol x7, x10, x16
    .word 0x10139a93  # sha256sum1 x21, x7
    .word 0x08837533  # packh x10, x6, x8
    .word 0x405a6333  # orn x6, x20, x5
    .word 0x10171793  # sha256sum1 x15, x14
    .word 0x22628ab3  # aes32esi x21, x5, x6, 0
    .word 0x23878633  # aes32esi x12, x15, x24, 0
    .word 0x41167333  # andn x6, x12, x17
    .word 0x10051613  # sha256sum0 x12, x10
    .word 0x0ab61633  # clmul x12, x12, x11
