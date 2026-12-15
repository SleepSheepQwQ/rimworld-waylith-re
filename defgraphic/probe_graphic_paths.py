#!/usr/bin/env python3
"""DG-SCAN-02: which concrete ThingDef would fail to produce a Graphic, and why.

Models only what the engine reads:
  Graphic_Single  -> ContentFinder.Get(texPath)                    (Graphic_Single.Init)
  Graphic_Multi   -> Get(texPath + "_north"), then _east/_south/_west, then plain texPath
  Graphic_Random / Graphic_Collection -> GetAllInFolder(texPath)
  Graphic_StackCount / Graphic_Cluster / Graphic_Indexed / Graphic_Appearances
                     -> own Init (folder or single stem)
and records whether each name exists exactly, only with the source extension kept
("double-ext": the DLC asset name Foo.psd.dds loses only .dds in ReloadAll),
only case-insensitively, or not at all.
"""
import json, os, sys, collections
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
lower_tex = collections.defaultdict(list)
for k in tex:
    lower_tex[k.lower()].append(k)

EXTS = (".png", ".psd", ".jpg", ".jpeg")
FOLDER_CLASSES = {"Graphic_Random", "Graphic_Appearances", "Graphic_Cluster",
                  "Graphic_ClusterTight", "Graphic_MealVariants", "Graphic_StackCount",
                  "Graphic_Indexed", "Graphic_Genepack", "Graphic_Flicker",
                  "Graphic_ActivityStaged", "Graphic_MoteRandom", "GraphicMote_RandomWithAgeSecs"}
SINGLE_CLASSES = {"Graphic_Single", "Graphic_StackCount", "Graphic_Indexed",
                  "Graphic_Genepack", "Graphic_Single_AgeSecs", "Graphic_Single_SquashNStretch",
                  "Graphic_Indexed_SquashNStretch", "Graphic_ActivityMask"}
MULTI_CLASSES = {"Graphic_Multi", "Graphic_Multi_BuildingWorking", "Graphic_Multi_Mote",
                 "Graphic_Multi_AgeSecs"}

def exists(name):
    if name in stems:
        return "exact"
    for e in EXTS:
        if name + e in stems:
            return "double-ext"
    if name.lower() in lower_stems:
        return "case-only"
    return "missing"

def folder_exists(name):
    pre = name.rstrip("/") + "/"
    if any(k.startswith(pre) for k in tex):
        return "exact"
    if name.lower() in lower_stems or any(k.lower().startswith(pre.lower()) for k in tex):
        return "case-only"
    return "missing"

def txt(el, tag):
    x = el.findtext(tag) if el is not None else None
    return x.strip() if x and x.strip() else None

def parse():
    defs = {}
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
                if d.tag != "ThingDef":
                    continue
                nm = d.get("Name")
                dn = txt(d, "defName")
                key = nm or dn
                if not key or key in defs:
                    continue
                gd = d.find("graphicData")
                defs[key] = {
                    "key": key, "defName": dn, "parent": d.get("ParentName"),
                    "abstract": (d.get("Abstract") or "").lower() == "true",
                    "own_gd": gd is not None,
                    "gfields": {k: txt(gd, k) for k in
                                ("graphicClass", "texPath", "maskPath", "shaderType",
                                 "drawSize", "color", "colorTwo")},
                    "uiIconPath": txt(d, "uiIconPath"),
                    "size": txt(d, "size"),
                    "src": os.path.relpath(p, GAME),
                }
    return defs

def resolve(defs, key, field, seen=None):
    seen = seen or set()
    if key in seen or key not in defs:
        return None
    seen.add(key)
    d = defs[key]
    if field in d["gfields"] and d["gfields"][field] is not None:
        return d["gfields"][field]
    return resolve(defs, d["parent"], field, seen) if d["parent"] else None

def resolve_ui(defs, key, seen=None):
    seen = seen or set()
    if key in seen or key not in defs:
        return None
    seen.add(key)
    d = defs[key]
    if d["uiIconPath"]:
        return d["uiIconPath"]
    return resolve_ui(defs, d["parent"], seen) if d["parent"] else None

def main():
    defs = parse()
    rows = []
    for key, d in defs.items():
        if d["abstract"]:
            continue
        gc = resolve(defs, key, "graphicClass")
        texpath = resolve(defs, key, "texPath")
        mask = resolve(defs, key, "maskPath")
        ui = resolve_ui(defs, key)
        row = {"def": d["defName"], "key": key, "gc": gc, "texPath": texpath,
               "maskPath": mask, "uiIconPath": ui, "src": d["src"],
               "parent": d["parent"], "size": d["size"],
               "bodyStatus": "n/a", "maskStatus": "n/a", "uiStatus": "n/a"}
        if ui:
            row["uiStatus"] = exists(ui)
        if texpath:
            if gc in FOLDER_CLASSES:
                row["bodyStatus"] = folder_exists(texpath)
            elif gc in MULTI_CLASSES:
                st = [exists(texpath + s) for s in ("_north", "_east", "_south", "_west")]
                row["bodyStatus"] = ("exact" if all(x == "exact" for x in st)
                                     else "partial" if any(x != "missing" for x in st)
                                     else exists(texpath))
            elif gc in SINGLE_CLASSES:
                row["bodyStatus"] = exists(texpath)
            else:
                row["bodyStatus"] = exists(texpath)
        if mask:
            row["maskStatus"] = exists(mask)
        rows.append(row)

    out = os.path.join(os.path.dirname(__file__), "out", "scan2.json")
    json.dump(rows, open(out, "w"), ensure_ascii=False, indent=1)

    print("concrete ThingDefs:", len(rows))
    print("by class:", collections.Counter(r["gc"] for r in rows).most_common())
    print("\nbodyStatus:", collections.Counter(r["bodyStatus"] for r in rows))
    print("uiStatus:", collections.Counter(r["uiStatus"] for r in rows))
    print("maskStatus:", collections.Counter(r["maskStatus"] for r in rows))
    print("\n== defs whose primary texture set is not exact ==")
    for r in rows:
        if r["bodyStatus"] in ("missing", "case-only", "partial", "double-ext"):
            print(f"  {r['bodyStatus']:10s} {str(r['def']):34s} {str(r['gc']):20s} {r['texPath']}  {r['src']}")
    print("\n== defs whose uiIconPath does not exist exactly ==")
    for r in rows:
        if r["uiStatus"] in ("missing", "case-only", "double-ext"):
            print(f"  {r['uiStatus']:10s} {str(r['def']):34s} {r['uiIconPath']}  {r['src']}")
    print("\n== explicit maskPath not exact ==")
    for r in rows:
        if r["maskStatus"] in ("missing", "case-only", "double-ext"):
            print(f"  {r['maskStatus']:10s} {str(r['def']):34s} {r['maskPath']}  {r['src']}")

if __name__ == "__main__":
    main()
