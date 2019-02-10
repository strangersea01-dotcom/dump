# test_idx=1 | seed=1001 | num_insts=50 | chain_prob=40%
    .word 0x407665b3  # orn x11, x12, x7
    .word 0x0b05bcb3  # clmulh x25, x11, x16
    .word 0x08fc5893  # unzip x17, x24
    .word 0x10089993  # sha256sum0 x19, x17
    .word 0x60ebd833  # ror x16, x23, x14
    .word 0x0ae81333  # clmul x6, x16, x14
    .word 0x269b8cb3  # aes32esmi x25, x23, x9, 0
    .word 0x410b7533  # andn x10, x22, x16
    .word 0x0b3515b3  # clmul x11, x10, x19
    .word 0x26758433  # aes32esmi x8, x11, x7, 0
    .word 0x10141c93  # sha256sum1 x25, x8
    .word 0x409ce2b3  # orn x5, x25, x9
    .word 0x0859f833  # packh x16, x19, x5
    .word 0x60581ab3  # rol x21, x16, x5
    .word 0x26d70b33  # aes32esmi x22, x14, x13, 0
    .word 0x27048633  # aes32esmi x12, x9, x16, 0
    .word 0x41867c33  # andn x24, x12, x24
    .word 0x08fc5913  # unzip x18, x24
    .word 0x10341413  # sha256sig1 x8, x8
    .word 0x08f41713  # zip x14, x8
    .word 0x10161993  # sha256sum1 x19, x12
    .word 0x10161b13  # sha256sum1 x22, x12
    .word 0x101b1793  # sha256sum1 x15, x22
    .word 0x10379313  # sha256sig1 x6, x15
    .word 0x0a55b3b3  # clmulh x7, x11, x5
    .word 0x08fb9c93  # zip x25, x23
    .word 0x277302b3  # aes32esmi x5, x6, x23, 0
    .word 0x09687433  # packh x8, x16, x22
    .word 0x093bc7b3  # pack x15, x23, x19
    .word 0x22778533  # aes32esi x10, x15, x7, 0
    .word 0x23368633  # aes32esi x12, x13, x19, 0
    .word 0x10361413  # sha256sig1 x8, x12
    .word 0x085647b3  # pack x15, x12, x5
    .word 0x10279813  # sha256sig0 x16, x15
    .word 0x08ac7bb3  # packh x23, x24, x10
    .word 0x0ae996b3  # clmul x13, x19, x14
    .word 0x60e41a33  # rol x20, x8, x14
    .word 0x22c503b3  # aes32esi x7, x10, x12, 0
    .word 0x26a38c33  # aes32esmi x24, x7, x10, 0
    .word 0x614a18b3  # rol x17, x20, x20
    .word 0x27650633  # aes32esmi x12, x10, x22, 0
    .word 0x0b973633  # clmulh x12, x14, x25
    .word 0x08f5da93  # unzip x21, x11
    .word 0x407c7633  # andn x12, x24, x7
    .word 0x08fc9813  # zip x16, x25
    .word 0x08f85793  # unzip x15, x16
    .word 0x40c7c7b3  # xnor x15, x15, x12
    .word 0x10039793  # sha256sum0 x15, x7
    .word 0x60779733  # rol x14, x15, x7
    .word 0x102a1a13  # sha256sig0 x20, x20
