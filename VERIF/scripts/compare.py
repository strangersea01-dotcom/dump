#!/usr/bin/env python3
import sys
import os
import re
import shutil
import struct
from datetime import datetime

COMMIT_RE = re.compile(
    r"(0x[0-9a-fA-F]+)\s+\((0x[0-9a-fA-F]+)\)\s+(x\d+)\s+(0x[0-9a-fA-F]+)"
)

def load_test_body_words(bin_path):
    if not bin_path or not os.path.exists(bin_path):
        return None
    with open(bin_path, "rb") as f:
        data = f.read()
    words = {}
    for offset in range(0, len(data) - (len(data) % 4), 4):
        word = struct.unpack("<I", data[offset:offset+4])[0]
        words[offset] = f"0x{word:08x}"
    return words

def parse_rtl_trace(filepath):
    entries = []
    with open(filepath, "r") as f:
        for line_num, line in enumerate(f, 1):
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            m = COMMIT_RE.search(line)
            if m:
                pc_str, inst, rd, val = m.groups()
                pc_val = int(pc_str, 16)
                entries.append({
                    "line": line_num,
                    "offset": pc_val,
                    "pc": f"0x{pc_val:08x}",
                    "raw_pc": f"0x{pc_val:08x}",
                    "inst": inst.lower(),
                    "rd": rd.lower(),
                    "val": val.lower(),
                    "raw": line
                })
    return entries

def parse_spike_test_body(filepath, test_words=None):
    raw_commits = []
    with open(filepath, "r") as f:
        for line_num, line in enumerate(f, 1):
            line = line.strip()
            m = COMMIT_RE.search(line)
            if m:
                pc_str, inst, rd, val = m.groups()
                pc_val = int(pc_str, 16)
                if pc_val < 0x80000000:
                    continue  # Skip Spike boot ROM
                raw_commits.append({
                    "line": line_num,
                    "pc_val": pc_val,
                    "raw_pc": pc_str.lower(),
                    "inst": inst.lower(),
                    "rd": rd.lower(),
                    "val": val.lower(),
                    "raw": line
                })

    start_idx = 0
    for idx, c in enumerate(raw_commits):
        if c["rd"] == "x31":
            start_idx = idx + 1
            break

    if start_idx >= len(raw_commits):
        return []

    body_commits = raw_commits[start_idx:]
    if not body_commits:
        return []

    if test_words:
        # Spike skips NOPs. Find where Spike's first logged instruction actually lives in our binary
        first_spike_inst = body_commits[0]["inst"]
        base_offset = 0
        for offset in sorted(test_words.keys()):
            if test_words[offset] == first_spike_inst:
                base_offset = offset
                break
        
        base_pc = body_commits[0]["pc_val"] - base_offset
        max_offset = max(test_words.keys())
        filtered = [
            c for c in body_commits
            if 0 <= (c["pc_val"] - base_pc) <= max_offset
            and test_words.get(c["pc_val"] - base_pc) == c["inst"]
        ]
    else:
        base_pc = body_commits[0]["pc_val"]
        filtered = body_commits
        if len(filtered) >= 3 and filtered[-3]["inst"] == "0x00100e13":
            filtered = filtered[:-3]

    entries = []
    for c in filtered:
        rel_pc = c["pc_val"] - base_pc
        entries.append({
            "line": c["line"],
            "offset": rel_pc,
            "pc": f"0x{rel_pc:08x}",
            "raw_pc": c["raw_pc"],
            "inst": c["inst"],
            "rd": c["rd"],
            "val": c["val"],
            "raw": c["raw"]
        })
    return entries

def main():
    if len(sys.argv) < 3:
        print("Usage: compare.py <spike_trace.log> <rtl_trace.log> [test_body.bin] [reports_base_dir]")
        sys.exit(1)

    spike_file  = sys.argv[1]
    rtl_file    = sys.argv[2]
    bin_file    = sys.argv[3] if len(sys.argv) >= 4 else None
    reports_dir = sys.argv[4] if len(sys.argv) >= 5 else "VERIF/reports"

    test_words    = load_test_body_words(bin_file)
    spike_entries = parse_spike_test_body(spike_file, test_words)
    rtl_entries   = parse_rtl_trace(rtl_file)

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    run_dir   = os.path.join(reports_dir, f"run_{timestamp}")
    os.makedirs(run_dir, exist_ok=True)

    report_path = os.path.join(run_dir, "verification_report.log")
    shutil.copy2(spike_file, os.path.join(run_dir, os.path.basename(spike_file)))
    shutil.copy2(rtl_file,   os.path.join(run_dir, os.path.basename(rtl_file)))

    latest_link = os.path.join(reports_dir, "latest")
    try:
        if os.path.islink(latest_link) or os.path.exists(latest_link):
            os.remove(latest_link)
        os.symlink(f"run_{timestamp}", latest_link)
    except OSError:
        pass

    rtl_by_pc  = {e["pc"]: e for e in rtl_entries}
    mismatches = 0
    passed     = 0

    full_report_lines = []
    console_mismatch_lines = []

    header = [
        "=" * 76,
        f"   RISC-V Scalar Cryptography Verification Report ({timestamp})",
        "=" * 76,
        f"Test Binary                    : {bin_file if bin_file else 'N/A'}",
        f"Spike Golden Trace (Test Body) : {len(spike_entries)} instructions",
        f"RTL Simulation Log             : {len(rtl_entries)} instructions",
        f"Report Directory               : {run_dir}",
        "-" * 76,
    ]
    full_report_lines.extend(header)

    for idx, s in enumerate(spike_entries, 1):
        pc = s["pc"]
        if pc not in rtl_by_pc:
            mismatches += 1
            msg = [
                f"[MISSING IN RTL] Inst #{idx:02d} at PC={pc} (Spike PC={s['raw_pc']})",
                f"  Spike : {pc} ({s['inst']}) {s['rd']:<3} {s['val']}",
                "-" * 76
            ]
            full_report_lines.extend(msg)
            console_mismatch_lines.extend(msg)
            continue

        r = rtl_by_pc[pc]
        diffs = []
        if s["inst"] != r["inst"]:
            diffs.append(f"INST: Spike={s['inst']} vs RTL={r['inst']}")
        if s["rd"] != r["rd"]:
            diffs.append(f"RD  : Spike={s['rd']} vs RTL={r['rd']}")
        if s["val"] != r["val"]:
            diffs.append(f"DATA: Spike={s['val']} vs RTL={r['val']}")

        if diffs:
            mismatches += 1
            msg = [
                f"[FAIL] Inst #{idx:02d} at PC={pc} ({s['inst']})",
                f"  Spike : {pc} ({s['inst']}) {s['rd']:<3} {s['val']}",
                f"  RTL   : {r['pc']} ({r['inst']}) {r['rd']:<3} {r['val']}",
            ]
            for d in diffs:
                msg.append(f"  --> {d}")
            msg.append("-" * 76)
            full_report_lines.extend(msg)
            console_mismatch_lines.extend(msg)
        else:
            passed += 1
            full_report_lines.append(
                f"[PASS] Inst #{idx:02d} | {pc} ({s['inst']}) {s['rd']:<3} {s['val']}"
            )

    footer = [
        "=" * 76,
        f"SUMMARY: {passed}/{len(spike_entries)} Passed | {mismatches} Failed/Missing",
        f"Full Report Saved To: {report_path}",
        "=" * 76,
    ]
    full_report_lines.extend(footer)

    with open(report_path, "w") as rf:
        rf.write("\n".join(full_report_lines) + "\n")

    print("\n".join(header))
    if console_mismatch_lines:
        print("\n".join(console_mismatch_lines))
    else:
        print("No mismatches found!")
    print("\n".join(footer))

    if mismatches == 0 and len(spike_entries) == len(rtl_entries) and len(spike_entries) > 0:
        print("\033[92m[TEST PASSED] RTL matches Spike Golden Model 100%!\033[0m")
        sys.exit(0)
    else:
        print(f"\033[91m[TEST FAILED] Verification detected {mismatches} issue(s).\033[0m")
        sys.exit(1)

if __name__ == "__main__":
    main()
