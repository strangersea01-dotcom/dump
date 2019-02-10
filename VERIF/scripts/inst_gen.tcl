#!/usr/bin/env tclsh

if {$argc < 4} {
    puts stderr "Usage: $argv0 <out_S_file> <num_insts> <base_seed> <test_idx> \[chain_prob_0_to_100\]"
    exit 1
}

set out_file   [lindex $argv 0]
set num_insts  [expr {int([lindex $argv 1])}]
set base_seed  [expr {int([lindex $argv 2])}]
set test_idx   [expr {int([lindex $argv 3])}]
set chain_prob [expr {$argc >= 5 ? int([lindex $argv 4]) : 40}]

set seed [expr {$base_seed + $test_idx}]
expr {srand($seed)}

proc rand_rd {} {
    return [expr {5 + int(rand() * 21)}]
}

proc rand_rs {} {
    return [expr {5 + int(rand() * 21)}]
}

proc enc_r3 {funct7 rs2 rs1 funct3 rd opcode} {
    set word [expr {
        (($funct7 & 0x7F) << 25) |
        (($rs2    & 0x1F) << 20) |
        (($rs1    & 0x1F) << 15) |
        (($funct3 & 0x7)  << 12) |
        (($rd     & 0x1F) << 7)  |
        ($opcode  & 0x7F)
    }]
    return [format "0x%08x" $word]
}

# Master instruction table
# Format: {type mnemonic arg1 arg2 arg3}
#   r3  : funct7 funct3 opcode
#   u1  : funct7 rs2_subop funct3 opcode
#   aes : base_f5 funct3 opcode (bs locked to 0)
set inst_pool {
    {r3  pack       0x04 0x4 0x33}
    {r3  packh      0x04 0x7 0x33}
    {r3  andn       0x20 0x7 0x33}
    {r3  orn        0x20 0x6 0x33}
    {r3  xnor       0x20 0x4 0x33}
    {r3  rol        0x30 0x1 0x33}
    {r3  ror        0x30 0x5 0x33}
    {u1  zip        0x04 0x0f 0x1 0x13}
    {u1  unzip      0x04 0x0f 0x5 0x13}
    {r3  clmul      0x05 0x1 0x33}
    {r3  clmulh     0x05 0x3 0x33}
    {aes aes32esi   0x11 0x0 0x33}
    {aes aes32esmi  0x13 0x0 0x33}
    {u1  sha256sum0 0x08 0x00 0x1 0x13}
    {u1  sha256sum1 0x08 0x01 0x1 0x13}
    {u1  sha256sig0 0x08 0x02 0x1 0x13}
    {u1  sha256sig1 0x08 0x03 0x1 0x13}
}

set pool_len [llength $inst_pool]

set fh [open $out_file "w"]
puts $fh "# test_idx=$test_idx | seed=$seed | num_insts=$num_insts | chain_prob=$chain_prob%"

set prev_rd 5

for {set i 0} {$i < $num_insts} {incr i} {
    set use_chain [expr {int(rand() * 100) < $chain_prob}]
    set rs1 [expr {$use_chain ? $prev_rd : [rand_rs]}]
    set rs2 [rand_rs]
    set rd  [rand_rd]

    set spec  [lindex $inst_pool [expr {int(rand() * $pool_len)}]]
    set itype [lindex $spec 0]
    set mnem  [lindex $spec 1]

    switch -- $itype {
        r3 {
            lassign $spec _ _ f7 f3 op
            set word [enc_r3 $f7 $rs2 $rs1 $f3 $rd $op]
            puts $fh [format "    .word %s  # %s x%d, x%d, x%d" $word $mnem $rd $rs1 $rs2]
        }
        u1 {
            lassign $spec _ _ f7 subop f3 op
            set word [enc_r3 $f7 $subop $rs1 $f3 $rd $op]
            puts $fh [format "    .word %s  # %s x%d, x%d" $word $mnem $rd $rs1]
        }
        aes {
            lassign $spec _ _ base_f5 f3 op
            # set bs [expr {int(rand() * 4)}]
            set bs 0
            set f7 [expr {($bs << 5) | $base_f5}]
            set word [enc_r3 $f7 $rs2 $rs1 $f3 $rd $op]
            puts $fh [format "    .word %s  # %s x%d, x%d, x%d, %d" $word $mnem $rd $rs1 $rs2 $bs]
        }
    }

    set prev_rd $rd
}

close $fh
