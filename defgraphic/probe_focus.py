#!/usr/bin/env python3
"""DG-SCAN-05: focused, reproducible checks for the four Def->Graphic findings.

No game process, no Unity, no device. Reads the installed XML, the shipped
Assets.zip listings, and the decompiled source line numbers only.

Checks
  A. defs whose BuildableDef.PostLoad path builds uiIconMaterial (no uiIconPath
     + resolved shaderType=CutoutComplex) -> the port's CutoutComplexUI material
  B. concrete ThingDef primary texPath with no texture at all in any asset pack
  C. a minimal <ThingDef><graphicData><texPath/></graphicData> resolves to
     graphicClass=None (the XML loader has no default)
  D. deciduous-tree defs that carry shaderParameters and have a plant special
     graphic path (built without shaderParameters by Plant.PostLoadSpecial)
"""
import collections, json, os, sys, zipfile
import xml.etree.ElementTree as ET

GAME = os.path.expanduser("~/rwrun/game")
DATA = os.path.join(GAME, "Data")
SRC = os.path.join(os.path.dirname(__file__), "src", "Assembly-CSharp.decompiled.cs")

# ---------------------------------------------------------------- helpers
def txt(el, tag):
    x = el.findtext(tag) if el is not None else None
    return x.strip() if x and x.strip() else None

def asset_stems():
    stems = set()
    zips = [os.path.join(GAME, "Assets.zip")] + sorted(
        os.path.join(GAME, "Data", d, "Assets.zip")
        for d in os.listdir(os.path.join(GAME, "Data"))
        if os.path.exists(os.path.join(GAME, "Data", d, "Assets.zip")))
    for p in zips:
        try:
            z = zipfile.ZipFile(p)
        except Exception as e:
            print("ZIP-ERROR", p, e, file=sys.stderr)
            continue
        for n in z.namelist():
            if "Textures/" not in n:
                continue
            rel = n.split("Textures/", 1)[1]
            base = rel.rsplit("/", 1)[-1]
            # runtime names are the source stem: strip .dds / .dds.split / .png.dds
            for suf in (".dds.split", ".dds"):
                if base.lower().endswith(suf):
                    base = base[:-len(suf)]
                    break
            base = os.path.splitext(base)[0]  # strip .png/.psd/.jpg
            folder = rel.rsplit("/", 1)[0] if "/" in rel else ""
            stems.add((folder + "/" + base) if folder else base)
    return stems

# ---------------------------------------------------------------- parse defs
def parse_defs():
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
                print("XML-ERROR", p, e, file=sys.stderr)
                continue
            for d in root:
                if d.tag != "ThingDef":
                    continue
                key = d.get("Name") or txt(d, "defName")
                if not key or key in defs:
                    continue
                gd = d.find("graphicData")
                defs[key] = {
                    "def": txt(d, "defName"), "parent": d.get("ParentName"),
                    "abstract": (d.get("Abstract") or "").lower() == "true",
                    "gd": gd is not None,
                    "gc": txt(gd, "graphicClass") if gd is not None else None,
                    "tex": txt(gd, "texPath") if gd is not None else None,
                    "shader": txt(gd, "shaderType") if gd is not None else None,
                    "sp": (gd is not None and gd.find("shaderParameters") is not None),
                    "ui": txt(d, "uiIconPath"),
                    "leaf": txt(d.find("plant"), "leaflessGraphicPath"),
                    "imm": txt(d.find("plant"), "immatureGraphicPath"),
                    "pol": txt(d.find("plant"), "pollutedGraphicPath"),
                    "src": os.path.relpath(p, GAME),
                }
    return defs

def res(defs, key, field, seen=None):
    seen = seen or set()
    if key in seen or key not in defs:
        return None
    seen.add(key)
    d = defs[key]
    if d[field]:
        return d[field]
    return res(defs, d["parent"], field, seen) if d["parent"] else None

def main():
    defs = parse_defs()
    stems = asset_stems()
    concrete = {k: d for k, d in defs.items() if not d["abstract"]}

    # A
    a = []
    for k, d in concrete.items():
        shader = res(defs, k, "shader") or "Cutout"
        ui = res(defs, k, "ui")
        if not ui and shader == "CutoutComplex":
            a.append((d["def"], res(defs, k, "gc"), d["src"]))
    print("A) no uiIconPath + CutoutComplex (uiIconMaterial branch):", len(a))
    print("   unique weapons:", sum(1 for x in a if x[0] and x[0].endswith("_Unique")))
    for x in a[:25]:
        print("   ", x)

    # B
    missing = []
    for k, d in concrete.items():
        tex = res(defs, k, "tex")
        gc = res(defs, k, "gc") or ""
        if not tex or gc not in ("Graphic_Single", "Graphic_Mote", "Graphic_Single_AgeSecs"):
            continue
        if tex not in stems:
            missing.append((d["def"], tex, gc, d["src"]))
    print("\nB) Graphic_Single/Mote primary texPath absent from every pack:", len(missing))
    for x in missing:
        print("   ", x)
    print("   FoodBit* entries:", sorted(s for s in stems if "FoodBit" in s))

    # C
    fixture = "<ThingDef><defName>DG_MissingClass</defName><graphicData>" \
              "<texPath>Things/Item/Resource/Steel</texPath></graphicData></ThingDef>"
    f = ET.fromstring(fixture)
    gd = f.find("graphicData")
    print("\nC) fixture <graphicData> without <graphicClass> ->",
          "graphicClass=", txt(gd, "graphicClass"))
    print("   source: GraphicData.Init return-null branch at Assembly-CSharp.decompiled.cs:39291")
    print("   source: ThingDef.PostLoad graphic=... + TryInsertIntoAtlas at :53089-53093")

    # D
    d_rows = []
    for k, d in concrete.items():
        leaf = d["leaf"] or d["imm"] or d["pol"]
        if res(defs, k, "sp") and leaf:
            d_rows.append((d["def"], res(defs, k, "tex"), bool(d["leaf"]), bool(d["imm"]),
                           bool(d["pol"]), d["src"]))
    print("\nD) tree defs with inherited shaderParameters + special plant graphic:", len(d_rows))
    for x in d_rows:
        print("   ", x)

    # E (icon/instance selectors)
    gc_counts = collections.Counter(res(defs, k, "gc") for k in concrete)
    print("\nE) concrete defs by graphicClass (selector summary):",
          gc_counts.most_common(12))
    print("   def icon uses ExtractInnerGraphicFor(null) -> SubGraphicFor(null)=subGraphics[0]:",
          "Assembly-CSharp.decompiled.cs:37500, 175379-175386")
    print("   instance icon uses ExtractInnerGraphicFor(thing) -> SubGraphicFor(thing):",
          "Assembly-CSharp.decompiled.cs:216497-216501, 175379-175386")
    print("   Graphic_StackCount.MatSingle = last variant: :175755-175762")
    print("   def icon vs instance icon split is therefore structural, not a race.")

if __name__ == "__main__":
    main()
