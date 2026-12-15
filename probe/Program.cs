using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection.Metadata;
using System.Reflection.Metadata.Ecma335;
using System.Reflection.PortableExecutable;

namespace AtlasProbe
{
    sealed class Mod
    {
        public string FileName;
        public PEReader Pe;
        public MetadataReader Md;
        public string Name;

        public static Mod Load(string path)
        {
            var pe = new PEReader(System.IO.File.OpenRead(path));
            var md = pe.GetMetadataReader();
            return new Mod { FileName = Path.GetFileName(path), Pe = pe, Md = md, Name = md.GetString(md.GetAssemblyDefinition().Name) };
        }

        public string TypeName(TypeDefinitionHandle h)
        {
            var td = Md.GetTypeDefinition(h);
            string ns = Md.GetString(td.Namespace);
            string n = Md.GetString(td.Name);
            string full = string.IsNullOrEmpty(ns) ? n : ns + "." + n;
            var decl = td.GetDeclaringType();
            if (!decl.IsNil) full = TypeName(decl) + "/" + n;
            return full;
        }

        public string TypeRefName(TypeReferenceHandle h)
        {
            var tr = Md.GetTypeReference(h);
            string ns = Md.GetString(tr.Namespace);
            string n = Md.GetString(tr.Name);
            return string.IsNullOrEmpty(ns) ? n : ns + "." + n;
        }

        public string Describe(EntityHandle h)
        {
            if (h.IsNil) return "?";
            switch (h.Kind)
            {
                case HandleKind.MemberReference:
                {
                    var mr = Md.GetMemberReference((MemberReferenceHandle)h);
                    return Describe(mr.Parent) + "::" + Md.GetString(mr.Name);
                }
                case HandleKind.MethodDefinition:
                {
                    var m = Md.GetMethodDefinition((MethodDefinitionHandle)h);
                    return TypeName(m.GetDeclaringType()) + "::" + Md.GetString(m.Name);
                }
                case HandleKind.FieldDefinition:
                {
                    var f = Md.GetFieldDefinition((FieldDefinitionHandle)h);
                    return TypeName(f.GetDeclaringType()) + "::" + Md.GetString(f.Name);
                }
                case HandleKind.TypeReference: return TypeRefName((TypeReferenceHandle)h);
                case HandleKind.TypeDefinition: return TypeName((TypeDefinitionHandle)h);
                case HandleKind.TypeSpecification: return "typespec";
                case HandleKind.MethodSpecification:
                {
                    var ms = Md.GetMethodSpecification((MethodSpecificationHandle)h);
                    return Describe(ms.Method) + "<>";
                }
                default: return h.Kind.ToString();
            }
        }
    }

    sealed class Sig : ISignatureTypeProvider<string, object>
    {
        public string GetArrayType(string elementType, ArrayShape shape) => elementType + "[]";
        public string GetByReferenceType(string elementType) => elementType + "&";
        public string GetFunctionPointerType(MethodSignature<string> signature) => "fnptr";
        public string GetGenericInstantiation(string genericType, System.Collections.Immutable.ImmutableArray<string> typeArguments) => genericType + "<" + string.Join(",", typeArguments) + ">";
        public string GetGenericMethodParameter(object genericContext, int index) => "!!" + index;
        public string GetGenericTypeParameter(object genericContext, int index) => "!" + index;
        public string GetModifiedType(string modifier, string unmodifiedType, bool isRequired) => unmodifiedType;
        public string GetPinnedType(string elementType) => elementType;
        public string GetPointerType(string elementType) => elementType + "*";
        public string GetPrimitiveType(PrimitiveTypeCode typeCode) => typeCode.ToString();
        public string GetSZArrayType(string elementType) => elementType + "[]";
        public string GetTypeFromDefinition(MetadataReader reader, TypeDefinitionHandle handle, byte rawTypeKind)
        {
            var td = reader.GetTypeDefinition(handle);
            string ns = reader.GetString(td.Namespace), n = reader.GetString(td.Name);
            return string.IsNullOrEmpty(ns) ? n : ns + "." + n;
        }
        public string GetTypeFromReference(MetadataReader reader, TypeReferenceHandle handle, byte rawTypeKind)
        {
            var tr = reader.GetTypeReference(handle);
            string ns = reader.GetString(tr.Namespace), n = reader.GetString(tr.Name);
            return string.IsNullOrEmpty(ns) ? n : ns + "." + n;
        }
        public string GetTypeFromSpecification(MetadataReader reader, object genericContext, TypeSpecificationHandle handle, byte rawTypeKind) => "typespec";
    }

    static class Program
    {
        static readonly Sig S = new Sig();
        static List<Mod> Mods = new List<Mod>();

        static string DllDir(string start)
        {
            string d = start;
            for (int i = 0; i < 8 && !string.IsNullOrEmpty(d); i++)
            {
                string c = Path.Combine(d, "dlls");
                if (File.Exists(Path.Combine(c, "Assembly-CSharp.dll"))) return c;
                d = Path.GetDirectoryName(d);
            }
            return null;
        }

        static IEnumerable<Mod> All() => Mods;

        static void Main(string[] args)
        {
            string dir = args.FirstOrDefault(a => !a.StartsWith("--"));
            dir = dir != null && Directory.Exists(dir) ? dir : DllDir(Directory.GetCurrentDirectory());
            foreach (var f in Directory.GetFiles(dir, "*.dll").OrderBy(x => x))
            {
                try { Mods.Add(Mod.Load(f)); } catch { }
            }
            string cmd = args.Length > 1 ? args[1] : "scan";
            string arg = args.Length > 2 ? args[2] : null;
            if (cmd == "find") CmdFind(arg);
            else if (cmd == "xref") CmdXref(arg);
            else if (cmd == "dump") CmdDump(arg, args.Length > 3 && args[3] == "--il");
            else CmdScan();
        }

        static void CmdFind(string needle)
        {
            foreach (var m in All())
            {
                foreach (var th in m.Md.TypeDefinitions)
                {
                    string full = m.TypeName(th);
                    if (full.IndexOf(needle, StringComparison.OrdinalIgnoreCase) < 0) continue;
                    var td = m.Md.GetTypeDefinition(th);
                    int mc = td.GetMethods().Count, fc = td.GetFields().Count;
                    string bt = td.BaseType.IsNil ? "" : " : " + m.Describe(td.BaseType);
                    Console.WriteLine($"{m.Name,-20} {full}{bt}  [{mc}m {fc}f]");
                }
            }
        }

        static void CmdXref(string needle)
        {
            foreach (var m in All())
            {
                foreach (var th in m.Md.TypeDefinitions)
                {
                    string tn = m.TypeName(th);
                    var td = m.Md.GetTypeDefinition(th);
                    foreach (var mh in td.GetMethods())
                    {
                        var md = m.Md.GetMethodDefinition(mh);
                        if (md.RelativeVirtualAddress == 0) continue;
                        MethodBodyBlock body = null;
                        try { body = m.Pe.GetMethodBody(md.RelativeVirtualAddress); } catch { continue; }
                        var hits = Il.Calls(m, body.GetILBytes()).Where(l => l.IndexOf(needle, StringComparison.OrdinalIgnoreCase) >= 0).ToList();
                        foreach (var h in hits)
                            Console.WriteLine($"{m.Name,-16} {tn}::{m.Md.GetString(md.Name)}  <- {h.Substring(h.IndexOf(':') + 2)}");
                    }
                }
            }
        }

        static void CmdScan()
        {
            Console.WriteLine("== types with Atlas/Evict/Resident ==");
            foreach (var m in All())
                foreach (var th in m.Md.TypeDefinitions)
                {
                    string full = m.TypeName(th);
                    if (full.IndexOf("Atlas", StringComparison.OrdinalIgnoreCase) < 0 &&
                        full.IndexOf("Evict", StringComparison.OrdinalIgnoreCase) < 0 &&
                        full.IndexOf("Resident", StringComparison.OrdinalIgnoreCase) < 0) continue;
                    var td = m.Md.GetTypeDefinition(th);
                    Console.WriteLine($"{m.Name,-18} {full}  [{td.GetMethods().Count}m {td.GetFields().Count}f]");
                }
        }

        static void CmdDump(string full, bool il)
        {
            foreach (var m in All())
            {
                foreach (var th in m.Md.TypeDefinitions)
                {
                    if (!string.Equals(m.TypeName(th), full, StringComparison.Ordinal)) continue;
                    var td = m.Md.GetTypeDefinition(th);
                    Console.WriteLine($"### {full}  in {m.Name}  base={(td.BaseType.IsNil ? "-" : m.Describe(td.BaseType))}");
                    foreach (var fh in td.GetFields())
                    {
                        var f = m.Md.GetFieldDefinition(fh);
                        Console.WriteLine($"  field {m.Md.GetString(f.Name)} : {f.DecodeSignature(S, null)}  static={f.Attributes.HasFlag(System.Reflection.FieldAttributes.Static)}");
                    }
                    foreach (var ph in td.GetProperties())
                    {
                        var p = m.Md.GetPropertyDefinition(ph);
                        Console.WriteLine($"  prop {m.Md.GetString(p.Name)} : {p.DecodeSignature(S, null).ReturnType}");
                    }
                    foreach (var mh in td.GetMethods())
                    {
                        var md = m.Md.GetMethodDefinition(mh);
                        var sig = md.DecodeSignature(S, null);
                        string args2 = string.Join(", ", sig.ParameterTypes);
                        Console.WriteLine($"  method {m.Md.GetString(md.Name)}({args2}) : {sig.ReturnType}  {md.Attributes}");
                        if (!il) continue;
                        if (md.RelativeVirtualAddress == 0) { Console.WriteLine("    (no body)"); continue; }
                        MethodBodyBlock body = null;
                        try { body = m.Pe.GetMethodBody(md.RelativeVirtualAddress); } catch (Exception ex) { Console.WriteLine("    (body error: " + ex.GetType().Name + ")"); continue; }
                        foreach (var line in Il.Calls(m, body.GetILBytes()).ToList())
                            Console.WriteLine("      " + line);
                    }
                }
            }
        }
    }

    static class Il
    {
        static int Len(byte op)
        {
            switch (op)
            {
                case 0x00: case 0x01: return 0;
                case 0x02: case 0x03: case 0x04: case 0x05: return 0;
                case 0x06: case 0x07: case 0x08: case 0x09: return 0;
                case 0x0A: case 0x0B: case 0x0C: case 0x0D: return 0;
                case 0x0E: case 0x0F: case 0x10: case 0x11: case 0x12: case 0x13: return 1;
                case 0x14: case 0x15: return 0;
                case 0x16: case 0x17: case 0x18: case 0x19: case 0x1A: case 0x1B: case 0x1C: case 0x1D: case 0x1E: return 0;
                case 0x1F: return 1;
                case 0x20: return 4;
                case 0x21: return 8;
                case 0x22: return 4;
                case 0x23: return 8;
                case 0x25: case 0x26: return 0;
                case 0x27: return 4;
                case 0x28: return 4;
                case 0x29: return 4;
                case 0x2A: return 0;
                case 0x2B: case 0x2C: case 0x2D: return 1;
                case 0x2E: case 0x2F: case 0x30: case 0x31: case 0x32: case 0x33: case 0x34: case 0x35: case 0x36: case 0x37: return 1;
                case 0x38: case 0x39: case 0x3A: return 4;
                case 0x3B: case 0x3C: case 0x3D: case 0x3E: case 0x3F: case 0x40: case 0x41: case 0x42: case 0x43: case 0x44: return 4;
                case 0x45: return -1;
                case 0x46: case 0x47: case 0x48: case 0x49: case 0x4A: case 0x4B: case 0x4C: case 0x4D: case 0x4E: case 0x4F: case 0x50: return 0;
                case 0x51: case 0x52: case 0x53: case 0x54: case 0x55: case 0x56: case 0x57: return 0;
                case 0x58: case 0x59: case 0x5A: case 0x5B: case 0x5C: case 0x5D: case 0x5E: case 0x5F: return 0;
                case 0x60: case 0x61: case 0x62: case 0x63: case 0x64: case 0x65: case 0x66: return 0;
                case 0x67: case 0x68: case 0x69: case 0x6A: case 0x6B: case 0x6C: case 0x6D: case 0x6E: return 0;
                case 0x6F: return 4;
                case 0x70: return 4;
                case 0x71: return 4;
                case 0x72: return 4;
                case 0x73: return 4;
                case 0x74: return 4;
                case 0x75: return 4;
                case 0x76: return 0;
                case 0x79: return 4;
                case 0x7A: return 0;
                case 0x7B: case 0x7C: case 0x7D: case 0x7E: case 0x7F: case 0x80: case 0x81: return 4;
                case 0x82: case 0x83: case 0x84: case 0x85: case 0x86: case 0x87: case 0x88: case 0x89: case 0x8A: case 0x8B: return 0;
                case 0x8C: return 4;
                case 0x8D: return 4;
                case 0x8E: return 0;
                case 0x8F: return 4;
                case 0x90: case 0x91: case 0x92: case 0x93: case 0x94: case 0x95: case 0x96: case 0x97: case 0x98: case 0x99: case 0x9A: return 0;
                case 0x9B: case 0x9C: case 0x9D: case 0x9E: case 0x9F: case 0xA0: case 0xA1: case 0xA2: return 0;
                case 0xA3: return 4;
                case 0xA4: return 4;
                case 0xA5: return 4;
                case 0xB3: case 0xB4: case 0xB5: case 0xB6: case 0xB7: case 0xB8: case 0xB9: case 0xBA: return 0;
                case 0xC2: return 4;
                case 0xC3: return 0;
                case 0xC6: return 4;
                case 0xD0: return 4;
                case 0xD1: case 0xD2: case 0xD3: case 0xD4: case 0xD5: case 0xD6: case 0xD7: case 0xD8: case 0xD9: case 0xDA: case 0xDB: return 0;
                case 0xDC: return 0;
                case 0xDD: return 4;
                case 0xDE: return 1;
                case 0xDF: return 0;
                case 0xE0: return 0;
                default: return -2;
            }
        }


        static string Name(byte op)
        {
            if (op == 0x00) return "nop";
            if (op == 0x01) return "break";
            if (op >= 0x02 && op <= 0x05) return "ldarg." + (op - 0x02);
            if (op >= 0x06 && op <= 0x09) return "ldloc." + (op - 0x06);
            if (op >= 0x0A && op <= 0x0D) return "stloc." + (op - 0x0A);
            if (op >= 0x16 && op <= 0x1E) return "ldc.i4." + (op - 0x16);
            switch (op)
            {
                case 0x0E: return "ldarg.s"; case 0x0F: return "ldarga.s"; case 0x10: return "starg.s";
                case 0x11: return "ldloc.s"; case 0x12: return "ldloca.s"; case 0x13: return "stloc.s";
                case 0x14: return "ldnull"; case 0x15: return "ldc.i4.m1"; case 0x1F: return "ldc.i4.s";
                case 0x20: return "ldc.i4"; case 0x21: return "ldc.i8"; case 0x25: return "dup"; case 0x26: return "pop";
                case 0x28: return "call"; case 0x29: return "calli"; case 0x2A: return "ret";
                case 0x2B: return "br.s"; case 0x2C: return "brfalse.s"; case 0x2D: return "brtrue.s";
                case 0x38: return "br"; case 0x39: return "brfalse"; case 0x3A: return "brtrue";
                case 0x6F: return "callvirt"; case 0x72: return "ldstr"; case 0x73: return "newobj";
                case 0x74: return "castclass"; case 0x75: return "isinst"; case 0x7B: return "ldfld";
                case 0x7C: return "ldflda"; case 0x7D: return "stfld"; case 0x7E: return "ldsfld";
                case 0x7F: return "ldsflda"; case 0x80: return "stsfld"; case 0x8C: return "box";
                case 0x8D: return "newarr"; case 0x8E: return "ldlen"; case 0xD0: return "ldtoken";
                default: return null;
            }
        }
        public static IEnumerable<string> Calls(Mod m, byte[] il)
        {
            int i = 0;
            while (i < il.Length)
            {
                byte op = il[i];
                int start = i;
                if (op == 0xFE)
                {
                    byte op2 = il[i + 1];
                    int l2;
                    switch (op2)
                    {
                        case 0x06: case 0x07: case 0x15: case 0x16: l2 = 4; break;
                        case 0x09: case 0x0A: case 0x0B: case 0x0C: case 0x0D: case 0x0E: l2 = 2; break;
                        case 0x12: case 0x19: l2 = 1; break;
                        default: l2 = 0; break;
                    }
                    if (op2 != 0x06 && op2 != 0x07)
                    {
                        string nm2 = op2 == 0x01 ? "ceq" : op2 == 0x02 ? "cgt" : op2 == 0x03 ? "cgt.un" : op2 == 0x04 ? "clt" : op2 == 0x05 ? "clt.un" : op2 == 0x15 ? "initobj" : op2 == 0x16 ? "constrained." : op2 == 0x1C ? "sizeof" : "fe_" + op2.ToString("x2");
                        string o2 = l2 == 4 ? " " + BitConverter.ToInt32(il, i + 2) : l2 == 2 ? " " + BitConverter.ToInt16(il, i + 2) : l2 == 1 ? " " + (sbyte)il[i + 2] : "";
                        yield return $"IL_{start:x4}: {nm2}{o2}";
                    }
                    if (op2 == 0x06 || op2 == 0x07)
                    {
                        int tok = BitConverter.ToInt32(il, i + 2);
                        yield return $"IL_{start:x4}: {(op2 == 0x06 ? "ldftn" : "ldvirtftn")} {m.Describe(MetadataTokens.EntityHandle(tok))}";
                    }
                    i += 2 + l2;
                    continue;
                }
                int len = Len(op);
                if (len == -1) // switch
                {
                    int n = BitConverter.ToInt32(il, i + 1);
                    i += 5 + 4 * n;
                    continue;
                }
                if (len < 0) yield break;
                if (op == 0x72)
                {
                    int stok = BitConverter.ToInt32(il, i + 1);
                    string lit = null;
                    try { lit = m.Md.GetUserString(MetadataTokens.UserStringHandle(stok & 0xFFFFFF)); } catch { }
                    yield return $"IL_{start:x4}: ldstr \"{lit}\"";
                }
                if (op == 0xD0) { i += 5; continue; }
                if (op != 0x28 && op != 0x6F && op != 0x72 && op != 0x73 && op != 0x7B && op != 0x7E)
                {
                    string nm = Name(op);
                    if (nm == null) nm = "op_" + op.ToString("x2");
                    string operand = "";
                    if (len == 1) operand = " " + (sbyte)il[i + 1];
                    else if (len == 2) operand = " " + BitConverter.ToInt16(il, i + 1);
                    else if (len == 4) operand = " " + BitConverter.ToInt32(il, i + 1);
                    yield return $"IL_{start:x4}: {nm}{operand}";
                }
                if (op == 0x28 || op == 0x6F || op == 0x73 || op == 0x7B || op == 0x7E)
                {
                    int tok = BitConverter.ToInt32(il, i + 1);
                    string name = op == 0x28 ? "call" : op == 0x6F ? "callvirt" : op == 0x73 ? "newobj" : op == 0x7B ? "ldfld" : "ldsfld";
                    yield return $"IL_{start:x4}: {name} {m.Describe(MetadataTokens.EntityHandle(tok))}";
                }
                i += 1 + len;
            }
        }
    }
}
