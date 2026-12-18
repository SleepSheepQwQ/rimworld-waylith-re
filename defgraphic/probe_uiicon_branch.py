#!/usr/bin/env python3
"""DG-SCAN-04: the def-level predicate that decides whether BuildableDef.PostLoad
will build a uiIconMaterial.

BuildableDef.PostLoad:
  if (!uiIconPath.NullOrEmpty()) uiIcon = ContentFinder.Get(uiIconPath);   // no material
  else ResolveIcon();                                                     // may build material

ResolveIcon builds uiIconMaterial when ShaderDatabase.TryGetUIShader(material.shader)
succeeds. In Core only CutoutComplex declares a uiShaderPath (CutoutComplexUI).
So: concrete ThingDef with no uiIconPath and resolved shaderType=CutoutComplex
=> uiIconMaterial = CutoutComplexUI material.
"""
import json, os, collections
import xml.etree.ElementTree as ET

GAME = os.path.expanduser("~/rwrun/game")
DATA = os.path.join(GAME, "Data")

def txt(el, tag):
    x = el.findtext(tag) if el is not None else None
    return x.strip() if x and x.strip() else None

def main():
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
            except Exception:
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
                    "own_gd": gd is not None,
                    "shader": txt(gd, "shaderType") if gd is not None else None,
                    "gc": txt(gd, "graphicClass") if gd is not None else None,
                    "ui": txt(d, "uiIconPath"),
                    "src": os.path.relpath(p, GAME),
                }

    def res(key, field, seen=None):
        seen = seen or set()
        if key in seen or key not in defs:
            return None
        seen.add(key)
        d = defs[key]
        if d[field]:
            return d[field]
        return res(d["parent"], field, seen) if d["parent"] else None

    rows = []
    for key, d in defs.items():
        if d["abstract"]:
            continue
        shader = res(key, "shader") or "Cutout"
        ui = res(key, "ui")
        gc = res(key, "gc")
        rows.append({"def": d["def"], "key": key, "gc": gc, "shader": shader,
                     "uiIconPath": ui, "src": d["src"],
                     "postload_branch": "uiIconPath" if ui else "ResolveIcon",
                     "ui_material": (not ui and shader == "CutoutComplex")})
    json.dump(rows, open(os.path.join(os.path.dirname(__file__), "out", "scan4.json"), "w"),
              ensure_ascii=False, indent=1)

    print("concrete ThingDefs:", len(rows))
    print("PostLoad branch:", collections.Counter(r["postload_branch"] for r in rows))
    at_risk = [r for r in rows if r["ui_material"]]
    print("uiIconPath branch (direct texture, no material):", sum(1 for r in rows if r["uiIconPath"]))
    print("ResolveIcon branch:", sum(1 for r in rows if not r["uiIconPath"]))
    print("ResolveIcon + CutoutComplex => uiIconMaterial set:", len(at_risk))
    print("  by source top:", collections.Counter(r["src"].split("/")[1] for r in at_risk).most_common())
    print("\nfirst 60 at-risk defs:")
    for r in at_risk[:60]:
        print(f"  {str(r['def']):34s} {r['src']}")
    print("\nuiIconPath defs:")
    for r in rows:
        if r["uiIconPath"]:
            print(f"  {str(r['def']):34s} {r['uiIconPath']}")

if __name__ == "__main__":
    main()
