#!/usr/bin/env python3
"""DG-SCAN-03: every texture-path-shaped XML field in Core+DLC, checked against
the installed texture index. Reports exact / double-ext / case-only / missing.

This is a data audit of what the Def -> Graphic layer will ask ContentFinder for;
it does not execute the game.
"""
import json, os, sys, collections, re
import xml.etree.ElementTree as ET

GAME = os.path.expanduser("~/rwrun/game")
DATA = os.path.join(GAME, "Data")
IDX = json.load(open(os.path.expanduser("~/rw4/texidx.json")))

tex = {}
for k in IDX["core"]:
    tex.setdefault(k, set()).add("Core")
for k, v in IDX["dlc"].items():
    tex.setdefault(k, set()).update(v)
stems = {}
for k in tex:
    stems.setdefault(os.path.splitext(k)[0], set()).add(k)
lower_stems = collections.defaultdict(list)
for s in stems:
    lower_stems[s.lower()].append(s)
EXTS = (".png", ".psd", ".jpg", ".jpeg", ".dds")
TAGS = ("texPath", "graphicPath", "maskPath", "uiIconPath", "wornGraphicPath",
        "cornerOverlayPath", "bodyGraphicPath", "pathPrefix", "graphicPath")

def status(p):
    if p in stems:
        return "exact"
    for e in EXTS:
        if p + e in stems:
            return "double-ext"
    if p.lower() in lower_stems:
        return "case-only"
    if any(k.startswith(p.rstrip("/") + "/") for k in tex):
        return "folder"
    return "missing"

def defname_of(el, root):
    # nearest ancestor <ThingDef>/<ThingStyleDef>/... defName
    return None

rows = []
for dp, _, fs in os.walk(DATA):
    if "/Defs" not in dp:
        continue
    for f in sorted(fs):
        if not f.endswith(".xml"):
            continue
        p = os.path.join(dp, f)
        try:
            tree = ET.parse(p)
        except Exception as e:
            print("parse-error", p, e, file=sys.stderr)
            continue
        root = tree.getroot()
        for d in root:
            dn = d.findtext("defName")
            for el in d.iter():
                if el.tag not in TAGS or not el.text:
                    continue
                val = el.text.strip()
                if not val or "{" in val or "$" in val or val.startswith("("):
                    continue
                rows.append({"def": dn, "tag": el.tag, "path": val,
                             "status": status(val), "src": os.path.relpath(p, GAME)})

print("path fields:", len(rows))
print("status:", collections.Counter(r["status"] for r in rows))
print("\nmissing (unique path / def):")
seen = set()
for r in rows:
    if r["status"] != "missing":
        continue
    key = (r["def"], r["tag"], r["path"])
    if key in seen:
        continue
    seen.add(key)
    print(f"  {str(r['def']):32s} {r['tag']:14s} {r['path']:65s} {r['src']}")
print("\ncase-only:")
seen = set()
for r in rows:
    if r["status"] != "case-only":
        continue
    key = (r["def"], r["tag"], r["path"])
    if key in seen:
        continue
    seen.add(key)
    print(f"  {str(r['def']):32s} {r['tag']:14s} {r['path']:65s} {r['src']}")
print("\ndouble-ext:")
seen = set()
for r in rows:
    if r["status"] != "double-ext":
        continue
    key = (r["def"], r["tag"], r["path"])
    if key in seen:
        continue
    seen.add(key)
    print(f"  {str(r['def']):32s} {r['tag']:14s} {r['path']:65s} {r['src']}")

json.dump(rows, open(os.path.join(os.path.dirname(__file__), "out", "scan3.json"), "w"),
          ensure_ascii=False, indent=1)
