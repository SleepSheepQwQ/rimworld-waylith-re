#!/usr/bin/env python3
"""DG-SCAN-01: resolve ThingDef.graphicData across Core+DLC and check every
path the Def -> Graphic layer will ask for.

No game launch, no Unity: pure XML + asset-index comparison.
Inheritance model: RimWorld's XmlInheritance merges an object node field-wise;
a child <graphicData> keeps parent fields it does not itself name. We model the
graphic fields only, which is exactly what GraphicData/ThingDef read.
"""
import json, os, re, sys, collections
import xml.etree.ElementTree as ET

GAME = os.path.expanduser("~/rwrun/game")
DATA = os.path.join(GAME, "Data")
IDX = json.load(open(os.path.expanduser("~/rw4/texidx.json")))

# texture index: stem -> set(extension), exact path -> set(ext)
tex_exact = {}
for k in IDX["core"]:
    tex_exact.setdefault(k, set()).add("Core")
for k, v in IDX["dlc"].items():
    tex_exact.setdefault(k, set()).update(v)
tex_stems = collections.defaultdict(set)
for k in tex_exact:
    stem, ext = os.path.splitext(k)
    tex_stems[stem].add(ext.lower())
lower_stems = collections.defaultdict(list)
for s in tex_stems:
    lower_stems[s.lower()].append(s)

GFIELDS = ("graphicClass", "texPath", "maskPath", "shaderType", "color", "colorTwo",
           "drawSize", "linkType", "onGroundRandomRotateAngle", "ignoreThingDrawColor")

def txt(el, tag):
    x = el.findtext(tag)
    return x.strip() if x and x.strip() else None

def child_gd(d):
    for el in d:
        if el.tag == "graphicData":
            return el
    return None

def gd_fields(gd):
    out = {}
    if gd is None:
        return out
    if gd.get("Inherit") == "False":
        out["__reset__"] = True
    for k in GFIELDS:
        v = txt(gd, k)
        if v is not None:
            out[k] = v
    return out

def def_name(d):
    return txt(d, "defName")

def main():
    defs = {}
    files = []
    for dp, _, fs in os.walk(DATA):
        if "/Defs" not in dp:
            continue
        for f in sorted(fs):
            if not f.endswith(".xml"):
                continue
            p = os.path.join(dp, f)
            try:
                root = ET.parse(p).getroot()
            except Exception as e:
                print("parse-error", p, e, file=sys.stderr)
                continue
            for d in root:
                if d.tag not in ("ThingDef", "TerrainDef"):
                    continue
                nm = d.get("Name")
                dn = def_name(d)
                key = nm or dn
                if not key or key in defs:
                    continue
                defs[key] = {
                    "key": key, "defName": dn, "tag": d.tag,
                    "parent": d.get("ParentName"), "abstract": d.get("Abstract") == "True",
                    "own_gd": child_gd(d) is not None,
                    "own": gd_fields(child_gd(d)),
                    "src": os.path.relpath(p, GAME),
                }
                files.append(p)

    def resolve(key, seen=None):
        seen = seen or set()
        if key in seen or key not in defs:
            return {}
        seen.add(key)
        d = defs[key]
        out = resolve(d["parent"], seen) if d["parent"] else {}
        own = dict(d["own"])
        if own.pop("__reset__", False):
            out = {}
        out.update(own)
        return out

    rows = []
    for key, d in defs.items():
        if d["abstract"] or d["tag"] != "ThingDef":
            continue
        r = resolve(key)
        gc = r.get("graphicClass")
        tex = r.get("texPath")
        row = {
            "key": key, "def": d["defName"], "src": d["src"],
            "gc": gc, "texPath": tex, "maskPath": r.get("maskPath"),
            "shaderType": r.get("shaderType"), "color": r.get("color"),
            "colorTwo": r.get("colorTwo"), "drawSize": r.get("drawSize"),
            "linkType": r.get("linkType"),
            "hasGraphicData": bool(r),
            "ownGraphicClass": d["own"].get("graphicClass"),
            "parent": d["parent"],
        }
        # path existence (folder for collection types, stem for single/multi)
        st = "n/a"
        if tex:
            if tex in tex_stems:
                st = "exact"
            elif tex.lower() in lower_stems:
                st = "case-only"
            else:
                st = "missing"
        row["texStatus"] = st
        rows.append(row)

    json.dump(rows, open(os.path.join(os.path.dirname(__file__), "out", "scan1.json"), "w"),
              ensure_ascii=False, indent=1)

    print("concrete ThingDefs:", len(rows))
    print("graphicClass resolved:", collections.Counter(r["gc"] for r in rows).most_common())
    print("\nno graphicClass but graphicData fields present:")
    n = 0
    for r in rows:
        if r["hasGraphicData"] and not r["gc"]:
            n += 1
            print(" ", r["def"], r["src"], "parent=", r["parent"], "tex=", r["texPath"])
    print(" count:", n)
    print("\nno graphicData at all:")
    for r in rows:
        if not r["hasGraphicData"]:
            print(" ", r["def"], r["src"], "gc=", r["gc"], "tex=", r["texPath"])
    print("\ntexStatus counts:", collections.Counter(r["texStatus"] for r in rows))
    print("\nmissing / case-only texPath:")
    for r in rows:
        if r["texStatus"] in ("missing", "case-only"):
            print(f"  {r['texStatus']:9s} {r['def']:35s} gc={r['gc']} tex={r['texPath']} src={r['src']}")

if __name__ == "__main__":
    main()
