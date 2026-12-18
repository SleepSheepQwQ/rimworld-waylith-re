using System;
using RimWorld;
using UnityEngine;
using System.Reflection;
using Verse;

/// <summary>
/// 0.0.47 made several game internals private/family (Graphic_Collection.subGraphics,
/// Graphic_RandomRotated.subGraphic, MapDrawer.SectionCount/sections, CompUniqueWeapon.color/traits).
/// The diagnostic harness reads them via reflection so it keeps compiling across versions.
/// </summary>
internal static class GG
{
    static object Get(object o, string name)
    {
        if (o == null) return null;
        var t = o.GetType();
        var f = t.GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
        if (f != null) return f.GetValue(o);
        var p = t.GetProperty(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
        if (p != null && p.GetIndexParameters().Length == 0) return p.GetValue(o);
        var m = t.GetMethod("get_" + name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
        if (m != null) return m.Invoke(o, null);
        return null;
    }

    static void Set(object o, string name, object v)
    {
        if (o == null) return;
        var t = o.GetType();
        var f = t.GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
        if (f != null) { f.SetValue(o, v); return; }
        var p = t.GetProperty(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
        if (p != null && p.GetIndexParameters().Length == 0 && p.CanWrite) { p.SetValue(o, v); return; }
        var s = t.GetMethod("set_" + name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
        if (s != null) { s.Invoke(o, new[] { v }); return; }
    }

    public static Graphic[] SubGraphics(Graphic_Collection c) => (Graphic[])Get(c, "subGraphics");
    public static Graphic SubGraphic(Graphic_RandomRotated r) => (Graphic)Get(r, "subGraphic");
    public static Vector3 SectionCount(MapDrawer d) => (Vector3)Get(d, "SectionCount");
    public static Section[,] Sections(MapDrawer d) => (Section[,])Get(d, "sections");
    public static void SetSections(MapDrawer d, Section[,] v) => Set(d, "sections", v);
    public static object color(CompUniqueWeapon c) => Get(c, "color");
    public static string ColorDefName(CompUniqueWeapon c) { var o = Get(c, "color"); return o == null ? "" : o.GetType().GetProperty("defName", BindingFlags.Instance|BindingFlags.Public|BindingFlags.NonPublic)?.GetValue(o) as string ?? ""; }
    public static List<Trait> traits(CompUniqueWeapon c) => (List<Trait>)Get(c, "traits");
    public static void SetColor(CompUniqueWeapon c, object v) => Set(c, "color", v);
}
