"""J-10C pylon list cleanup. Works on bytes, keeps encoding and line endings.

usage: python fix_pylons.py <ChinaAssetPack folder> [<ChinaAssetPack folder> ...]
All files are checked first; nothing is written if any expected text is absent.
"""
import re
import sys
from pathlib import Path

# CLSID -> replacement CLSID, or None to drop the entry from the pylons
DROP = {
    b"DIS_PL-10E": None,          # second PL-10E, model Su30_PL-10E does not exist
    b"DIS_CM-802AKG_AI": None,    # not declared in the current China Asset Pack
    b"DIS_KD-88_AI": None,        # not declared
    b"DIS_MER2_250_3_L": None,    # not declared
    b"DIS_MER2_250_3_R": None,    # not declared
}
RENAME = {
    b"DIS_RKT_90_UG": b"DIS_HF20_90_1_HE",  # renamed by Deka
    b"J10_BOMB_250_3": b"DIS_BOMB_250_3",   # same bomb, current id
}
ENTRY = re.compile(rb"""^\s*\{\s*CLSID\s*=\s*["']([^"']+)["']""")


def fix_aircraft(data):
    out, log, pylon, seen, has_new = [], [], None, set(), {}
    lines = data.splitlines(keepends=True)
    # which pylons already offer the good PL-15
    p = None
    for ln in lines:
        m = re.match(rb"^\s*pylon\((\d+)", ln)
        if m:
            p = int(m.group(1))
        e = ENTRY.match(ln)
        if e and e.group(1) == b"{J10C_PL15}":
            has_new[p] = True
    for ln in lines:
        m = re.match(rb"^\s*pylon\((\d+)", ln)
        if m:
            pylon, seen = int(m.group(1)), set()
        if re.match(rb"^\s*Tasks\s*=", ln):
            pylon = None
        e = ENTRY.match(ln)
        if pylon is None or not e:
            out.append(ln)
            continue
        c = e.group(1)
        new = c
        if c == b"DIS_PL-15":  # invisible twin of {J10C_PL15}
            new = None if has_new.get(pylon) else b"{J10C_PL15}"
        elif c in DROP:
            new = DROP[c]
        elif c in RENAME:
            new = RENAME[c]
        if new is not None and new in seen:
            new = None
        if new is None:
            log.append(f"pylon {pylon}: removed {c.decode()}")
            continue
        seen.add(new)
        if new != c:
            log.append(f"pylon {pylon}: {c.decode()} -> {new.decode()}")
            ln = ln.replace(c, new, 1)
        out.append(ln)
    return b"".join(out), log


def sub_once(data, old, new):
    if data.count(old) != 1:
        raise SystemExit(f"expected exactly one {old!r}, found {data.count(old)}")
    return data.replace(old, new)


todo = []
for root in map(Path, sys.argv[1:]):
    f = root / "Entries/Aircrafts/J-10C.lua"
    d, log = fix_aircraft(f.read_bytes())
    if not log:
        raise SystemExit(f"{f}: nothing to change, already fixed?")
    todo.append((f, d))
    f = root / "Entries/Payload.lua"
    line = b"dofile(current_mod_path .. '/Entries/Loadouts/mils_pl12.lua')"
    todo.append((f, sub_once(f.read_bytes(), line,
                 b"-- mils_pl12.lua not loaded: mils_sd10.lua already declares PL-12 (duplicate)")))
    f = root / "Entries/Loadouts/mils_pl15.lua"
    todo.append((f, sub_once(f.read_bytes(), b"'Su30_PL-15'", b"'PL-15_ByJ10C'")))
    f = root / "Entries/Loadouts/mils_pl10E.lua"
    todo.append((f, sub_once(f.read_bytes(), b"'Su30_PL-10E'", b"'PL-10E_ByJ10C'")))
for f, d in todo:
    f.write_bytes(d)
    print("written", f)
print("\n".join(log))
