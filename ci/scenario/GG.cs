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
    public static bool SectionCounts(MapDrawer d, out int sx, out int sz)
    {
        sx = 0;
        sz = 0;
        object v = Get(d, "SectionCount");
        if (v == null) return false;
        if (v is int n)
        {
            sx = n;
            sz = n;
            return true;
        }
        if (TryInt(v, "x", out sx) && TryInt(v, "z", out sz)) return true;
        if (TryInt(v, "x", out sx) && TryInt(v, "y", out sz)) return true;
        if (TryInt(v, "Width", out sx) && TryInt(v, "Height", out sz)) return true;
        return false;
    }

    private static bool TryInt(object o, string name, out int v)
    {
        v = 0;
        if (o == null) return false;
        try
        {
            Type t = o.GetType();
            FieldInfo f = t.GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
            if (f != null)
            {
                object raw = f.GetValue(f.IsStatic ? null : o);
                if (raw != null) { v = Convert.ToInt32(raw); return true; }
            }

            PropertyInfo p = t.GetProperty(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
            if (p != null && p.GetIndexParameters().Length == 0)
            {
                MethodInfo getter = p.GetGetMethod(true);
                object raw = p.GetValue(getter != null && getter.IsStatic ? null : o, null);
                if (raw != null) { v = Convert.ToInt32(raw); return true; }
            }
        }
        catch { }
        return false;
    }

    public static Section[,] Sections(MapDrawer d) => (Section[,])Get(d, "sections");
    public static void SetSections(MapDrawer d, Section[,] v) => Set(d, "sections", v);
    public static object color(CompUniqueWeapon c) => Get(c, "color");
    public static string ColorDefName(CompUniqueWeapon c) { var o = Get(c, "color"); return o == null ? "" : o.GetType().GetProperty("defName", BindingFlags.Instance|BindingFlags.Public|BindingFlags.NonPublic)?.GetValue(o) as string ?? ""; }
    public static int TraitCount(CompUniqueWeapon c)
    {
        object traits = Get(c, "traits");
        if (traits == null) return 0;
        if (traits is System.Collections.ICollection collection) return collection.Count;
        if (traits is System.Collections.IEnumerable sequence)
        {
            int count = 0;
            foreach (object _ in sequence) count++;
            return count;
        }
        return 0;
    }
    public static void SetColor(CompUniqueWeapon c, object v) => Set(c, "color", v);
}
