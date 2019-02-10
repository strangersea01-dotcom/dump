#!/usr/bin/env python3
import sys
import os
import datetime
import shutil


def bin_to_byte_hex(bin_file, base_out_dir):
    with open(bin_file, "rb") as f:
        data = f.read()

    while len(data) % 4 != 0:
        data += b'\x00'

    b0_lines, b1_lines, b2_lines, b3_lines = [], [], [], []
    for i in range(0, len(data), 4):
        b0_lines.append(f"{data[i+0]:02X}\n")
        b1_lines.append(f"{data[i+1]:02X}\n")
        b2_lines.append(f"{data[i+2]:02X}\n")
        b3_lines.append(f"{data[i+3]:02X}\n")

    

    # Generate timestamp string (e.g., 20261029_133700)
    timestamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    timestamp_dir = os.path.join(base_out_dir, f"run_{timestamp}")
    current_dir = os.path.join(base_out_dir, "current")

    # Create timestamped directory
    os.makedirs(timestamp_dir, exist_ok=True)

    # 1. Define timestamped directory for this specific run
    timestamp_str = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    timestamp_dir = os.path.join(base_out_dir, f"run_{timestamp_str}")
    os.makedirs(timestamp_dir, exist_ok=True)

    # 2. Write the four byte hex files into the timestamped folder
    all_byte_lists = [b0_lines, b1_lines, b2_lines, b3_lines]
    for idx, lines in enumerate(all_byte_lists):
        hex_path = os.path.join(timestamp_dir, f"byte_{idx}.hex")
        with open(hex_path, "w") as out_f:
            out_f.writelines(lines)

    # 3. Update the 'current' symlink to point to this new run folder
    current_dir = os.path.join(base_out_dir, "current")
    if os.path.islink(current_dir) or os.path.exists(current_dir):
        os.remove(current_dir)
    os.symlink(os.path.basename(timestamp_dir), current_dir)
    print(f"[SUCCESS] Archived run to {timestamp_dir}")
    print(f"[SUCCESS] Updated 'current' link -> {timestamp_dir}")





if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Usage: python3 bin2bytehex.py <input.bin> <base_memory_dir>")
        sys.exit(1)
    bin_to_byte_hex(sys.argv[1], sys.argv[2])
