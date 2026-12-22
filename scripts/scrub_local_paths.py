#!/usr/bin/env python3
"""Replace the author's local folder paths in copied records with neutral ones, so the repo can be published.

  /private/tmp/claude-<uid>/-Users-<user>/<session-id>  ->  /tmp/scratch
  /Users/<user>                                        ->  ~

Applies to every text file in the repo (not .git) and to every member of the repo's .tar.xz archives (an archive that
changes is rebuilt deterministically: sorted members, mtime 0, owner 0). Binary files are left alone and reported if
they contain a match. Run from anywhere: python3 scripts/scrub_local_paths.py [--check]
"""
from __future__ import annotations

import io
import lzma
import re
import sys
import tarfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
USER = Path.home().name  # the local account name, read at run time so it is not written into the repo
RULES = [
    (re.compile(rb"/private/tmp/claude-[0-9]+/-Users-" + USER.encode() + rb"/[0-9a-f-]+"), b"/tmp/scratch"),
    (re.compile(rb"/Users/" + USER.encode()), b"~"),
]
LEFT = re.compile(USER.encode())


def scrub(data: bytes) -> tuple[bytes, int]:
    n = 0
    for rx, rep in RULES:
        data, k = rx.subn(rep, data)
        n += k
    return data, n


def is_text(data: bytes) -> bool:
    if b"\x00" in data[:65536]:
        return False
    try:
        data.decode("utf-8")
        return True
    except UnicodeDecodeError:
        return False


def do_archive(path: Path, check: bool) -> tuple[int, int]:
    raw = lzma.decompress(path.read_bytes())
    members = []
    changed = 0
    with tarfile.open(fileobj=io.BytesIO(raw), mode="r:") as tf:
        for m in tf.getmembers():
            data = tf.extractfile(m).read() if m.isfile() else None
            if data is not None and is_text(data):
                data, k = scrub(data)
                changed += k
            members.append((m, data))
    left = sum(len(LEFT.findall(d)) for _, d in members if d is not None)
    if changed and not check:
        buf = io.BytesIO()
        with tarfile.open(fileobj=buf, mode="w:", format=tarfile.PAX_FORMAT) as out:
            for m, data in sorted(members, key=lambda x: x[0].name):
                info = tarfile.TarInfo(m.name)
                info.type = m.type
                info.mode = m.mode
                info.mtime = 0
                info.uid = info.gid = 0
                info.uname = info.gname = ""
                if data is not None:
                    info.size = len(data)
                    out.addfile(info, io.BytesIO(data))
                else:
                    out.addfile(info)
        path.write_bytes(lzma.compress(buf.getvalue(), preset=9 | lzma.PRESET_EXTREME))
    return changed, left


def main() -> None:
    check = "--check" in sys.argv
    total = files = 0
    binary_hits = []
    for p in sorted(REPO.rglob("*")):
        if ".git" in p.relative_to(REPO).parts or not p.is_file():
            continue
        if p.name.endswith(".tar.xz"):
            k, left = do_archive(p, check)
            if k or left:
                print(f"archive {p.relative_to(REPO)}: {k} replaced, {left} left")
            total += k
            continue
        data = p.read_bytes()
        if not is_text(data):
            if LEFT.search(data):
                binary_hits.append(str(p.relative_to(REPO)))
            continue
        new, k = scrub(data)
        if k:
            files += 1
            total += k
            if not check:
                p.write_bytes(new)
    left = []
    for p in REPO.rglob("*"):
        if ".git" in p.relative_to(REPO).parts or not p.is_file() or p.name.endswith(".tar.xz"):
            continue
        data = p.read_bytes()
        if is_text(data) and LEFT.search(data):
            left.append(str(p.relative_to(REPO)))
    print(f"{'would replace' if check else 'replaced'} {total} occurrences in {files} text files (plus archives)")
    print(f"text files still containing '{USER}': {len(left)} {left[:5]}")
    print(f"binary files containing '{USER}': {len(binary_hits)} {binary_hits[:5]}")


if __name__ == "__main__":
    main()
