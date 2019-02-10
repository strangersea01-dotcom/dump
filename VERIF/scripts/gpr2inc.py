#!/usr/bin/env python3
import sys

def generate_gpr_inc(gpr_hex_path, inc_out_path):
    with open(gpr_hex_path, "r") as f:
        lines = [line.strip() for line in f if line.strip()]

    if len(lines) != 32:
        print(f"[ERROR] Expected 32 lines in {gpr_hex_path}, found {len(lines)}")
        sys.exit(1)

    with open(inc_out_path, "w") as out_f:
        out_f.write("# Auto-generated from gpr.hex - DO NOT EDIT MANUALLY\n")
        # Line 0 is x0 (hardwired zero, skip), Lines 1..31 map to x1..x31
        for reg_idx in range(1, 32):
            # Split at '//' or whitespace and take only the 8-digit hex string
            hex_val = lines[reg_idx].split()[0]
            out_f.write(f"    li x{reg_idx}, 0x{hex_val}  # x{reg_idx}\n")

    print(f"[SUCCESS] Generated Spike GPR init file -> {inc_out_path}")

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Usage: python3 gpr2inc.py <path_to_gpr.hex> <output_gpr_init.inc>")
        sys.exit(1)
    generate_gpr_inc(sys.argv[1], sys.argv[2])
