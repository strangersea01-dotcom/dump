.section .text.init
.globl _start

_start:
.include "gpr_init.inc"

# ---------------------------------------------------------
# Assembler pastes active test body here
# ---------------------------------------------------------
.include TEST_BODY_INC

# ---------------------------------------------------------
# Spike stop simulation (HTIF)
# ---------------------------------------------------------
li x28, 1
la x29, tohost
sw x28, 0(x29)

1:  j 1b

.section .tohost, "aw", @progbits
.align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0

