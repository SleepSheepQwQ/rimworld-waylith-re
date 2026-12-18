// IL code: Assembly-CSharp
.class public auto ansi beforefieldinit Verse.ModMetaData
	extends [System.Runtime]System.Object
	implements Verse.Steam.WorkshopUploadable
{
	// Nested Types
	.class nested public auto ansi beforefieldinit ModMetaDataInternal
		extends [System.Runtime]System.Object
	{
		// Nested Types
		.class nested public auto ansi sealed serializable beforefieldinit '<>c'
			extends [System.Runtime]System.Object
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Fields
			.field public static initonly class Verse.ModMetaData/ModMetaDataInternal/'<>c' '<>9'
			.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> '<>9__29_0'
			.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> '<>9__29_1'
			.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> '<>9__29_2'

			// Methods
			.method public hidebysig specialname rtspecialname static 
				void .cctor () cil managed noinlining 
			{
				// Method begins at RVA 0xc2716
				// Header size: 1
				// Code size: 11 (0xb)
				.maxstack 8

				IL_0000: newobj instance void Verse.ModMetaData/ModMetaDataInternal/'<>c'::.ctor()
				IL_0005: stsfld class Verse.ModMetaData/ModMetaDataInternal/'<>c' Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9'
				IL_000a: ret
			} // end of method '<>c'::.cctor

			.method public hidebysig specialname rtspecialname 
				instance void .ctor () cil managed noinlining 
			{
				// Method begins at RVA 0x24d7
				// Header size: 1
				// Code size: 7 (0x7)
				.maxstack 8

				IL_0000: ldarg.0
				IL_0001: call instance void [System.Runtime]System.Object::.ctor()
				IL_0006: ret
			} // end of method '<>c'::.ctor

			.method public hidebysig 
				instance int32 '<TryParseSupportedVersions>b__29_0' (
					class [System.Runtime]System.Version v
				) cil managed noinlining 
			{
				// Method begins at RVA 0xc2722
				// Header size: 1
				// Code size: 14 (0xe)
				.maxstack 8

				IL_0000: ldarg.1
				IL_0001: call bool RimWorld.VersionControl::IsCompatible(class [System.Runtime]System.Version)
				IL_0006: brtrue.s IL_000b

				IL_0008: ldc.i4.s 100
				IL_000a: ret

				IL_000b: ldc.i4.s -100
				IL_000d: ret
			} // end of method '<>c'::'<TryParseSupportedVersions>b__29_0'

			.method public hidebysig 
				instance int32 '<TryParseSupportedVersions>b__29_1' (
					class [System.Runtime]System.Version v
				) cil managed noinlining 
			{
				// Method begins at RVA 0xc2731
				// Header size: 1
				// Code size: 7 (0x7)
				.maxstack 8

				IL_0000: ldarg.1
				IL_0001: callvirt instance int32 [System.Runtime]System.Version::get_Major()
				IL_0006: ret
			} // end of method '<>c'::'<TryParseSupportedVersions>b__29_1'

			.method public hidebysig 
				instance int32 '<TryParseSupportedVersions>b__29_2' (
					class [System.Runtime]System.Version v
				) cil managed noinlining 
			{
				// Method begins at RVA 0xc2739
				// Header size: 1
				// Code size: 7 (0x7)
				.maxstack 8

				IL_0000: ldarg.1
				IL_0001: callvirt instance int32 [System.Runtime]System.Version::get_Minor()
				IL_0006: ret
			} // end of method '<>c'::'<TryParseSupportedVersions>b__29_2'

		} // end of class <>c


		// Fields
		.field public string packageId
		.field public string name
		.field public string shortName
		.field public string author
		.field public class [System.Collections]System.Collections.Generic.List`1<string> authors
		.field public string modIconPath
		.field public string modVersion
		.field public string url
		.field public string description
		.field public uint32 steamAppId
		.field public class [System.Collections]System.Collections.Generic.List`1<string> supportedVersions
		.field public string targetVersion
		.custom instance void Verse.UnsavedAttribute::.ctor(bool) = (
			01 00 01 00 00
		)
		.field public class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> modDependencies
		.field public class [System.Collections]System.Collections.Generic.List`1<string> loadBefore
		.field public class [System.Collections]System.Collections.Generic.List`1<string> loadAfter
		.field public class [System.Collections]System.Collections.Generic.List`1<string> incompatibleWith
		.field public class [System.Collections]System.Collections.Generic.List`1<string> forceLoadBefore
		.field public class [System.Collections]System.Collections.Generic.List`1<string> forceLoadAfter
		.field public class Verse.ModMetaData/VersionedData`1<string> descriptionsByVersion
		.field public class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>> modDependenciesByVersion
		.field public class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>> loadBeforeByVersion
		.field public class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>> loadAfterByVersion
		.field public class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>> incompatibleWithByVersion
		.field public static initonly class [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex PackageIdFormatRegex
		.field public class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> '<SupportedVersions>k__BackingField'
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)

		// Methods
		.method public hidebysig specialname 
			instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> get_SupportedVersions () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0xc2014
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::'<SupportedVersions>k__BackingField'
			IL_0006: ret
		} // end of method ModMetaDataInternal::get_SupportedVersions

		.method public hidebysig specialname 
			instance void set_SupportedVersions (
				class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> 'value'
			) cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0xc201c
			// Header size: 1
			// Code size: 8 (0x8)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: stfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::'<SupportedVersions>k__BackingField'
			IL_0007: ret
		} // end of method ModMetaDataInternal::set_SupportedVersions

		.method public hidebysig 
			instance bool TryParseVersion (
				string str,
				[opt] bool logIssues
			) cil managed noinlining 
		{
			.param [2] = bool(true)
			// Method begins at RVA 0xc2028
			// Header size: 12
			// Code size: 238 (0xee)
			.maxstack 4
			.locals init (
				[0] class [System.Runtime]System.Version,
				[1] int32
			)

			IL_0000: ldarg.1
			IL_0001: ldloca.s 0
			IL_0003: call bool RimWorld.VersionControl::TryParseVersionString(string, class [System.Runtime]System.Version&)
			IL_0008: brtrue.s IL_0055

			IL_000a: ldarg.2
			IL_000b: brfalse.s IL_0053

			IL_000d: ldc.i4.7
			IL_000e: newarr [System.Runtime]System.String
			IL_0013: dup
			IL_0014: ldc.i4.0
			IL_0015: ldstr "Unable to parse version string on mod "
			IL_001a: stelem.ref
			IL_001b: dup
			IL_001c: ldc.i4.1
			IL_001d: ldarg.0
			IL_001e: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_0023: stelem.ref
			IL_0024: dup
			IL_0025: ldc.i4.2
			IL_0026: ldstr " from "
			IL_002b: stelem.ref
			IL_002c: dup
			IL_002d: ldc.i4.3
			IL_002e: ldarg.0
			IL_002f: ldfld string Verse.ModMetaData/ModMetaDataInternal::author
			IL_0034: stelem.ref
			IL_0035: dup
			IL_0036: ldc.i4.4
			IL_0037: ldstr " \""
			IL_003c: stelem.ref
			IL_003d: dup
			IL_003e: ldc.i4.5
			IL_003f: ldarg.1
			IL_0040: stelem.ref
			IL_0041: dup
			IL_0042: ldc.i4.6
			IL_0043: ldstr "\""
			IL_0048: stelem.ref
			IL_0049: call string [System.Runtime]System.String::Concat(string[])
			IL_004e: call void Verse.Log::Error(string)

			IL_0053: ldc.i4.0
			IL_0054: ret

			IL_0055: ldarg.0
			IL_0056: call instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::get_SupportedVersions()
			IL_005b: ldloc.0
			IL_005c: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version>::Add(!0)
			IL_0061: ldarg.1
			IL_0062: call bool RimWorld.VersionControl::IsWellFormattedVersionString(string)
			IL_0067: brtrue IL_00ec

			IL_006c: ldarg.2
			IL_006d: brfalse.s IL_00ea

			IL_006f: ldc.i4.s 11
			IL_0071: newarr [System.Runtime]System.String
			IL_0076: dup
			IL_0077: ldc.i4.0
			IL_0078: ldstr "Malformed (correct format is Major.Minor) version string on mod "
			IL_007d: stelem.ref
			IL_007e: dup
			IL_007f: ldc.i4.1
			IL_0080: ldarg.0
			IL_0081: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_0086: stelem.ref
			IL_0087: dup
			IL_0088: ldc.i4.2
			IL_0089: ldstr " from "
			IL_008e: stelem.ref
			IL_008f: dup
			IL_0090: ldc.i4.3
			IL_0091: ldarg.0
			IL_0092: ldfld string Verse.ModMetaData/ModMetaDataInternal::author
			IL_0097: stelem.ref
			IL_0098: dup
			IL_0099: ldc.i4.4
			IL_009a: ldstr " \""
			IL_009f: stelem.ref
			IL_00a0: dup
			IL_00a1: ldc.i4.5
			IL_00a2: ldarg.1
			IL_00a3: stelem.ref
			IL_00a4: dup
			IL_00a5: ldc.i4.6
			IL_00a6: ldstr "\" - parsed as \""
			IL_00ab: stelem.ref
			IL_00ac: dup
			IL_00ad: ldc.i4.7
			IL_00ae: ldloc.0
			IL_00af: callvirt instance int32 [System.Runtime]System.Version::get_Major()
			IL_00b4: stloc.1
			IL_00b5: ldloca.s 1
			IL_00b7: call instance string [System.Runtime]System.Int32::ToString()
			IL_00bc: stelem.ref
			IL_00bd: dup
			IL_00be: ldc.i4.8
			IL_00bf: ldstr "."
			IL_00c4: stelem.ref
			IL_00c5: dup
			IL_00c6: ldc.i4.s 9
			IL_00c8: ldloc.0
			IL_00c9: callvirt instance int32 [System.Runtime]System.Version::get_Minor()
			IL_00ce: stloc.1
			IL_00cf: ldloca.s 1
			IL_00d1: call instance string [System.Runtime]System.Int32::ToString()
			IL_00d6: stelem.ref
			IL_00d7: dup
			IL_00d8: ldc.i4.s 10
			IL_00da: ldstr "\""
			IL_00df: stelem.ref
			IL_00e0: call string [System.Runtime]System.String::Concat(string[])
			IL_00e5: call void Verse.Log::Warning(string)

			IL_00ea: ldc.i4.0
			IL_00eb: ret

			IL_00ec: ldc.i4.1
			IL_00ed: ret
		} // end of method ModMetaDataInternal::TryParseVersion

		.method public hidebysig 
			instance bool TryParseSupportedVersions (
				[opt] bool logIssues
			) cil managed noinlining 
		{
			.param [1] = bool(true)
			// Method begins at RVA 0xc2124
			// Header size: 12
			// Code size: 365 (0x16d)
			.maxstack 4
			.locals init (
				[0] bool,
				[1] int32
			)

			IL_0000: ldarg.0
			IL_0001: ldfld string Verse.ModMetaData/ModMetaDataInternal::targetVersion
			IL_0006: ldnull
			IL_0007: cgt.un
			IL_0009: ldarg.1
			IL_000a: and
			IL_000b: brfalse.s IL_0027

			IL_000d: ldstr "Mod "
			IL_0012: ldarg.0
			IL_0013: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_0018: ldstr ": targetVersion field is obsolete, use supportedVersions instead."
			IL_001d: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0022: call void Verse.Log::Warning(string)

			IL_0027: ldc.i4.0
			IL_0028: stloc.0
			IL_0029: ldarg.0
			IL_002a: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version>::.ctor()
			IL_002f: call instance void Verse.ModMetaData/ModMetaDataInternal::set_SupportedVersions(class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version>)
			IL_0034: ldarg.0
			IL_0035: ldfld string Verse.ModMetaData/ModMetaDataInternal::packageId
			IL_003a: callvirt instance string [System.Runtime]System.String::ToLower()
			IL_003f: ldstr "ludeon.rimworld"
			IL_0044: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_0049: brfalse.s IL_0060

			IL_004b: ldarg.0
			IL_004c: call instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::get_SupportedVersions()
			IL_0051: call class [System.Runtime]System.Version RimWorld.VersionControl::get_CurrentVersion()
			IL_0056: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version>::Add(!0)
			IL_005b: br IL_00e6

			IL_0060: ldarg.0
			IL_0061: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::supportedVersions
			IL_0066: brtrue.s IL_0089

			IL_0068: ldarg.1
			IL_0069: brfalse.s IL_0085

			IL_006b: ldstr "Mod "
			IL_0070: ldarg.0
			IL_0071: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_0076: ldstr " is missing supported versions list in About.xml! (example: <supportedVersions><li>1.0</li></supportedVersions>)"
			IL_007b: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0080: call void Verse.Log::Warning(string)

			IL_0085: ldc.i4.1
			IL_0086: stloc.0
			IL_0087: br.s IL_00e6

			IL_0089: ldarg.0
			IL_008a: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::supportedVersions
			IL_008f: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
			IL_0094: brtrue.s IL_00b7

			IL_0096: ldarg.1
			IL_0097: brfalse.s IL_00b3

			IL_0099: ldstr "Mod "
			IL_009e: ldarg.0
			IL_009f: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_00a4: ldstr ": <supportedVersions> in mod About.xml must specify at least one version."
			IL_00a9: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_00ae: call void Verse.Log::Error(string)

			IL_00b3: ldc.i4.1
			IL_00b4: stloc.0
			IL_00b5: br.s IL_00e6

			IL_00b7: ldc.i4.0
			IL_00b8: stloc.1
			IL_00b9: br.s IL_00d8
			// loop start (head: IL_00d8)
				IL_00bb: ldloc.0
				IL_00bc: ldarg.0
				IL_00bd: ldarg.0
				IL_00be: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::supportedVersions
				IL_00c3: ldloc.1
				IL_00c4: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
				IL_00c9: ldarg.1
				IL_00ca: call instance bool Verse.ModMetaData/ModMetaDataInternal::TryParseVersion(string, bool)
				IL_00cf: ldc.i4.0
				IL_00d0: ceq
				IL_00d2: or
				IL_00d3: stloc.0
				IL_00d4: ldloc.1
				IL_00d5: ldc.i4.1
				IL_00d6: add
				IL_00d7: stloc.1

				IL_00d8: ldloc.1
				IL_00d9: ldarg.0
				IL_00da: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::supportedVersions
				IL_00df: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
				IL_00e4: blt.s IL_00bb
			// end loop

			IL_00e6: ldarg.0
			IL_00e7: ldarg.0
			IL_00e8: call instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::get_SupportedVersions()
			IL_00ed: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9__29_0'
			IL_00f2: dup
			IL_00f3: brtrue.s IL_010c

			IL_00f5: pop
			IL_00f6: ldsfld class Verse.ModMetaData/ModMetaDataInternal/'<>c' Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9'
			IL_00fb: ldftn instance int32 Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<TryParseSupportedVersions>b__29_0'(class [System.Runtime]System.Version)
			IL_0101: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32>::.ctor(object, native int)
			IL_0106: dup
			IL_0107: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9__29_0'

			IL_010c: call class [System.Linq]System.Linq.IOrderedEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::OrderBy<class [System.Runtime]System.Version, int32>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
			IL_0111: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9__29_1'
			IL_0116: dup
			IL_0117: brtrue.s IL_0130

			IL_0119: pop
			IL_011a: ldsfld class Verse.ModMetaData/ModMetaDataInternal/'<>c' Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9'
			IL_011f: ldftn instance int32 Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<TryParseSupportedVersions>b__29_1'(class [System.Runtime]System.Version)
			IL_0125: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32>::.ctor(object, native int)
			IL_012a: dup
			IL_012b: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9__29_1'

			IL_0130: call class [System.Linq]System.Linq.IOrderedEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::ThenByDescending<class [System.Runtime]System.Version, int32>(class [System.Linq]System.Linq.IOrderedEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
			IL_0135: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9__29_2'
			IL_013a: dup
			IL_013b: brtrue.s IL_0154

			IL_013d: pop
			IL_013e: ldsfld class Verse.ModMetaData/ModMetaDataInternal/'<>c' Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9'
			IL_0143: ldftn instance int32 Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<TryParseSupportedVersions>b__29_2'(class [System.Runtime]System.Version)
			IL_0149: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32>::.ctor(object, native int)
			IL_014e: dup
			IL_014f: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Version, int32> Verse.ModMetaData/ModMetaDataInternal/'<>c'::'<>9__29_2'

			IL_0154: call class [System.Linq]System.Linq.IOrderedEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::ThenByDescending<class [System.Runtime]System.Version, int32>(class [System.Linq]System.Linq.IOrderedEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
			IL_0159: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Distinct<class [System.Runtime]System.Version>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
			IL_015e: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<class [System.Runtime]System.Version>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
			IL_0163: call instance void Verse.ModMetaData/ModMetaDataInternal::set_SupportedVersions(class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version>)
			IL_0168: ldloc.0
			IL_0169: ldc.i4.0
			IL_016a: ceq
			IL_016c: ret
		} // end of method ModMetaDataInternal::TryParseSupportedVersions

		.method public hidebysig 
			instance bool TryParsePackageId (
				bool isOfficial,
				[opt] bool logIssues
			) cil managed noinlining 
		{
			.param [2] = bool(true)
			// Method begins at RVA 0xc22a0
			// Header size: 12
			// Code size: 312 (0x138)
			.maxstack 5
			.locals init (
				[0] bool,
				[1] string,
				[2] int32
			)

			IL_0000: ldc.i4.0
			IL_0001: stloc.0
			IL_0002: ldarg.0
			IL_0003: ldfld string Verse.ModMetaData/ModMetaDataInternal::packageId
			IL_0008: call bool Verse.GenText::NullOrEmpty(string)
			IL_000d: brfalse IL_00a9

			IL_0012: ldstr "none"
			IL_0017: stloc.1
			IL_0018: ldarg.0
			IL_0019: ldfld string Verse.ModMetaData/ModMetaDataInternal::description
			IL_001e: call bool Verse.GenText::NullOrEmpty(string)
			IL_0023: brtrue.s IL_005c

			IL_0025: ldarg.0
			IL_0026: ldfld string Verse.ModMetaData/ModMetaDataInternal::description
			IL_002b: call int32 Verse.GenText::StableStringHash(string)
			IL_0030: stloc.2
			IL_0031: ldloca.s 2
			IL_0033: call instance string [System.Runtime]System.Int32::ToString()
			IL_0038: ldstr "-"
			IL_003d: ldstr ""
			IL_0042: callvirt instance string [System.Runtime]System.String::Replace(string, string)
			IL_0047: stloc.1
			IL_0048: ldloc.1
			IL_0049: ldc.i4.0
			IL_004a: ldc.i4.3
			IL_004b: ldloc.1
			IL_004c: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_0051: call int32 [System.Runtime]System.Math::Min(int32, int32)
			IL_0056: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)
			IL_005b: stloc.1

			IL_005c: ldarg.0
			IL_005d: ldarg.0
			IL_005e: ldarg.0
			IL_005f: ldfld string Verse.ModMetaData/ModMetaDataInternal::author
			IL_0064: ldloc.1
			IL_0065: call string [System.Runtime]System.String::Concat(string, string)
			IL_006a: call instance string Verse.ModMetaData/ModMetaDataInternal::ConvertToASCII(string)
			IL_006f: ldstr "."
			IL_0074: ldarg.0
			IL_0075: ldarg.0
			IL_0076: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_007b: call instance string Verse.ModMetaData/ModMetaDataInternal::ConvertToASCII(string)
			IL_0080: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0085: stfld string Verse.ModMetaData/ModMetaDataInternal::packageId
			IL_008a: ldarg.2
			IL_008b: brfalse.s IL_00a7

			IL_008d: ldstr "Mod "
			IL_0092: ldarg.0
			IL_0093: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_0098: ldstr " is missing packageId in About.xml! (example: <packageId>AuthorName.ModName.Specific</packageId>)"
			IL_009d: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_00a2: call void Verse.Log::Warning(string)

			IL_00a7: ldc.i4.1
			IL_00a8: stloc.0

			IL_00a9: ldsfld class [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex Verse.ModMetaData/ModMetaDataInternal::PackageIdFormatRegex
			IL_00ae: ldarg.0
			IL_00af: ldfld string Verse.ModMetaData/ModMetaDataInternal::packageId
			IL_00b4: callvirt instance bool [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex::IsMatch(string)
			IL_00b9: brtrue.s IL_00fa

			IL_00bb: ldarg.2
			IL_00bc: brfalse.s IL_00f8

			IL_00be: ldc.i4.5
			IL_00bf: newarr [System.Runtime]System.String
			IL_00c4: dup
			IL_00c5: ldc.i4.0
			IL_00c6: ldstr "Mod "
			IL_00cb: stelem.ref
			IL_00cc: dup
			IL_00cd: ldc.i4.1
			IL_00ce: ldarg.0
			IL_00cf: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_00d4: stelem.ref
			IL_00d5: dup
			IL_00d6: ldc.i4.2
			IL_00d7: ldstr " <packageId> ("
			IL_00dc: stelem.ref
			IL_00dd: dup
			IL_00de: ldc.i4.3
			IL_00df: ldarg.0
			IL_00e0: ldfld string Verse.ModMetaData/ModMetaDataInternal::packageId
			IL_00e5: stelem.ref
			IL_00e6: dup
			IL_00e7: ldc.i4.4
			IL_00e8: ldstr ") is not in valid format."
			IL_00ed: stelem.ref
			IL_00ee: call string [System.Runtime]System.String::Concat(string[])
			IL_00f3: call void Verse.Log::Warning(string)

			IL_00f8: ldc.i4.1
			IL_00f9: stloc.0

			IL_00fa: ldarg.1
			IL_00fb: brtrue.s IL_0133

			IL_00fd: ldarg.0
			IL_00fe: ldfld string Verse.ModMetaData/ModMetaDataInternal::packageId
			IL_0103: callvirt instance string [System.Runtime]System.String::ToLower()
			IL_0108: ldstr "ludeon"
			IL_010d: callvirt instance bool [System.Runtime]System.String::Contains(string)
			IL_0112: brfalse.s IL_0133

			IL_0114: ldarg.2
			IL_0115: brfalse.s IL_0131

			IL_0117: ldstr "Mod "
			IL_011c: ldarg.0
			IL_011d: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_0122: ldstr " <packageId> contains word \"Ludeon\", which is reserved for official content."
			IL_0127: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_012c: call void Verse.Log::Warning(string)

			IL_0131: ldc.i4.1
			IL_0132: stloc.0

			IL_0133: ldloc.0
			IL_0134: ldc.i4.0
			IL_0135: ceq
			IL_0137: ret
		} // end of method ModMetaDataInternal::TryParsePackageId

		.method public hidebysig 
			instance string ConvertToASCII (
				string part
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc23e4
			// Header size: 12
			// Code size: 76 (0x4c)
			.maxstack 2
			.locals init (
				[0] class [System.Runtime]System.Text.StringBuilder,
				[1] int32,
				[2] char
			)

			IL_0000: ldstr ""
			IL_0005: newobj instance void [System.Runtime]System.Text.StringBuilder::.ctor(string)
			IL_000a: stloc.0
			IL_000b: ldc.i4.0
			IL_000c: stloc.1
			IL_000d: br.s IL_003c
			// loop start (head: IL_003c)
				IL_000f: ldarg.1
				IL_0010: ldloc.1
				IL_0011: callvirt instance char [System.Runtime]System.String::get_Chars(int32)
				IL_0016: stloc.2
				IL_0017: ldloc.2
				IL_0018: call bool [System.Runtime]System.Char::IsLetterOrDigit(char)
				IL_001d: brfalse.s IL_0027

				IL_001f: ldloc.2
				IL_0020: ldc.i4 128
				IL_0025: blt.s IL_0030

				IL_0027: ldloc.2
				IL_0028: ldc.i4.s 25
				IL_002a: rem
				IL_002b: ldc.i4.s 65
				IL_002d: add
				IL_002e: conv.u2
				IL_002f: stloc.2

				IL_0030: ldloc.0
				IL_0031: ldloc.2
				IL_0032: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
				IL_0037: pop
				IL_0038: ldloc.1
				IL_0039: ldc.i4.1
				IL_003a: add
				IL_003b: stloc.1

				IL_003c: ldloc.1
				IL_003d: ldarg.1
				IL_003e: callvirt instance int32 [System.Runtime]System.String::get_Length()
				IL_0043: blt.s IL_000f
			// end loop

			IL_0045: ldloc.0
			IL_0046: callvirt instance string [System.Runtime]System.Object::ToString()
			IL_004b: ret
		} // end of method ModMetaDataInternal::ConvertToASCII

		.method public hidebysig 
			instance void ValidateDependencies (
				[opt] bool logIssues
			) cil managed noinlining 
		{
			.param [1] = bool(true)
			// Method begins at RVA 0xc243c
			// Header size: 12
			// Code size: 351 (0x15f)
			.maxstack 4
			.locals init (
				[0] int32,
				[1] bool,
				[2] class Verse.ModDependency
			)

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData/ModMetaDataInternal::modDependencies
			IL_0006: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::get_Count()
			IL_000b: ldc.i4.1
			IL_000c: sub
			IL_000d: stloc.0
			IL_000e: br IL_0157
			// loop start (head: IL_0157)
				IL_0013: ldc.i4.0
				IL_0014: stloc.1
				IL_0015: ldarg.0
				IL_0016: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData/ModMetaDataInternal::modDependencies
				IL_001b: ldloc.0
				IL_001c: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::get_Item(int32)
				IL_0021: stloc.2
				IL_0022: ldloc.2
				IL_0023: ldfld string Verse.ModRequirement::packageId
				IL_0028: call bool Verse.GenText::NullOrEmpty(string)
				IL_002d: brfalse.s IL_0050

				IL_002f: ldarg.1
				IL_0030: brfalse.s IL_004c

				IL_0032: ldstr "Mod "
				IL_0037: ldarg.0
				IL_0038: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
				IL_003d: ldstr " has a dependency with no <packageId> specified."
				IL_0042: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_0047: call void Verse.Log::Warning(string)

				IL_004c: ldc.i4.1
				IL_004d: stloc.1
				IL_004e: br.s IL_0087

				IL_0050: ldsfld class [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex Verse.ModMetaData/ModMetaDataInternal::PackageIdFormatRegex
				IL_0055: ldloc.2
				IL_0056: ldfld string Verse.ModRequirement::packageId
				IL_005b: callvirt instance bool [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex::IsMatch(string)
				IL_0060: brtrue.s IL_0087

				IL_0062: ldarg.1
				IL_0063: brfalse.s IL_0085

				IL_0065: ldstr "Mod "
				IL_006a: ldarg.0
				IL_006b: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
				IL_0070: ldstr " has a dependency with invalid <packageId>: "
				IL_0075: ldloc.2
				IL_0076: ldfld string Verse.ModRequirement::packageId
				IL_007b: call string [System.Runtime]System.String::Concat(string, string, string, string)
				IL_0080: call void Verse.Log::Warning(string)

				IL_0085: ldc.i4.1
				IL_0086: stloc.1

				IL_0087: ldloc.2
				IL_0088: ldfld string Verse.ModRequirement::displayName
				IL_008d: call bool Verse.GenText::NullOrEmpty(string)
				IL_0092: brfalse.s IL_00d3

				IL_0094: ldarg.1
				IL_0095: brfalse.s IL_00d1

				IL_0097: ldc.i4.5
				IL_0098: newarr [System.Runtime]System.String
				IL_009d: dup
				IL_009e: ldc.i4.0
				IL_009f: ldstr "Mod "
				IL_00a4: stelem.ref
				IL_00a5: dup
				IL_00a6: ldc.i4.1
				IL_00a7: ldarg.0
				IL_00a8: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
				IL_00ad: stelem.ref
				IL_00ae: dup
				IL_00af: ldc.i4.2
				IL_00b0: ldstr " has a dependency ("
				IL_00b5: stelem.ref
				IL_00b6: dup
				IL_00b7: ldc.i4.3
				IL_00b8: ldloc.2
				IL_00b9: ldfld string Verse.ModRequirement::packageId
				IL_00be: stelem.ref
				IL_00bf: dup
				IL_00c0: ldc.i4.4
				IL_00c1: ldstr ") with empty display name."
				IL_00c6: stelem.ref
				IL_00c7: call string [System.Runtime]System.String::Concat(string[])
				IL_00cc: call void Verse.Log::Warning(string)

				IL_00d1: ldc.i4.1
				IL_00d2: stloc.1

				IL_00d3: ldloc.2
				IL_00d4: ldfld string Verse.ModDependency::downloadUrl
				IL_00d9: call bool Verse.GenText::NullOrEmpty(string)
				IL_00de: brfalse.s IL_0143

				IL_00e0: ldloc.2
				IL_00e1: ldfld string Verse.ModDependency::steamWorkshopUrl
				IL_00e6: call bool Verse.GenText::NullOrEmpty(string)
				IL_00eb: brfalse.s IL_0143

				IL_00ed: ldloc.2
				IL_00ee: ldfld string Verse.ModRequirement::packageId
				IL_00f3: callvirt instance string [System.Runtime]System.String::ToLower()
				IL_00f8: ldstr "ludeon"
				IL_00fd: callvirt instance bool [System.Runtime]System.String::Contains(string)
				IL_0102: brtrue.s IL_0143

				IL_0104: ldarg.1
				IL_0105: brfalse.s IL_0141

				IL_0107: ldc.i4.5
				IL_0108: newarr [System.Runtime]System.String
				IL_010d: dup
				IL_010e: ldc.i4.0
				IL_010f: ldstr "Mod "
				IL_0114: stelem.ref
				IL_0115: dup
				IL_0116: ldc.i4.1
				IL_0117: ldarg.0
				IL_0118: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
				IL_011d: stelem.ref
				IL_011e: dup
				IL_011f: ldc.i4.2
				IL_0120: ldstr " dependency ("
				IL_0125: stelem.ref
				IL_0126: dup
				IL_0127: ldc.i4.3
				IL_0128: ldloc.2
				IL_0129: ldfld string Verse.ModRequirement::packageId
				IL_012e: stelem.ref
				IL_012f: dup
				IL_0130: ldc.i4.4
				IL_0131: ldstr ") needs to have <downloadUrl> and/or <steamWorkshopUrl> specified."
				IL_0136: stelem.ref
				IL_0137: call string [System.Runtime]System.String::Concat(string[])
				IL_013c: call void Verse.Log::Warning(string)

				IL_0141: ldc.i4.1
				IL_0142: stloc.1

				IL_0143: ldloc.1
				IL_0144: brfalse.s IL_0153

				IL_0146: ldarg.0
				IL_0147: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData/ModMetaDataInternal::modDependencies
				IL_014c: ldloc.2
				IL_014d: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::Remove(!0)
				IL_0152: pop

				IL_0153: ldloc.0
				IL_0154: ldc.i4.1
				IL_0155: sub
				IL_0156: stloc.0

				IL_0157: ldloc.0
				IL_0158: ldc.i4.0
				IL_0159: bge IL_0013
			// end loop

			IL_015e: ret
		} // end of method ModMetaDataInternal::ValidateDependencies

		.method public hidebysig 
			instance void InitVersionedData () cil managed noinlining 
		{
			// Method begins at RVA 0xc25a8
			// Header size: 12
			// Code size: 163 (0xa3)
			.maxstack 2
			.locals init (
				[0] string,
				[1] string,
				[2] class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>,
				[3] class [System.Collections]System.Collections.Generic.List`1<string>,
				[4] class [System.Collections]System.Collections.Generic.List`1<string>,
				[5] class [System.Collections]System.Collections.Generic.List`1<string>
			)

			IL_0000: call string RimWorld.VersionControl::get_CurrentVersionStringWithoutBuild()
			IL_0005: stloc.0
			IL_0006: ldarg.0
			IL_0007: ldfld class Verse.ModMetaData/VersionedData`1<string> Verse.ModMetaData/ModMetaDataInternal::descriptionsByVersion
			IL_000c: dup
			IL_000d: brtrue.s IL_0013

			IL_000f: pop
			IL_0010: ldnull
			IL_0011: br.s IL_0019

			IL_0013: ldloc.0
			IL_0014: call instance !0 class Verse.ModMetaData/VersionedData`1<string>::GetItemForVersion(string)

			IL_0019: stloc.1
			IL_001a: ldloc.1
			IL_001b: brfalse.s IL_0024

			IL_001d: ldarg.0
			IL_001e: ldloc.1
			IL_001f: stfld string Verse.ModMetaData/ModMetaDataInternal::description

			IL_0024: ldarg.0
			IL_0025: ldfld class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>> Verse.ModMetaData/ModMetaDataInternal::modDependenciesByVersion
			IL_002a: dup
			IL_002b: brtrue.s IL_0031

			IL_002d: pop
			IL_002e: ldnull
			IL_002f: br.s IL_0037

			IL_0031: ldloc.0
			IL_0032: call instance !0 class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>>::GetItemForVersion(string)

			IL_0037: stloc.2
			IL_0038: ldloc.2
			IL_0039: brfalse.s IL_0042

			IL_003b: ldarg.0
			IL_003c: ldloc.2
			IL_003d: stfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData/ModMetaDataInternal::modDependencies

			IL_0042: ldarg.0
			IL_0043: ldfld class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>> Verse.ModMetaData/ModMetaDataInternal::loadBeforeByVersion
			IL_0048: dup
			IL_0049: brtrue.s IL_004f

			IL_004b: pop
			IL_004c: ldnull
			IL_004d: br.s IL_0055

			IL_004f: ldloc.0
			IL_0050: call instance !0 class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>>::GetItemForVersion(string)

			IL_0055: stloc.3
			IL_0056: ldloc.3
			IL_0057: brfalse.s IL_0060

			IL_0059: ldarg.0
			IL_005a: ldloc.3
			IL_005b: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::loadBefore

			IL_0060: ldarg.0
			IL_0061: ldfld class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>> Verse.ModMetaData/ModMetaDataInternal::loadAfterByVersion
			IL_0066: dup
			IL_0067: brtrue.s IL_006d

			IL_0069: pop
			IL_006a: ldnull
			IL_006b: br.s IL_0073

			IL_006d: ldloc.0
			IL_006e: call instance !0 class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>>::GetItemForVersion(string)

			IL_0073: stloc.s 4
			IL_0075: ldloc.s 4
			IL_0077: brfalse.s IL_0081

			IL_0079: ldarg.0
			IL_007a: ldloc.s 4
			IL_007c: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::loadAfter

			IL_0081: ldarg.0
			IL_0082: ldfld class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>> Verse.ModMetaData/ModMetaDataInternal::incompatibleWithByVersion
			IL_0087: dup
			IL_0088: brtrue.s IL_008e

			IL_008a: pop
			IL_008b: ldnull
			IL_008c: br.s IL_0094

			IL_008e: ldloc.0
			IL_008f: call instance !0 class Verse.ModMetaData/VersionedData`1<class [System.Collections]System.Collections.Generic.List`1<string>>::GetItemForVersion(string)

			IL_0094: stloc.s 5
			IL_0096: ldloc.s 5
			IL_0098: brfalse.s IL_00a2

			IL_009a: ldarg.0
			IL_009b: ldloc.s 5
			IL_009d: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::incompatibleWith

			IL_00a2: ret
		} // end of method ModMetaDataInternal::InitVersionedData

		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed noinlining 
		{
			// Method begins at RVA 0xc2658
			// Header size: 12
			// Code size: 161 (0xa1)
			.maxstack 2

			IL_0000: ldarg.0
			IL_0001: ldstr ""
			IL_0006: stfld string Verse.ModMetaData/ModMetaDataInternal::packageId
			IL_000b: ldarg.0
			IL_000c: ldstr ""
			IL_0011: stfld string Verse.ModMetaData/ModMetaDataInternal::name
			IL_0016: ldarg.0
			IL_0017: ldstr ""
			IL_001c: stfld string Verse.ModMetaData/ModMetaDataInternal::shortName
			IL_0021: ldarg.0
			IL_0022: ldstr "Anonymous"
			IL_0027: stfld string Verse.ModMetaData/ModMetaDataInternal::author
			IL_002c: ldarg.0
			IL_002d: ldstr ""
			IL_0032: stfld string Verse.ModMetaData/ModMetaDataInternal::modIconPath
			IL_0037: ldarg.0
			IL_0038: ldstr ""
			IL_003d: stfld string Verse.ModMetaData/ModMetaDataInternal::modVersion
			IL_0042: ldarg.0
			IL_0043: ldstr ""
			IL_0048: stfld string Verse.ModMetaData/ModMetaDataInternal::url
			IL_004d: ldarg.0
			IL_004e: ldstr "No description provided."
			IL_0053: stfld string Verse.ModMetaData/ModMetaDataInternal::description
			IL_0058: ldarg.0
			IL_0059: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::.ctor()
			IL_005e: stfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData/ModMetaDataInternal::modDependencies
			IL_0063: ldarg.0
			IL_0064: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
			IL_0069: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::loadBefore
			IL_006e: ldarg.0
			IL_006f: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
			IL_0074: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::loadAfter
			IL_0079: ldarg.0
			IL_007a: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
			IL_007f: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::incompatibleWith
			IL_0084: ldarg.0
			IL_0085: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
			IL_008a: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::forceLoadBefore
			IL_008f: ldarg.0
			IL_0090: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
			IL_0095: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::forceLoadAfter
			IL_009a: ldarg.0
			IL_009b: call instance void [System.Runtime]System.Object::.ctor()
			IL_00a0: ret
		} // end of method ModMetaDataInternal::.ctor

		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0xc2705
			// Header size: 1
			// Code size: 16 (0x10)
			.maxstack 8

			IL_0000: ldstr "(?=.{1,60}$)^(?!\\.)(?=.*?[.])(?!.*([.])\\1+)[a-zA-Z0-9.]{1,}[a-zA-Z0-9]{1}$"
			IL_0005: newobj instance void [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex::.ctor(string)
			IL_000a: stsfld class [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex Verse.ModMetaData/ModMetaDataInternal::PackageIdFormatRegex
			IL_000f: ret
		} // end of method ModMetaDataInternal::.cctor

		// Properties
		.property instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> SupportedVersions()
		{
			.get instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::get_SupportedVersions()
			.set instance void Verse.ModMetaData/ModMetaDataInternal::set_SupportedVersions(class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version>)
		}

	} // end of class ModMetaDataInternal

	.class nested public auto ansi beforefieldinit VersionedData`1<class T>
		extends [System.Runtime]System.Object
	{
		// Fields
		.field public class [System.Collections]System.Collections.Generic.Dictionary`2<string, !T> itemForVersion

		// Methods
		.method public hidebysig 
			instance void LoadDataFromXmlCustom (
				class [System.Xml.ReaderWriter]System.Xml.XmlNode xmlRoot
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc2744
			// Header size: 12
			// Code size: 225 (0xe1)
			.maxstack 4
			.locals init (
				[0] class [System.Runtime]System.Collections.IEnumerator,
				[1] class [System.Xml.ReaderWriter]System.Xml.XmlNode,
				[2] string,
				[3] class [System.Runtime]System.IDisposable
			)

			IL_0000: ldarg.1
			IL_0001: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlNodeList [System.Xml.ReaderWriter]System.Xml.XmlNode::get_ChildNodes()
			IL_0006: callvirt instance class [System.Runtime]System.Collections.IEnumerator [System.Xml.ReaderWriter]System.Xml.XmlNodeList::GetEnumerator()
			IL_000b: stloc.0
			.try
			{
				IL_000c: br IL_00c2
				// loop start (head: IL_00c2)
					IL_0011: ldloc.0
					IL_0012: callvirt instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
					IL_0017: castclass [System.Xml.ReaderWriter]System.Xml.XmlNode
					IL_001c: stloc.1
					IL_001d: ldloc.1
					IL_001e: isinst [System.Xml.ReaderWriter]System.Xml.XmlComment
					IL_0023: brtrue IL_00c2

					IL_0028: ldloc.1
					IL_0029: callvirt instance string [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Name()
					IL_002e: callvirt instance string [System.Runtime]System.String::ToLower()
					IL_0033: stloc.2
					IL_0034: ldloc.2
					IL_0035: ldstr "v"
					IL_003a: callvirt instance bool [System.Runtime]System.String::StartsWith(string)
					IL_003f: brfalse.s IL_0049

					IL_0041: ldloc.2
					IL_0042: ldc.i4.1
					IL_0043: callvirt instance string [System.Runtime]System.String::Substring(int32)
					IL_0048: stloc.2

					IL_0049: ldarg.0
					IL_004a: ldfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, !0> class Verse.ModMetaData/VersionedData`1<!T>::itemForVersion
					IL_004f: ldloc.2
					IL_0050: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, !T>::ContainsKey(!0)
					IL_0055: brtrue.s IL_0099

					IL_0057: ldarg.0
					IL_0058: ldfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, !0> class Verse.ModMetaData/VersionedData`1<!T>::itemForVersion
					IL_005d: ldloc.2
					IL_005e: ldtoken !T
					IL_0063: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
					IL_0068: ldtoken [System.Runtime]System.String
					IL_006d: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
					IL_0072: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
					IL_0077: brtrue.s IL_0082

					IL_0079: ldloc.1
					IL_007a: ldc.i4.0
					IL_007b: call !!0 Verse.DirectXmlToObject::ObjectFromXml<!T>(class [System.Xml.ReaderWriter]System.Xml.XmlNode, bool)
					IL_0080: br.s IL_0092

					IL_0082: ldloc.1
					IL_0083: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlNode [System.Xml.ReaderWriter]System.Xml.XmlNode::get_FirstChild()
					IL_0088: callvirt instance string [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Value()
					IL_008d: unbox.any !T

					IL_0092: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, !T>::set_Item(!0, !1)
					IL_0097: br.s IL_00c2

					IL_0099: ldstr "More than one value for a same version of "
					IL_009e: ldtoken !T
					IL_00a3: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
					IL_00a8: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
					IL_00ad: ldstr " named "
					IL_00b2: ldarg.1
					IL_00b3: callvirt instance string [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Name()
					IL_00b8: call string [System.Runtime]System.String::Concat(string, string, string, string)
					IL_00bd: call void Verse.Log::Warning(string)

					IL_00c2: ldloc.0
					IL_00c3: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
					IL_00c8: brtrue IL_0011
				// end loop

				IL_00cd: leave.s IL_00e0
			} // end .try
			finally
			{
				IL_00cf: ldloc.0
				IL_00d0: isinst [System.Runtime]System.IDisposable
				IL_00d5: stloc.3
				IL_00d6: ldloc.3
				IL_00d7: brfalse.s IL_00df

				IL_00d9: ldloc.3
				IL_00da: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

				IL_00df: endfinally
			} // end handler

			IL_00e0: ret
		} // end of method VersionedData`1::LoadDataFromXmlCustom

		.method public hidebysig 
			instance !T GetItemForVersion (
				string ver
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc2844
			// Header size: 12
			// Code size: 37 (0x25)
			.maxstack 2
			.locals init (
				[0] !T
			)

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, !0> class Verse.ModMetaData/VersionedData`1<!T>::itemForVersion
			IL_0006: ldarg.1
			IL_0007: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, !T>::ContainsKey(!0)
			IL_000c: brfalse.s IL_001b

			IL_000e: ldarg.0
			IL_000f: ldfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, !0> class Verse.ModMetaData/VersionedData`1<!T>::itemForVersion
			IL_0014: ldarg.1
			IL_0015: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<string, !T>::get_Item(!0)
			IL_001a: ret

			IL_001b: ldloca.s 0
			IL_001d: initobj !T
			IL_0023: ldloc.0
			IL_0024: ret
		} // end of method VersionedData`1::GetItemForVersion

		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed noinlining 
		{
			// Method begins at RVA 0xc2875
			// Header size: 1
			// Code size: 18 (0x12)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, !T>::.ctor()
			IL_0006: stfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, !0> class Verse.ModMetaData/VersionedData`1<!T>::itemForVersion
			IL_000b: ldarg.0
			IL_000c: call instance void [System.Runtime]System.Object::.ctor()
			IL_0011: ret
		} // end of method VersionedData`1::.ctor

	} // end of class VersionedData`1

	.class nested public auto ansi sealed serializable beforefieldinit '<>c'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public static initonly class Verse.ModMetaData/'<>c' '<>9'
		.field public static class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version> '<>9__37_0'
		.field public static class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version> '<>9__39_0'
		.field public static class [System.Runtime]System.Func`2<string, class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>> '<>9__51_0'
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
			01 00 04 00 00 00 00 00 01 00 00 00
		)

		// Methods
		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0xc2888
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void Verse.ModMetaData/'<>c'::.ctor()
			IL_0005: stsfld class Verse.ModMetaData/'<>c' Verse.ModMetaData/'<>c'::'<>9'
			IL_000a: ret
		} // end of method '<>c'::.cctor

		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed noinlining 
		{
			// Method begins at RVA 0x24d7
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method '<>c'::.ctor

		.method public hidebysig 
			instance bool '<get_VersionCompatible>b__37_0' (
				class [System.Runtime]System.Version v
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc2894
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: call bool RimWorld.VersionControl::IsCompatible(class [System.Runtime]System.Version)
			IL_0006: ret
		} // end of method '<>c'::'<get_VersionCompatible>b__37_0'

		.method public hidebysig 
			instance bool '<get_MadeForNewerVersion>b__39_0' (
				class [System.Runtime]System.Version v
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc289c
			// Header size: 1
			// Code size: 44 (0x2c)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance int32 [System.Runtime]System.Version::get_Major()
			IL_0006: call int32 RimWorld.VersionControl::get_CurrentMajor()
			IL_000b: bgt.s IL_002a

			IL_000d: ldarg.1
			IL_000e: callvirt instance int32 [System.Runtime]System.Version::get_Major()
			IL_0013: call int32 RimWorld.VersionControl::get_CurrentMajor()
			IL_0018: bne.un.s IL_0028

			IL_001a: ldarg.1
			IL_001b: callvirt instance int32 [System.Runtime]System.Version::get_Minor()
			IL_0020: call int32 RimWorld.VersionControl::get_CurrentMinor()
			IL_0025: cgt
			IL_0027: ret

			IL_0028: ldc.i4.0
			IL_0029: ret

			IL_002a: ldc.i4.1
			IL_002b: ret
		} // end of method '<>c'::'<get_MadeForNewerVersion>b__39_0'

		.method public hidebysig 
			instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> '<get_Authors>b__51_0' (
				string x
			) cil managed noinlining 
		{
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0xc28c9
			// Header size: 1
			// Code size: 10 (0xa)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldc.i4.s 44
			IL_0003: ldc.i4.0
			IL_0004: callvirt instance string[] [System.Runtime]System.String::Split(char, valuetype [System.Runtime]System.StringSplitOptions)
			IL_0009: ret
		} // end of method '<>c'::'<get_Authors>b__51_0'

	} // end of class <>c

	.class nested public auto ansi sealed beforefieldinit '<GetRequirements>d__122'
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModRequirement>,
		           [System.Runtime]System.Collections.IEnumerable,
		           class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModRequirement>,
		           [System.Runtime]System.Collections.IEnumerator,
		           [System.Runtime]System.IDisposable
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public int32 '<>1__state'
		.field public class Verse.ModRequirement '<>2__current'
		.field public int32 '<>l__initialThreadId'
		.field public class Verse.ModMetaData '<>4__this'
		.field public int32 '<i>5__2'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				int32 '<>1__state'
			) cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0xc28d4
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_000d: ldarg.0
			IL_000e: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0013: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>l__initialThreadId'
			IL_0018: ret
		} // end of method '<GetRequirements>d__122'::.ctor

		.method private final hidebysig newslot virtual 
			instance void System.IDisposable.Dispose () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.IDisposable::Dispose()
			// Method begins at RVA 0xc28ee
			// Header size: 1
			// Code size: 9 (0x9)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldc.i4.s -2
			IL_0003: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_0008: ret
		} // end of method '<GetRequirements>d__122'::System.IDisposable.Dispose

		.method private final hidebysig newslot virtual 
			instance bool MoveNext () cil managed noinlining 
		{
			.override method instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
			// Method begins at RVA 0xc28f8
			// Header size: 12
			// Code size: 258 (0x102)
			.maxstack 4
			.locals init (
				[0] int32,
				[1] class Verse.ModMetaData,
				[2] int32,
				[3] class Verse.ModMetaData
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_0006: stloc.0
			IL_0007: ldarg.0
			IL_0008: ldfld class Verse.ModMetaData Verse.ModMetaData/'<GetRequirements>d__122'::'<>4__this'
			IL_000d: stloc.1
			IL_000e: ldloc.0
			IL_000f: switch (IL_0022, IL_0052, IL_00d1)

			IL_0020: ldc.i4.0
			IL_0021: ret

			IL_0022: ldarg.0
			IL_0023: ldc.i4.m1
			IL_0024: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_0029: ldarg.0
			IL_002a: ldc.i4.0
			IL_002b: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_0030: br.s IL_0069

			IL_0032: ldarg.0
			IL_0033: ldloc.1
			IL_0034: call instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData::get_Dependencies()
			IL_0039: ldarg.0
			IL_003a: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_003f: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::get_Item(int32)
			IL_0044: stfld class Verse.ModRequirement Verse.ModMetaData/'<GetRequirements>d__122'::'<>2__current'
			IL_0049: ldarg.0
			IL_004a: ldc.i4.1
			IL_004b: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_0050: ldc.i4.1
			IL_0051: ret

			IL_0052: ldarg.0
			IL_0053: ldc.i4.m1
			IL_0054: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_0059: ldarg.0
			IL_005a: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_005f: stloc.2
			IL_0060: ldarg.0
			IL_0061: ldloc.2
			IL_0062: ldc.i4.1
			IL_0063: add
			IL_0064: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'

			IL_0069: ldarg.0
			IL_006a: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_006f: ldloc.1
			IL_0070: call instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData::get_Dependencies()
			IL_0075: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::get_Count()
			IL_007a: blt.s IL_0032

			IL_007c: ldarg.0
			IL_007d: ldc.i4.0
			IL_007e: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_0083: br.s IL_00e8

			IL_0085: ldloc.1
			IL_0086: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
			IL_008b: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::incompatibleWith
			IL_0090: ldarg.0
			IL_0091: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_0096: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_009b: ldc.i4.0
			IL_009c: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_00a1: stloc.3
			IL_00a2: ldloc.3
			IL_00a3: brfalse.s IL_00d8

			IL_00a5: ldarg.0
			IL_00a6: newobj instance void Verse.ModIncompatibility::.ctor()
			IL_00ab: dup
			IL_00ac: ldloc.3
			IL_00ad: callvirt instance string Verse.ModMetaData::get_PackageIdPlayerFacing()
			IL_00b2: stfld string Verse.ModRequirement::packageId
			IL_00b7: dup
			IL_00b8: ldloc.3
			IL_00b9: callvirt instance string Verse.ModMetaData::get_Name()
			IL_00be: stfld string Verse.ModRequirement::displayName
			IL_00c3: stfld class Verse.ModRequirement Verse.ModMetaData/'<GetRequirements>d__122'::'<>2__current'
			IL_00c8: ldarg.0
			IL_00c9: ldc.i4.2
			IL_00ca: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_00cf: ldc.i4.1
			IL_00d0: ret

			IL_00d1: ldarg.0
			IL_00d2: ldc.i4.m1
			IL_00d3: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'

			IL_00d8: ldarg.0
			IL_00d9: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_00de: stloc.2
			IL_00df: ldarg.0
			IL_00e0: ldloc.2
			IL_00e1: ldc.i4.1
			IL_00e2: add
			IL_00e3: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'

			IL_00e8: ldarg.0
			IL_00e9: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<i>5__2'
			IL_00ee: ldloc.1
			IL_00ef: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
			IL_00f4: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::incompatibleWith
			IL_00f9: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
			IL_00fe: blt.s IL_0085

			IL_0100: ldc.i4.0
			IL_0101: ret
		} // end of method '<GetRequirements>d__122'::MoveNext

		.method private final hidebysig specialname newslot virtual 
			instance class Verse.ModRequirement 'System.Collections.Generic.IEnumerator<Verse.ModRequirement>.get_Current' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModRequirement>::get_Current()
			// Method begins at RVA 0xc2a06
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class Verse.ModRequirement Verse.ModMetaData/'<GetRequirements>d__122'::'<>2__current'
			IL_0006: ret
		} // end of method '<GetRequirements>d__122'::'System.Collections.Generic.IEnumerator<Verse.ModRequirement>.get_Current'

		.method private final hidebysig newslot virtual 
			instance void System.Collections.IEnumerator.Reset () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.Collections.IEnumerator::Reset()
			// Method begins at RVA 0x289c
			// Header size: 1
			// Code size: 6 (0x6)
			.maxstack 8

			IL_0000: newobj instance void [System.Runtime]System.NotSupportedException::.ctor()
			IL_0005: throw
		} // end of method '<GetRequirements>d__122'::System.Collections.IEnumerator.Reset

		.method private final hidebysig specialname newslot virtual 
			instance object System.Collections.IEnumerator.get_Current () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
			// Method begins at RVA 0xc2a06
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class Verse.ModRequirement Verse.ModMetaData/'<GetRequirements>d__122'::'<>2__current'
			IL_0006: ret
		} // end of method '<GetRequirements>d__122'::System.Collections.IEnumerator.get_Current

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModRequirement> 'System.Collections.Generic.IEnumerable<Verse.ModRequirement>.GetEnumerator' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModRequirement>::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0xc2a10
			// Header size: 12
			// Code size: 55 (0x37)
			.maxstack 2
			.locals init (
				[0] class Verse.ModMetaData/'<GetRequirements>d__122'
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_0006: ldc.i4.s -2
			IL_0008: bne.un.s IL_0022

			IL_000a: ldarg.0
			IL_000b: ldfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>l__initialThreadId'
			IL_0010: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0015: bne.un.s IL_0022

			IL_0017: ldarg.0
			IL_0018: ldc.i4.0
			IL_0019: stfld int32 Verse.ModMetaData/'<GetRequirements>d__122'::'<>1__state'
			IL_001e: ldarg.0
			IL_001f: stloc.0
			IL_0020: br.s IL_0035

			IL_0022: ldc.i4.0
			IL_0023: newobj instance void Verse.ModMetaData/'<GetRequirements>d__122'::.ctor(int32)
			IL_0028: stloc.0
			IL_0029: ldloc.0
			IL_002a: ldarg.0
			IL_002b: ldfld class Verse.ModMetaData Verse.ModMetaData/'<GetRequirements>d__122'::'<>4__this'
			IL_0030: stfld class Verse.ModMetaData Verse.ModMetaData/'<GetRequirements>d__122'::'<>4__this'

			IL_0035: ldloc.0
			IL_0036: ret
		} // end of method '<GetRequirements>d__122'::'System.Collections.Generic.IEnumerable<Verse.ModRequirement>.GetEnumerator'

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.IEnumerator System.Collections.IEnumerable.GetEnumerator () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.IEnumerator [System.Runtime]System.Collections.IEnumerable::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
					01 00 01 00 00
				)
			// Method begins at RVA 0xc2a53
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModRequirement> Verse.ModMetaData/'<GetRequirements>d__122'::'System.Collections.Generic.IEnumerable<Verse.ModRequirement>.GetEnumerator'()
			IL_0006: ret
		} // end of method '<GetRequirements>d__122'::System.Collections.IEnumerable.GetEnumerator

		// Properties
		.property instance class Verse.ModRequirement 'System.Collections.Generic.IEnumerator<Verse.ModRequirement>.Current'()
		{
			.get instance class Verse.ModRequirement Verse.ModMetaData/'<GetRequirements>d__122'::'System.Collections.Generic.IEnumerator<Verse.ModRequirement>.get_Current'()
		}
		.property instance object System.Collections.IEnumerator.Current()
		{
			.get instance object Verse.ModMetaData/'<GetRequirements>d__122'::System.Collections.IEnumerator.get_Current()
		}

	} // end of class <GetRequirements>d__122

	.class nested public auto ansi sealed beforefieldinit '<get_Authors>d__51'
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>,
		           [System.Runtime]System.Collections.IEnumerable,
		           class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
		           [System.Runtime]System.Collections.IEnumerator,
		           [System.Runtime]System.IDisposable
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public int32 '<>1__state'
		.field public string '<>2__current'
		.field public int32 '<>l__initialThreadId'
		.field public class Verse.ModMetaData '<>4__this'
		.field public valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string> '<>7__wrap1'
		.field public class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> '<>7__wrap2'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				int32 '<>1__state'
			) cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0xc2a5b
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
			IL_000d: ldarg.0
			IL_000e: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0013: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>l__initialThreadId'
			IL_0018: ret
		} // end of method '<get_Authors>d__51'::.ctor

		.method private final hidebysig newslot virtual 
			instance void System.IDisposable.Dispose () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.IDisposable::Dispose()
			// Method begins at RVA 0xc2a78
			// Header size: 12
			// Code size: 94 (0x5e)
			.maxstack 2
			.locals init (
				[0] int32
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
			IL_0006: stloc.0
			IL_0007: ldloc.0
			IL_0008: ldc.i4.s -4
			IL_000a: sub
			IL_000b: switch (IL_0038, IL_002e, IL_0042, IL_0042, IL_0042, IL_002e, IL_0038)

			IL_002c: br.s IL_0042

			IL_002e: nop
			.try
			{
				IL_002f: leave.s IL_0042
			} // end .try
			finally
			{
				IL_0031: ldarg.0
				IL_0032: call instance void Verse.ModMetaData/'<get_Authors>d__51'::'<>m__Finally1'()
				IL_0037: endfinally
			} // end handler

			IL_0038: nop
			.try
			{
				IL_0039: leave.s IL_0042
			} // end .try
			finally
			{
				IL_003b: ldarg.0
				IL_003c: call instance void Verse.ModMetaData/'<get_Authors>d__51'::'<>m__Finally2'()
				IL_0041: endfinally
			} // end handler

			IL_0042: ldarg.0
			IL_0043: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap1'
			IL_0048: initobj valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_004e: ldarg.0
			IL_004f: ldnull
			IL_0050: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap2'
			IL_0055: ldarg.0
			IL_0056: ldc.i4.s -2
			IL_0058: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
			IL_005d: ret
		} // end of method '<get_Authors>d__51'::System.IDisposable.Dispose

		.method private final hidebysig newslot virtual 
			instance bool MoveNext () cil managed noinlining 
		{
			.override method instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
			// Method begins at RVA 0xc2b00
			// Header size: 12
			// Code size: 354 (0x162)
			.maxstack 4
			.locals init (
				[0] bool,
				[1] int32,
				[2] class Verse.ModMetaData,
				[3] string,
				[4] string
			)

			.try
			{
				IL_0000: ldarg.0
				IL_0001: ldfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
				IL_0006: stloc.1
				IL_0007: ldarg.0
				IL_0008: ldfld class Verse.ModMetaData Verse.ModMetaData/'<get_Authors>d__51'::'<>4__this'
				IL_000d: stloc.2
				IL_000e: ldloc.1
				IL_000f: switch (IL_0027, IL_0081, IL_0133)

				IL_0020: ldc.i4.0
				IL_0021: stloc.0
				IL_0022: leave IL_0160

				IL_0027: ldarg.0
				IL_0028: ldc.i4.m1
				IL_0029: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
				IL_002e: ldloc.2
				IL_002f: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
				IL_0034: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::authors
				IL_0039: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
				IL_003e: brtrue.s IL_00af

				IL_0040: ldarg.0
				IL_0041: ldloc.2
				IL_0042: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
				IL_0047: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::authors
				IL_004c: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
				IL_0051: stfld valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap1'
				IL_0056: ldarg.0
				IL_0057: ldc.i4.s -3
				IL_0059: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
				IL_005e: br.s IL_0089

				IL_0060: ldarg.0
				IL_0061: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap1'
				IL_0066: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_006b: stloc.3
				IL_006c: ldarg.0
				IL_006d: ldloc.3
				IL_006e: stfld string Verse.ModMetaData/'<get_Authors>d__51'::'<>2__current'
				IL_0073: ldarg.0
				IL_0074: ldc.i4.1
				IL_0075: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
				IL_007a: ldc.i4.1
				IL_007b: stloc.0
				IL_007c: leave IL_0160

				IL_0081: ldarg.0
				IL_0082: ldc.i4.s -3
				IL_0084: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'

				IL_0089: ldarg.0
				IL_008a: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap1'
				IL_008f: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0094: brtrue.s IL_0060

				IL_0096: ldarg.0
				IL_0097: call instance void Verse.ModMetaData/'<get_Authors>d__51'::'<>m__Finally1'()
				IL_009c: ldarg.0
				IL_009d: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap1'
				IL_00a2: initobj valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
				IL_00a8: ldc.i4.0
				IL_00a9: stloc.0
				IL_00aa: leave IL_0160

				IL_00af: ldloc.2
				IL_00b0: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
				IL_00b5: ldfld string Verse.ModMetaData/ModMetaDataInternal::author
				IL_00ba: call bool [System.Runtime]System.String::IsNullOrWhiteSpace(string)
				IL_00bf: brtrue IL_0155

				IL_00c4: ldarg.0
				IL_00c5: ldloc.2
				IL_00c6: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
				IL_00cb: ldfld string Verse.ModMetaData/ModMetaDataInternal::author
				IL_00d0: ldsfld string[] Verse.ModMetaData::AndToken
				IL_00d5: ldc.i4.1
				IL_00d6: callvirt instance string[] [System.Runtime]System.String::Split(string[], valuetype [System.Runtime]System.StringSplitOptions)
				IL_00db: ldsfld class [System.Runtime]System.Func`2<string, class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>> Verse.ModMetaData/'<>c'::'<>9__51_0'
				IL_00e0: dup
				IL_00e1: brtrue.s IL_00fa

				IL_00e3: pop
				IL_00e4: ldsfld class Verse.ModMetaData/'<>c' Verse.ModMetaData/'<>c'::'<>9'
				IL_00e9: ldftn instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> Verse.ModMetaData/'<>c'::'<get_Authors>b__51_0'(string)
				IL_00ef: newobj instance void class [System.Runtime]System.Func`2<string, class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>>::.ctor(object, native int)
				IL_00f4: dup
				IL_00f5: stsfld class [System.Runtime]System.Func`2<string, class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>> Verse.ModMetaData/'<>c'::'<>9__51_0'

				IL_00fa: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1> [System.Linq]System.Linq.Enumerable::SelectMany<string, string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1>>)
				IL_00ff: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
				IL_0104: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap2'
				IL_0109: ldarg.0
				IL_010a: ldc.i4.s -4
				IL_010c: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
				IL_0111: br.s IL_013b

				IL_0113: ldarg.0
				IL_0114: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap2'
				IL_0119: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
				IL_011e: stloc.s 4
				IL_0120: ldarg.0
				IL_0121: ldloc.s 4
				IL_0123: stfld string Verse.ModMetaData/'<get_Authors>d__51'::'<>2__current'
				IL_0128: ldarg.0
				IL_0129: ldc.i4.2
				IL_012a: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
				IL_012f: ldc.i4.1
				IL_0130: stloc.0
				IL_0131: leave.s IL_0160

				IL_0133: ldarg.0
				IL_0134: ldc.i4.s -4
				IL_0136: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'

				IL_013b: ldarg.0
				IL_013c: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap2'
				IL_0141: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0146: brtrue.s IL_0113

				IL_0148: ldarg.0
				IL_0149: call instance void Verse.ModMetaData/'<get_Authors>d__51'::'<>m__Finally2'()
				IL_014e: ldarg.0
				IL_014f: ldnull
				IL_0150: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap2'

				IL_0155: ldc.i4.0
				IL_0156: stloc.0
				IL_0157: leave.s IL_0160
			} // end .try
			fault
			{
				IL_0159: ldarg.0
				IL_015a: call instance void Verse.ModMetaData/'<get_Authors>d__51'::System.IDisposable.Dispose()
				IL_015f: endfinally
			} // end handler

			IL_0160: ldloc.0
			IL_0161: ret
		} // end of method '<get_Authors>d__51'::MoveNext

		.method public hidebysig 
			instance void '<>m__Finally1' () cil managed noinlining 
		{
			// Method begins at RVA 0xc2c8c
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldc.i4.m1
			IL_0002: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
			IL_0007: ldarg.0
			IL_0008: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap1'
			IL_000d: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0013: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0018: ret
		} // end of method '<get_Authors>d__51'::'<>m__Finally1'

		.method public hidebysig 
			instance void '<>m__Finally2' () cil managed noinlining 
		{
			// Method begins at RVA 0xc2ca6
			// Header size: 1
			// Code size: 27 (0x1b)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldc.i4.m1
			IL_0002: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
			IL_0007: ldarg.0
			IL_0008: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap2'
			IL_000d: brfalse.s IL_001a

			IL_000f: ldarg.0
			IL_0010: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'<>7__wrap2'
			IL_0015: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_001a: ret
		} // end of method '<get_Authors>d__51'::'<>m__Finally2'

		.method private final hidebysig specialname newslot virtual 
			instance string 'System.Collections.Generic.IEnumerator<System.String>.get_Current' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
			// Method begins at RVA 0xc2cc2
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string Verse.ModMetaData/'<get_Authors>d__51'::'<>2__current'
			IL_0006: ret
		} // end of method '<get_Authors>d__51'::'System.Collections.Generic.IEnumerator<System.String>.get_Current'

		.method private final hidebysig newslot virtual 
			instance void System.Collections.IEnumerator.Reset () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.Collections.IEnumerator::Reset()
			// Method begins at RVA 0x289c
			// Header size: 1
			// Code size: 6 (0x6)
			.maxstack 8

			IL_0000: newobj instance void [System.Runtime]System.NotSupportedException::.ctor()
			IL_0005: throw
		} // end of method '<get_Authors>d__51'::System.Collections.IEnumerator.Reset

		.method private final hidebysig specialname newslot virtual 
			instance object System.Collections.IEnumerator.get_Current () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
			// Method begins at RVA 0xc2cc2
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string Verse.ModMetaData/'<get_Authors>d__51'::'<>2__current'
			IL_0006: ret
		} // end of method '<get_Authors>d__51'::System.Collections.IEnumerator.get_Current

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> 'System.Collections.Generic.IEnumerable<System.String>.GetEnumerator' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0xc2ccc
			// Header size: 12
			// Code size: 55 (0x37)
			.maxstack 2
			.locals init (
				[0] class Verse.ModMetaData/'<get_Authors>d__51'
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
			IL_0006: ldc.i4.s -2
			IL_0008: bne.un.s IL_0022

			IL_000a: ldarg.0
			IL_000b: ldfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>l__initialThreadId'
			IL_0010: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0015: bne.un.s IL_0022

			IL_0017: ldarg.0
			IL_0018: ldc.i4.0
			IL_0019: stfld int32 Verse.ModMetaData/'<get_Authors>d__51'::'<>1__state'
			IL_001e: ldarg.0
			IL_001f: stloc.0
			IL_0020: br.s IL_0035

			IL_0022: ldc.i4.0
			IL_0023: newobj instance void Verse.ModMetaData/'<get_Authors>d__51'::.ctor(int32)
			IL_0028: stloc.0
			IL_0029: ldloc.0
			IL_002a: ldarg.0
			IL_002b: ldfld class Verse.ModMetaData Verse.ModMetaData/'<get_Authors>d__51'::'<>4__this'
			IL_0030: stfld class Verse.ModMetaData Verse.ModMetaData/'<get_Authors>d__51'::'<>4__this'

			IL_0035: ldloc.0
			IL_0036: ret
		} // end of method '<get_Authors>d__51'::'System.Collections.Generic.IEnumerable<System.String>.GetEnumerator'

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.IEnumerator System.Collections.IEnumerable.GetEnumerator () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.IEnumerator [System.Runtime]System.Collections.IEnumerable::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
					01 00 01 00 00
				)
			// Method begins at RVA 0xc2d0f
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<string> Verse.ModMetaData/'<get_Authors>d__51'::'System.Collections.Generic.IEnumerable<System.String>.GetEnumerator'()
			IL_0006: ret
		} // end of method '<get_Authors>d__51'::System.Collections.IEnumerable.GetEnumerator

		// Properties
		.property instance string 'System.Collections.Generic.IEnumerator<System.String>.Current'()
		{
			.get instance string Verse.ModMetaData/'<get_Authors>d__51'::'System.Collections.Generic.IEnumerator<System.String>.get_Current'()
		}
		.property instance object System.Collections.IEnumerator.Current()
		{
			.get instance object Verse.ModMetaData/'<get_Authors>d__51'::System.Collections.IEnumerator.get_Current()
		}

	} // end of class <get_Authors>d__51


	// Fields
	.field public class [System.Runtime]System.IO.DirectoryInfo rootDirInt
	.field public valuetype Verse.ContentSource source
	.field public class [UnityStubs]UnityEngine.Texture2D previewImage
	.field public bool previewImageWasLoaded
	.field public class [UnityStubs]UnityEngine.Texture2D iconImage
	.field public bool iconImageWasLoaded
	.field public bool enabled
	.field public class Verse.ModMetaData/ModMetaDataInternal meta
	.field public class Verse.ModLoadFolders loadFolders
	.field public class Verse.Steam.WorkshopItemHook workshopHookInt
	.field public valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t publishedFileIdInt
	.field public bool appendPackageIdSteamPostfix
	.field public bool translationMod
	.field public bool uploadBuildAssetPack
	.field public bool uploadSkipSourceTextures
	.field public class [System.Runtime]System.IO.DirectoryInfo workshopUploadDirectoryOverride
	.field public string packageIdLowerCase
	.field public string descriptionCached
	.field public static literal string AboutFolderName = "About"
	.field public static initonly string SteamModPostfix
	.field public static initonly class Verse.CachedTexture ModIcon
	.field public static initonly string[] AndToken
	.field public class [System.Collections]System.Collections.Generic.List`1<string> unsatisfiedDepsList
	.field public bool '<HadIncorrectlyFormattedVersionInMetadata>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)
	.field public bool '<HadIncorrectlyFormattedPackageId>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)

	// Methods
	.method public hidebysig specialname 
		instance class [UnityStubs]UnityEngine.Texture2D get_PreviewImage () cil managed noinlining 
	{
		// Method begins at RVA 0xc17d0
		// Header size: 12
		// Code size: 78 (0x4e)
		.maxstack 3

		IL_0000: ldarg.0
		IL_0001: ldfld bool Verse.ModMetaData::previewImageWasLoaded
		IL_0006: brfalse.s IL_000f

		IL_0008: ldarg.0
		IL_0009: ldfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::previewImage
		IL_000e: ret

		IL_000f: ldarg.0
		IL_0010: call instance string Verse.ModMetaData::get_PreviewImagePath()
		IL_0015: call bool [System.Runtime]System.IO.File::Exists(string)
		IL_001a: brfalse.s IL_0040

		IL_001c: ldarg.0
		IL_001d: ldc.i4.0
		IL_001e: ldc.i4.0
		IL_001f: newobj instance void [UnityStubs]UnityEngine.Texture2D::.ctor(int32, int32)
		IL_0024: stfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::previewImage
		IL_0029: ldarg.0
		IL_002a: ldfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::previewImage
		IL_002f: ldarg.0
		IL_0030: call instance string Verse.ModMetaData::get_PreviewImagePath()
		IL_0035: call uint8[] [System.Runtime]System.IO.File::ReadAllBytes(string)
		IL_003a: callvirt instance bool [UnityStubs]UnityEngine.Texture2D::LoadImage(uint8[])
		IL_003f: pop

		IL_0040: ldarg.0
		IL_0041: ldc.i4.1
		IL_0042: stfld bool Verse.ModMetaData::previewImageWasLoaded
		IL_0047: ldarg.0
		IL_0048: ldfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::previewImage
		IL_004d: ret
	} // end of method ModMetaData::get_PreviewImage

	.method public hidebysig specialname 
		instance class [UnityStubs]UnityEngine.Texture2D get_Icon () cil managed noinlining 
	{
		// Method begins at RVA 0xc182c
		// Header size: 12
		// Code size: 129 (0x81)
		.maxstack 3

		IL_0000: ldarg.0
		IL_0001: ldfld bool Verse.ModMetaData::iconImageWasLoaded
		IL_0006: brfalse.s IL_000f

		IL_0008: ldarg.0
		IL_0009: ldfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::iconImage
		IL_000e: ret

		IL_000f: ldarg.0
		IL_0010: call instance string Verse.ModMetaData::get_ModIconPath()
		IL_0015: call bool Verse.GenText::NullOrEmpty(string)
		IL_001a: brtrue.s IL_0030

		IL_001c: ldarg.0
		IL_001d: ldarg.0
		IL_001e: call instance string Verse.ModMetaData::get_ModIconPath()
		IL_0023: ldc.i4.1
		IL_0024: call !0 class Verse.ContentFinder`1<class [UnityStubs]UnityEngine.Texture2D>::Get(string, bool)
		IL_0029: stfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::iconImage
		IL_002e: br.s IL_0073

		IL_0030: ldarg.0
		IL_0031: call instance string Verse.ModMetaData::get_ModIconImagePath()
		IL_0036: call bool [System.Runtime]System.IO.File::Exists(string)
		IL_003b: brfalse.s IL_0063

		IL_003d: ldarg.0
		IL_003e: ldc.i4.0
		IL_003f: ldc.i4.0
		IL_0040: newobj instance void [UnityStubs]UnityEngine.Texture2D::.ctor(int32, int32)
		IL_0045: stfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::iconImage
		IL_004a: ldarg.0
		IL_004b: ldfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::iconImage
		IL_0050: ldarg.0
		IL_0051: call instance string Verse.ModMetaData::get_ModIconImagePath()
		IL_0056: call uint8[] [System.Runtime]System.IO.File::ReadAllBytes(string)
		IL_005b: callvirt instance bool [UnityStubs]UnityEngine.Texture2D::LoadImage(uint8[])
		IL_0060: pop
		IL_0061: br.s IL_0073

		IL_0063: ldarg.0
		IL_0064: ldsfld class Verse.CachedTexture Verse.ModMetaData::ModIcon
		IL_0069: callvirt instance class [UnityStubs]UnityEngine.Texture2D Verse.CachedTexture::get_Texture()
		IL_006e: stfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::iconImage

		IL_0073: ldarg.0
		IL_0074: ldc.i4.1
		IL_0075: stfld bool Verse.ModMetaData::iconImageWasLoaded
		IL_007a: ldarg.0
		IL_007b: ldfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::iconImage
		IL_0080: ret
	} // end of method ModMetaData::get_Icon

	.method public hidebysig specialname 
		instance string get_FolderName () cil managed noinlining 
	{
		// Method begins at RVA 0xc18b9
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_0006: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_Name()
		IL_000b: ret
	} // end of method ModMetaData::get_FolderName

	.method public hidebysig specialname 
		instance class [System.Runtime]System.IO.DirectoryInfo get_RootDir () cil managed noinlining 
	{
		// Method begins at RVA 0xc18c6
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::rootDirInt
		IL_0006: ret
	} // end of method ModMetaData::get_RootDir

	.method public hidebysig specialname 
		instance bool get_IsCoreMod () cil managed noinlining 
	{
		// Method begins at RVA 0xc18ce
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldstr "ludeon.rimworld"
		IL_0006: ldc.i4.0
		IL_0007: call instance bool Verse.ModMetaData::SamePackageId(string, bool)
		IL_000c: ret
	} // end of method ModMetaData::get_IsCoreMod

	.method public hidebysig specialname 
		instance bool get_Active () cil managed noinlining 
	{
		// Method begins at RVA 0xc18dc
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call bool Verse.ModsConfig::IsActive(class Verse.ModMetaData)
		IL_0006: ret
	} // end of method ModMetaData::get_Active

	.method public hidebysig specialname 
		instance void set_Active (
			bool 'value'
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc18e4
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call void Verse.ModsConfig::SetActive(class Verse.ModMetaData, bool)
		IL_0007: ret
	} // end of method ModMetaData::set_Active

	.method public hidebysig specialname 
		instance bool get_VersionCompatible () cil managed noinlining 
	{
		// Method begins at RVA 0xc18ed
		// Header size: 1
		// Code size: 58 (0x3a)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance bool Verse.ModMetaData::get_IsCoreMod()
		IL_0006: brfalse.s IL_000a

		IL_0008: ldc.i4.1
		IL_0009: ret

		IL_000a: ldarg.0
		IL_000b: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0010: callvirt instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::get_SupportedVersions()
		IL_0015: ldsfld class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version> Verse.ModMetaData/'<>c'::'<>9__37_0'
		IL_001a: dup
		IL_001b: brtrue.s IL_0034

		IL_001d: pop
		IL_001e: ldsfld class Verse.ModMetaData/'<>c' Verse.ModMetaData/'<>c'::'<>9'
		IL_0023: ldftn instance bool Verse.ModMetaData/'<>c'::'<get_VersionCompatible>b__37_0'(class [System.Runtime]System.Version)
		IL_0029: newobj instance void class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version>::.ctor(object, native int)
		IL_002e: dup
		IL_002f: stsfld class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version> Verse.ModMetaData/'<>c'::'<>9__37_0'

		IL_0034: call bool Verse.GenCollection::Any<class [System.Runtime]System.Version>(class [System.Collections]System.Collections.Generic.List`1<!!0>, class [System.Runtime]System.Predicate`1<!!0>)
		IL_0039: ret
	} // end of method ModMetaData::get_VersionCompatible

	.method public hidebysig specialname 
		instance bool get_MadeForNewerVersion () cil managed noinlining 
	{
		// Method begins at RVA 0xc1928
		// Header size: 1
		// Code size: 58 (0x3a)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance bool Verse.ModMetaData::get_VersionCompatible()
		IL_0006: brfalse.s IL_000a

		IL_0008: ldc.i4.0
		IL_0009: ret

		IL_000a: ldarg.0
		IL_000b: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0010: callvirt instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::get_SupportedVersions()
		IL_0015: ldsfld class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version> Verse.ModMetaData/'<>c'::'<>9__39_0'
		IL_001a: dup
		IL_001b: brtrue.s IL_0034

		IL_001d: pop
		IL_001e: ldsfld class Verse.ModMetaData/'<>c' Verse.ModMetaData/'<>c'::'<>9'
		IL_0023: ldftn instance bool Verse.ModMetaData/'<>c'::'<get_MadeForNewerVersion>b__39_0'(class [System.Runtime]System.Version)
		IL_0029: newobj instance void class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version>::.ctor(object, native int)
		IL_002e: dup
		IL_002f: stsfld class [System.Runtime]System.Predicate`1<class [System.Runtime]System.Version> Verse.ModMetaData/'<>c'::'<>9__39_0'

		IL_0034: call bool Verse.GenCollection::Any<class [System.Runtime]System.Version>(class [System.Collections]System.Collections.Generic.List`1<!!0>, class [System.Runtime]System.Predicate`1<!!0>)
		IL_0039: ret
	} // end of method ModMetaData::get_MadeForNewerVersion

	.method public hidebysig specialname 
		instance class RimWorld.ExpansionDef get_Expansion () cil managed noinlining 
	{
		// Method begins at RVA 0xc1963
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance string Verse.ModMetaData::get_PackageId()
		IL_0006: call class RimWorld.ExpansionDef Verse.ModLister::GetExpansionWithIdentifier(string)
		IL_000b: ret
	} // end of method ModMetaData::get_Expansion

	.method public hidebysig specialname 
		instance string get_Name () cil managed noinlining 
	{
		// Method begins at RVA 0xc1970
		// Header size: 12
		// Code size: 29 (0x1d)
		.maxstack 1
		.locals init (
			[0] class RimWorld.ExpansionDef
		)

		IL_0000: ldarg.0
		IL_0001: call instance class RimWorld.ExpansionDef Verse.ModMetaData::get_Expansion()
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: brtrue.s IL_0016

		IL_000a: ldarg.0
		IL_000b: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0010: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
		IL_0015: ret

		IL_0016: ldloc.0
		IL_0017: ldfld string Verse.Def::label
		IL_001c: ret
	} // end of method ModMetaData::get_Name

	.method public hidebysig specialname 
		instance string get_ShortName () cil managed noinlining 
	{
		// Method begins at RVA 0xc1999
		// Header size: 1
		// Code size: 37 (0x25)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld string Verse.ModMetaData/ModMetaDataInternal::shortName
		IL_000b: call bool Verse.GenText::NullOrEmpty(string)
		IL_0010: brtrue.s IL_001e

		IL_0012: ldarg.0
		IL_0013: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0018: ldfld string Verse.ModMetaData/ModMetaDataInternal::shortName
		IL_001d: ret

		IL_001e: ldarg.0
		IL_001f: call instance string Verse.ModMetaData::get_Name()
		IL_0024: ret
	} // end of method ModMetaData::get_ShortName

	.method public hidebysig specialname 
		instance string get_Description () cil managed noinlining 
	{
		// Method begins at RVA 0xc19c0
		// Header size: 12
		// Code size: 55 (0x37)
		.maxstack 2
		.locals init (
			[0] class RimWorld.ExpansionDef
		)

		IL_0000: ldarg.0
		IL_0001: ldfld string Verse.ModMetaData::descriptionCached
		IL_0006: brtrue.s IL_0030

		IL_0008: ldarg.0
		IL_0009: call instance string Verse.ModMetaData::get_PackageId()
		IL_000e: call class RimWorld.ExpansionDef Verse.ModLister::GetExpansionWithIdentifier(string)
		IL_0013: stloc.0
		IL_0014: ldarg.0
		IL_0015: ldloc.0
		IL_0016: brtrue.s IL_0025

		IL_0018: ldarg.0
		IL_0019: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_001e: ldfld string Verse.ModMetaData/ModMetaDataInternal::description
		IL_0023: br.s IL_002b

		IL_0025: ldloc.0
		IL_0026: ldfld string Verse.Def::description

		IL_002b: stfld string Verse.ModMetaData::descriptionCached

		IL_0030: ldarg.0
		IL_0031: ldfld string Verse.ModMetaData::descriptionCached
		IL_0036: ret
	} // end of method ModMetaData::get_Description

	.method public hidebysig specialname 
		instance string get_AuthorsString () cil managed noinlining 
	{
		// Method begins at RVA 0xc1a03
		// Header size: 1
		// Code size: 14 (0xe)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> Verse.ModMetaData::get_Authors()
		IL_0006: ldc.i4.1
		IL_0007: ldc.i4.0
		IL_0008: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
		IL_000d: ret
	} // end of method ModMetaData::get_AuthorsString

	.method public hidebysig specialname 
		instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> get_Authors () cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = (
			01 00 24 56 65 72 73 65 2e 4d 6f 64 4d 65 74 61
			44 61 74 61 2b 3c 67 65 74 5f 41 75 74 68 6f 72
			73 3e 64 5f 5f 35 31 00 00
		)
		// Method begins at RVA 0xc1a12
		// Header size: 1
		// Code size: 15 (0xf)
		.maxstack 8

		IL_0000: ldc.i4.s -2
		IL_0002: newobj instance void Verse.ModMetaData/'<get_Authors>d__51'::.ctor(int32)
		IL_0007: dup
		IL_0008: ldarg.0
		IL_0009: stfld class Verse.ModMetaData Verse.ModMetaData/'<get_Authors>d__51'::'<>4__this'
		IL_000e: ret
	} // end of method ModMetaData::get_Authors

	.method public hidebysig specialname newslot virtual 
		instance string get_ModVersion () cil managed noinlining 
	{
		// Method begins at RVA 0xc1a22
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld string Verse.ModMetaData/ModMetaDataInternal::modVersion
		IL_000b: ret
	} // end of method ModMetaData::get_ModVersion

	.method public hidebysig specialname 
		instance string get_Url () cil managed noinlining 
	{
		// Method begins at RVA 0xc1a2f
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld string Verse.ModMetaData/ModMetaDataInternal::url
		IL_000b: ret
	} // end of method ModMetaData::get_Url

	.method public hidebysig specialname 
		instance uint32 get_SteamAppId () cil managed noinlining 
	{
		// Method begins at RVA 0xc1a3c
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld uint32 Verse.ModMetaData/ModMetaDataInternal::steamAppId
		IL_000b: ret
	} // end of method ModMetaData::get_SteamAppId

	.method public hidebysig specialname 
		instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> get_SupportedVersionsReadOnly () cil managed noinlining 
	{
		// Method begins at RVA 0xc1a49
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: callvirt instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData/ModMetaDataInternal::get_SupportedVersions()
		IL_000b: ret
	} // end of method ModMetaData::get_SupportedVersionsReadOnly

	.method private final hidebysig specialname newslot virtual 
		instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Version> Verse.Steam.WorkshopUploadable.get_SupportedVersions () cil managed noinlining 
	{
		.override method instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Version> Verse.Steam.WorkshopUploadable::get_SupportedVersions()
		// Method begins at RVA 0xc1a56
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData::get_SupportedVersionsReadOnly()
		IL_0006: ret
	} // end of method ModMetaData::Verse.Steam.WorkshopUploadable.get_SupportedVersions

	.method public hidebysig specialname 
		instance string get_PreviewImagePath () cil managed noinlining 
	{
		// Method begins at RVA 0xc1a5e
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::rootDirInt
		IL_0006: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_000b: ldstr "About"
		IL_0010: call string [System.Runtime]System.IO.Path::Combine(string, string)
		IL_0015: ldstr "Preview.png"
		IL_001a: call string Verse.GenFile::ResolveCaseInsensitiveFilePath(string, string)
		IL_001f: ret
	} // end of method ModMetaData::get_PreviewImagePath

	.method public hidebysig specialname 
		instance string get_ModIconImagePath () cil managed noinlining 
	{
		// Method begins at RVA 0xc1a7f
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::rootDirInt
		IL_0006: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_000b: ldstr "About"
		IL_0010: call string [System.Runtime]System.IO.Path::Combine(string, string)
		IL_0015: ldstr "ModIcon.png"
		IL_001a: call string Verse.GenFile::ResolveCaseInsensitiveFilePath(string, string)
		IL_001f: ret
	} // end of method ModMetaData::get_ModIconImagePath

	.method public hidebysig specialname 
		instance bool get_Official () cil managed noinlining 
	{
		// Method begins at RVA 0xc1aa0
		// Header size: 1
		// Code size: 20 (0x14)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance bool Verse.ModMetaData::get_IsCoreMod()
		IL_0006: brtrue.s IL_0012

		IL_0008: ldarg.0
		IL_0009: call instance valuetype Verse.ContentSource Verse.ModMetaData::get_Source()
		IL_000e: ldc.i4.1
		IL_000f: ceq
		IL_0011: ret

		IL_0012: ldc.i4.1
		IL_0013: ret
	} // end of method ModMetaData::get_Official

	.method public hidebysig specialname 
		instance valuetype Verse.ContentSource get_Source () cil managed noinlining 
	{
		// Method begins at RVA 0xc1ab5
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld valuetype Verse.ContentSource Verse.ModMetaData::source
		IL_0006: ret
	} // end of method ModMetaData::get_Source

	.method public hidebysig specialname 
		instance string get_PackageId () cil managed noinlining 
	{
		// Method begins at RVA 0xc1abd
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld bool Verse.ModMetaData::appendPackageIdSteamPostfix
		IL_0006: brtrue.s IL_000f

		IL_0008: ldarg.0
		IL_0009: ldfld string Verse.ModMetaData::packageIdLowerCase
		IL_000e: ret

		IL_000f: ldarg.0
		IL_0010: ldfld string Verse.ModMetaData::packageIdLowerCase
		IL_0015: ldsfld string Verse.ModMetaData::SteamModPostfix
		IL_001a: call string [System.Runtime]System.String::Concat(string, string)
		IL_001f: ret
	} // end of method ModMetaData::get_PackageId

	.method public hidebysig specialname 
		instance string get_PackageIdNonUnique () cil managed noinlining 
	{
		// Method begins at RVA 0xc1ade
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld string Verse.ModMetaData::packageIdLowerCase
		IL_0006: ret
	} // end of method ModMetaData::get_PackageIdNonUnique

	.method public hidebysig specialname 
		instance string get_PackageIdPlayerFacing () cil managed noinlining 
	{
		// Method begins at RVA 0xc1ae6
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld string Verse.ModMetaData/ModMetaDataInternal::packageId
		IL_000b: ret
	} // end of method ModMetaData::get_PackageIdPlayerFacing

	.method public hidebysig specialname 
		instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> get_Dependencies () cil managed noinlining 
	{
		// Method begins at RVA 0xc1af3
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData/ModMetaDataInternal::modDependencies
		IL_000b: ret
	} // end of method ModMetaData::get_Dependencies

	.method public hidebysig specialname 
		instance class [System.Collections]System.Collections.Generic.List`1<string> get_LoadBefore () cil managed noinlining 
	{
		// Method begins at RVA 0xc1b00
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::loadBefore
		IL_000b: ret
	} // end of method ModMetaData::get_LoadBefore

	.method public hidebysig specialname 
		instance class [System.Collections]System.Collections.Generic.List`1<string> get_LoadAfter () cil managed noinlining 
	{
		// Method begins at RVA 0xc1b0d
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::loadAfter
		IL_000b: ret
	} // end of method ModMetaData::get_LoadAfter

	.method public hidebysig specialname 
		instance class [System.Collections]System.Collections.Generic.List`1<string> get_ForceLoadBefore () cil managed noinlining 
	{
		// Method begins at RVA 0xc1b1a
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::forceLoadBefore
		IL_000b: ret
	} // end of method ModMetaData::get_ForceLoadBefore

	.method public hidebysig specialname 
		instance class [System.Collections]System.Collections.Generic.List`1<string> get_ForceLoadAfter () cil managed noinlining 
	{
		// Method begins at RVA 0xc1b27
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::forceLoadAfter
		IL_000b: ret
	} // end of method ModMetaData::get_ForceLoadAfter

	.method public hidebysig specialname 
		instance class [System.Collections]System.Collections.Generic.List`1<string> get_IncompatibleWith () cil managed noinlining 
	{
		// Method begins at RVA 0xc1b34
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData/ModMetaDataInternal::incompatibleWith
		IL_000b: ret
	} // end of method ModMetaData::get_IncompatibleWith

	.method public hidebysig specialname 
		instance string get_ModIconPath () cil managed noinlining 
	{
		// Method begins at RVA 0xc1b41
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0006: ldfld string Verse.ModMetaData/ModMetaDataInternal::modIconPath
		IL_000b: ret
	} // end of method ModMetaData::get_ModIconPath

	.method public hidebysig 
		instance class [System.Collections]System.Collections.Generic.List`1<string> UnsatisfiedDependencies () cil managed noinlining 
	{
		// Method begins at RVA 0xc1b50
		// Header size: 12
		// Code size: 78 (0x4e)
		.maxstack 2
		.locals init (
			[0] int32,
			[1] class Verse.ModDependency
		)

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::unsatisfiedDepsList
		IL_0006: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Clear()
		IL_000b: ldc.i4.0
		IL_000c: stloc.0
		IL_000d: br.s IL_0039
		// loop start (head: IL_0039)
			IL_000f: ldarg.0
			IL_0010: call instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData::get_Dependencies()
			IL_0015: ldloc.0
			IL_0016: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::get_Item(int32)
			IL_001b: stloc.1
			IL_001c: ldloc.1
			IL_001d: callvirt instance bool Verse.ModRequirement::get_IsSatisfied()
			IL_0022: brtrue.s IL_0035

			IL_0024: ldarg.0
			IL_0025: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::unsatisfiedDepsList
			IL_002a: ldloc.1
			IL_002b: ldfld string Verse.ModRequirement::displayName
			IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

			IL_0035: ldloc.0
			IL_0036: ldc.i4.1
			IL_0037: add
			IL_0038: stloc.0

			IL_0039: ldloc.0
			IL_003a: ldarg.0
			IL_003b: call instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData::get_Dependencies()
			IL_0040: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency>::get_Count()
			IL_0045: blt.s IL_000f
		// end loop

		IL_0047: ldarg.0
		IL_0048: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::unsatisfiedDepsList
		IL_004d: ret
	} // end of method ModMetaData::UnsatisfiedDependencies

	.method public hidebysig specialname 
		instance bool get_HadIncorrectlyFormattedVersionInMetadata () cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0xc1baa
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld bool Verse.ModMetaData::'<HadIncorrectlyFormattedVersionInMetadata>k__BackingField'
		IL_0006: ret
	} // end of method ModMetaData::get_HadIncorrectlyFormattedVersionInMetadata

	.method public hidebysig specialname 
		instance void set_HadIncorrectlyFormattedVersionInMetadata (
			bool 'value'
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0xc1bb2
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: stfld bool Verse.ModMetaData::'<HadIncorrectlyFormattedVersionInMetadata>k__BackingField'
		IL_0007: ret
	} // end of method ModMetaData::set_HadIncorrectlyFormattedVersionInMetadata

	.method public hidebysig specialname 
		instance bool get_HadIncorrectlyFormattedPackageId () cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0xc1bbb
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld bool Verse.ModMetaData::'<HadIncorrectlyFormattedPackageId>k__BackingField'
		IL_0006: ret
	} // end of method ModMetaData::get_HadIncorrectlyFormattedPackageId

	.method public hidebysig specialname 
		instance void set_HadIncorrectlyFormattedPackageId (
			bool 'value'
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0xc1bc3
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: stfld bool Verse.ModMetaData::'<HadIncorrectlyFormattedPackageId>k__BackingField'
		IL_0007: ret
	} // end of method ModMetaData::set_HadIncorrectlyFormattedPackageId

	.method public hidebysig specialname rtspecialname 
		instance void .ctor (
			string localAbsPath,
			[opt] bool official
		) cil managed noinlining 
	{
		.param [2] = bool(false)
		// Method begins at RVA 0xc1bcc
		// Header size: 12
		// Code size: 85 (0x55)
		.maxstack 2

		IL_0000: ldarg.0
		IL_0001: ldc.i4.1
		IL_0002: stfld bool Verse.ModMetaData::enabled
		IL_0007: ldarg.0
		IL_0008: newobj instance void Verse.ModMetaData/ModMetaDataInternal::.ctor()
		IL_000d: stfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0012: ldarg.0
		IL_0013: ldsfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t::Invalid
		IL_0018: stfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t Verse.ModMetaData::publishedFileIdInt
		IL_001d: ldarg.0
		IL_001e: ldc.i4.1
		IL_001f: stfld bool Verse.ModMetaData::uploadBuildAssetPack
		IL_0024: ldarg.0
		IL_0025: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_002a: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::unsatisfiedDepsList
		IL_002f: ldarg.0
		IL_0030: call instance void [System.Runtime]System.Object::.ctor()
		IL_0035: ldarg.0
		IL_0036: ldarg.1
		IL_0037: newobj instance void [System.Runtime]System.IO.DirectoryInfo::.ctor(string)
		IL_003c: stfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::rootDirInt
		IL_0041: ldarg.0
		IL_0042: ldarg.2
		IL_0043: brtrue.s IL_0048

		IL_0045: ldc.i4.2
		IL_0046: br.s IL_0049

		IL_0048: ldc.i4.1

		IL_0049: stfld valuetype Verse.ContentSource Verse.ModMetaData::source
		IL_004e: ldarg.0
		IL_004f: call instance void Verse.ModMetaData::Init()
		IL_0054: ret
	} // end of method ModMetaData::.ctor

	.method public hidebysig specialname rtspecialname 
		instance void .ctor (
			class Verse.Steam.WorkshopItem workshopItem
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1c30
		// Header size: 12
		// Code size: 79 (0x4f)
		.maxstack 2

		IL_0000: ldarg.0
		IL_0001: ldc.i4.1
		IL_0002: stfld bool Verse.ModMetaData::enabled
		IL_0007: ldarg.0
		IL_0008: newobj instance void Verse.ModMetaData/ModMetaDataInternal::.ctor()
		IL_000d: stfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0012: ldarg.0
		IL_0013: ldsfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t::Invalid
		IL_0018: stfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t Verse.ModMetaData::publishedFileIdInt
		IL_001d: ldarg.0
		IL_001e: ldc.i4.1
		IL_001f: stfld bool Verse.ModMetaData::uploadBuildAssetPack
		IL_0024: ldarg.0
		IL_0025: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_002a: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::unsatisfiedDepsList
		IL_002f: ldarg.0
		IL_0030: call instance void [System.Runtime]System.Object::.ctor()
		IL_0035: ldarg.0
		IL_0036: ldarg.1
		IL_0037: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.Steam.WorkshopItem::get_Directory()
		IL_003c: stfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::rootDirInt
		IL_0041: ldarg.0
		IL_0042: ldc.i4.3
		IL_0043: stfld valuetype Verse.ContentSource Verse.ModMetaData::source
		IL_0048: ldarg.0
		IL_0049: call instance void Verse.ModMetaData::Init()
		IL_004e: ret
	} // end of method ModMetaData::.ctor

	.method public hidebysig 
		instance void UnsetPreviewImage () cil managed noinlining 
	{
		// Method begins at RVA 0xc1c8b
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: stfld class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::previewImage
		IL_0007: ret
	} // end of method ModMetaData::UnsetPreviewImage

	.method public hidebysig 
		instance bool SamePackageId (
			string otherPackageId,
			[opt] bool ignorePostfix
		) cil managed noinlining 
	{
		.param [2] = bool(false)
		// Method begins at RVA 0xc1c94
		// Header size: 1
		// Code size: 41 (0x29)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance string Verse.ModMetaData::get_PackageId()
		IL_0006: brtrue.s IL_000a

		IL_0008: ldc.i4.0
		IL_0009: ret

		IL_000a: ldarg.2
		IL_000b: brfalse.s IL_001b

		IL_000d: ldarg.0
		IL_000e: ldfld string Verse.ModMetaData::packageIdLowerCase
		IL_0013: ldarg.1
		IL_0014: ldc.i4.1
		IL_0015: callvirt instance bool [System.Runtime]System.String::Equals(string, valuetype [System.Runtime]System.StringComparison)
		IL_001a: ret

		IL_001b: ldarg.0
		IL_001c: call instance string Verse.ModMetaData::get_PackageId()
		IL_0021: ldarg.1
		IL_0022: ldc.i4.1
		IL_0023: callvirt instance bool [System.Runtime]System.String::Equals(string, valuetype [System.Runtime]System.StringComparison)
		IL_0028: ret
	} // end of method ModMetaData::SamePackageId

	.method public hidebysig 
		instance class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadFolder> LoadFoldersForVersion (
			string version
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1cbe
		// Header size: 1
		// Code size: 19 (0x13)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.ModLoadFolders Verse.ModMetaData::loadFolders
		IL_0006: dup
		IL_0007: brtrue.s IL_000c

		IL_0009: pop
		IL_000a: ldnull
		IL_000b: ret

		IL_000c: ldarg.1
		IL_000d: call instance class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadFolder> Verse.ModLoadFolders::FoldersForVersion(string)
		IL_0012: ret
	} // end of method ModMetaData::LoadFoldersForVersion

	.method public hidebysig 
		instance void Init () cil managed noinlining 
	{
		// Method begins at RVA 0xc1cd4
		// Header size: 12
		// Code size: 338 (0x152)
		.maxstack 5
		.locals init (
			[0] bool,
			[1] char,
			[2] string,
			[3] uint64
		)

		IL_0000: ldarg.0
		IL_0001: ldarg.0
		IL_0002: call instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_0007: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_000c: call valuetype [System.Runtime]System.ReadOnlySpan`1<char> [System.Runtime]System.String::op_Implicit(string)
		IL_0011: ldsfld char [System.Runtime]System.IO.Path::DirectorySeparatorChar
		IL_0016: stloc.1
		IL_0017: ldloca.s 1
		IL_0019: newobj instance void valuetype [System.Runtime]System.ReadOnlySpan`1<char>::.ctor(!0&)
		IL_001e: ldstr "About"
		IL_0023: call valuetype [System.Runtime]System.ReadOnlySpan`1<char> [System.Runtime]System.String::op_Implicit(string)
		IL_0028: call string [System.Runtime]System.String::Concat(valuetype [System.Runtime]System.ReadOnlySpan`1<char>, valuetype [System.Runtime]System.ReadOnlySpan`1<char>, valuetype [System.Runtime]System.ReadOnlySpan`1<char>)
		IL_002d: ldstr "About.xml"
		IL_0032: call string Verse.GenFile::ResolveCaseInsensitiveFilePath(string, string)
		IL_0037: ldc.i4.0
		IL_0038: call !!0 Verse.DirectXmlLoader::ItemFromXmlFile<class Verse.ModMetaData/ModMetaDataInternal>(string, bool)
		IL_003d: stfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0042: ldarg.0
		IL_0043: ldarg.0
		IL_0044: call instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_0049: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_004e: ldstr "LoadFolders.xml"
		IL_0053: call string Verse.GenFile::ResolveCaseInsensitiveFilePath(string, string)
		IL_0058: ldc.i4.0
		IL_0059: call !!0 Verse.DirectXmlLoader::ItemFromXmlFile<class Verse.ModLoadFolders>(string, bool)
		IL_005e: stfld class Verse.ModLoadFolders Verse.ModMetaData::loadFolders
		IL_0063: call bool Verse.ModLister::get_ShouldLogIssues()
		IL_0068: stloc.0
		IL_0069: ldarg.0
		IL_006a: ldarg.0
		IL_006b: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0070: ldarg.0
		IL_0071: call instance bool Verse.ModMetaData::get_OnSteamWorkshop()
		IL_0076: ldc.i4.0
		IL_0077: ceq
		IL_0079: ldloc.0
		IL_007a: and
		IL_007b: callvirt instance bool Verse.ModMetaData/ModMetaDataInternal::TryParseSupportedVersions(bool)
		IL_0080: ldc.i4.0
		IL_0081: ceq
		IL_0083: call instance void Verse.ModMetaData::set_HadIncorrectlyFormattedVersionInMetadata(bool)
		IL_0088: ldarg.0
		IL_0089: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_008e: ldfld string Verse.ModMetaData/ModMetaDataInternal::name
		IL_0093: call bool Verse.GenText::NullOrEmpty(string)
		IL_0098: brfalse.s IL_00d0

		IL_009a: ldarg.0
		IL_009b: call instance bool Verse.ModMetaData::get_OnSteamWorkshop()
		IL_00a0: brfalse.s IL_00bf

		IL_00a2: ldarg.0
		IL_00a3: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_00a8: ldstr "Workshop mod "
		IL_00ad: ldarg.0
		IL_00ae: call instance string Verse.ModMetaData::get_FolderName()
		IL_00b3: call string [System.Runtime]System.String::Concat(string, string)
		IL_00b8: stfld string Verse.ModMetaData/ModMetaDataInternal::name
		IL_00bd: br.s IL_00d0

		IL_00bf: ldarg.0
		IL_00c0: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_00c5: ldarg.0
		IL_00c6: call instance string Verse.ModMetaData::get_FolderName()
		IL_00cb: stfld string Verse.ModMetaData/ModMetaDataInternal::name

		IL_00d0: ldarg.0
		IL_00d1: ldarg.0
		IL_00d2: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_00d7: ldarg.0
		IL_00d8: call instance bool Verse.ModMetaData::get_Official()
		IL_00dd: ldarg.0
		IL_00de: call instance bool Verse.ModMetaData::get_OnSteamWorkshop()
		IL_00e3: ldc.i4.0
		IL_00e4: ceq
		IL_00e6: ldloc.0
		IL_00e7: and
		IL_00e8: callvirt instance bool Verse.ModMetaData/ModMetaDataInternal::TryParsePackageId(bool, bool)
		IL_00ed: ldc.i4.0
		IL_00ee: ceq
		IL_00f0: call instance void Verse.ModMetaData::set_HadIncorrectlyFormattedPackageId(bool)
		IL_00f5: ldarg.0
		IL_00f6: ldarg.0
		IL_00f7: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_00fc: ldfld string Verse.ModMetaData/ModMetaDataInternal::packageId
		IL_0101: callvirt instance string [System.Runtime]System.String::ToLower()
		IL_0106: stfld string Verse.ModMetaData::packageIdLowerCase
		IL_010b: ldarg.0
		IL_010c: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_0111: callvirt instance void Verse.ModMetaData/ModMetaDataInternal::InitVersionedData()
		IL_0116: ldarg.0
		IL_0117: ldfld class Verse.ModMetaData/ModMetaDataInternal Verse.ModMetaData::meta
		IL_011c: ldloc.0
		IL_011d: callvirt instance void Verse.ModMetaData/ModMetaDataInternal::ValidateDependencies(bool)
		IL_0122: ldarg.0
		IL_0123: call instance string Verse.ModMetaData::get_PublishedFileIdPath()
		IL_0128: stloc.2
		IL_0129: ldarg.0
		IL_012a: call instance string Verse.ModMetaData::get_PublishedFileIdPath()
		IL_012f: call bool [System.Runtime]System.IO.File::Exists(string)
		IL_0134: brfalse.s IL_0151

		IL_0136: ldloc.2
		IL_0137: call string [System.Runtime]System.IO.File::ReadAllText(string)
		IL_013c: ldloca.s 3
		IL_013e: call bool [System.Runtime]System.UInt64::TryParse(string, uint64&)
		IL_0143: brfalse.s IL_0151

		IL_0145: ldarg.0
		IL_0146: ldloc.3
		IL_0147: newobj instance void [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t::.ctor(uint64)
		IL_014c: stfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t Verse.ModMetaData::publishedFileIdInt

		IL_0151: ret
	} // end of method ModMetaData::Init

	.method public hidebysig 
		instance void DeleteContent () cil managed noinlining 
	{
		// Method begins at RVA 0xc1e32
		// Header size: 1
		// Code size: 18 (0x12)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::rootDirInt
		IL_0006: ldc.i4.1
		IL_0007: callvirt instance void [System.Runtime]System.IO.DirectoryInfo::Delete(bool)
		IL_000c: call void Verse.ModLister::RebuildModList()
		IL_0011: ret
	} // end of method ModMetaData::DeleteContent

	.method public hidebysig specialname 
		instance bool get_OnSteamWorkshop () cil managed noinlining 
	{
		// Method begins at RVA 0xc1e45
		// Header size: 1
		// Code size: 10 (0xa)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld valuetype Verse.ContentSource Verse.ModMetaData::source
		IL_0006: ldc.i4.3
		IL_0007: ceq
		IL_0009: ret
	} // end of method ModMetaData::get_OnSteamWorkshop

	.method public hidebysig specialname 
		instance string get_PublishedFileIdPath () cil managed noinlining 
	{
		// Method begins at RVA 0xc1e50
		// Header size: 12
		// Code size: 68 (0x44)
		.maxstack 4

		IL_0000: ldc.i4.5
		IL_0001: newarr [System.Runtime]System.String
		IL_0006: dup
		IL_0007: ldc.i4.0
		IL_0008: ldarg.0
		IL_0009: ldfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::rootDirInt
		IL_000e: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_0013: stelem.ref
		IL_0014: dup
		IL_0015: ldc.i4.1
		IL_0016: ldsflda char [System.Runtime]System.IO.Path::DirectorySeparatorChar
		IL_001b: call instance string [System.Runtime]System.Char::ToString()
		IL_0020: stelem.ref
		IL_0021: dup
		IL_0022: ldc.i4.2
		IL_0023: ldstr "About"
		IL_0028: stelem.ref
		IL_0029: dup
		IL_002a: ldc.i4.3
		IL_002b: ldsflda char [System.Runtime]System.IO.Path::DirectorySeparatorChar
		IL_0030: call instance string [System.Runtime]System.Char::ToString()
		IL_0035: stelem.ref
		IL_0036: dup
		IL_0037: ldc.i4.4
		IL_0038: ldstr "PublishedFileId.txt"
		IL_003d: stelem.ref
		IL_003e: call string [System.Runtime]System.String::Concat(string[])
		IL_0043: ret
	} // end of method ModMetaData::get_PublishedFileIdPath

	.method public final hidebysig newslot virtual 
		instance void PrepareForWorkshopUpload () cil managed noinlining 
	{
		// Method begins at RVA 0x2c4d
		// Header size: 1
		// Code size: 1 (0x1)
		.maxstack 8

		IL_0000: ret
	} // end of method ModMetaData::PrepareForWorkshopUpload

	.method public final hidebysig newslot virtual 
		instance bool CanToUploadToWorkshop () cil managed noinlining 
	{
		// Method begins at RVA 0xc1ea0
		// Header size: 1
		// Code size: 38 (0x26)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance bool Verse.ModMetaData::get_Official()
		IL_0006: brfalse.s IL_000a

		IL_0008: ldc.i4.0
		IL_0009: ret

		IL_000a: ldarg.0
		IL_000b: call instance valuetype Verse.ContentSource Verse.ModMetaData::get_Source()
		IL_0010: ldc.i4.2
		IL_0011: beq.s IL_0015

		IL_0013: ldc.i4.0
		IL_0014: ret

		IL_0015: ldarg.0
		IL_0016: call instance class Verse.Steam.WorkshopItemHook Verse.ModMetaData::GetWorkshopItemHook()
		IL_001b: callvirt instance bool Verse.Steam.WorkshopItemHook::get_MayHaveAuthorNotCurrentUser()
		IL_0020: brfalse.s IL_0024

		IL_0022: ldc.i4.0
		IL_0023: ret

		IL_0024: ldc.i4.1
		IL_0025: ret
	} // end of method ModMetaData::CanToUploadToWorkshop

	.method public final hidebysig newslot virtual 
		instance valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t GetPublishedFileId () cil managed noinlining 
	{
		// Method begins at RVA 0xc1ec7
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t Verse.ModMetaData::publishedFileIdInt
		IL_0006: ret
	} // end of method ModMetaData::GetPublishedFileId

	.method public final hidebysig newslot virtual 
		instance void SetPublishedFileId (
			valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t newPfid
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1ecf
		// Header size: 1
		// Code size: 47 (0x2f)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t Verse.ModMetaData::publishedFileIdInt
		IL_0006: ldarg.1
		IL_0007: call bool [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t::op_Equality(valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t, valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t)
		IL_000c: brfalse.s IL_000f

		IL_000e: ret

		IL_000f: ldarg.0
		IL_0010: ldarg.1
		IL_0011: stfld valuetype [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t Verse.ModMetaData::publishedFileIdInt
		IL_0016: ldarg.0
		IL_0017: call instance string Verse.ModMetaData::get_PublishedFileIdPath()
		IL_001c: ldarga.s newPfid
		IL_001e: constrained. [com.rlabrecque.steamworks.net]Steamworks.PublishedFileId_t
		IL_0024: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_0029: call void [System.Runtime]System.IO.File::WriteAllText(string, string)
		IL_002e: ret
	} // end of method ModMetaData::SetPublishedFileId

	.method public final hidebysig newslot virtual 
		instance string GetWorkshopName () cil managed noinlining 
	{
		// Method begins at RVA 0xc1eff
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance string Verse.ModMetaData::get_Name()
		IL_0006: ret
	} // end of method ModMetaData::GetWorkshopName

	.method public final hidebysig newslot virtual 
		instance string GetWorkshopDescription () cil managed noinlining 
	{
		// Method begins at RVA 0xc1f07
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance string Verse.ModMetaData::get_Description()
		IL_0006: ret
	} // end of method ModMetaData::GetWorkshopDescription

	.method public final hidebysig newslot virtual 
		instance string GetWorkshopPreviewImagePath () cil managed noinlining 
	{
		// Method begins at RVA 0xc1f0f
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance string Verse.ModMetaData::get_PreviewImagePath()
		IL_0006: ret
	} // end of method ModMetaData::GetWorkshopPreviewImagePath

	.method public final hidebysig newslot virtual 
		instance class [System.Runtime]System.Collections.Generic.IList`1<string> GetWorkshopTags () cil managed noinlining 
	{
		// Method begins at RVA 0xc1f17
		// Header size: 1
		// Code size: 42 (0x2a)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld bool Verse.ModMetaData::translationMod
		IL_0006: brtrue.s IL_0019

		IL_0008: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_000d: dup
		IL_000e: ldstr "Mod"
		IL_0013: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0018: ret

		IL_0019: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_001e: dup
		IL_001f: ldstr "Translation"
		IL_0024: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0029: ret
	} // end of method ModMetaData::GetWorkshopTags

	.method public final hidebysig newslot virtual 
		instance class [System.Runtime]System.IO.DirectoryInfo GetWorkshopUploadDirectory () cil managed noinlining 
	{
		// Method begins at RVA 0xc1f42
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::workshopUploadDirectoryOverride
		IL_0006: dup
		IL_0007: brtrue.s IL_0010

		IL_0009: pop
		IL_000a: ldarg.0
		IL_000b: call instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()

		IL_0010: ret
	} // end of method ModMetaData::GetWorkshopUploadDirectory

	.method public final hidebysig newslot virtual 
		instance class Verse.Steam.WorkshopItemHook GetWorkshopItemHook () cil managed noinlining 
	{
		// Method begins at RVA 0xc1f54
		// Header size: 1
		// Code size: 27 (0x1b)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class Verse.Steam.WorkshopItemHook Verse.ModMetaData::workshopHookInt
		IL_0006: brtrue.s IL_0014

		IL_0008: ldarg.0
		IL_0009: ldarg.0
		IL_000a: newobj instance void Verse.Steam.WorkshopItemHook::.ctor(class Verse.Steam.WorkshopUploadable)
		IL_000f: stfld class Verse.Steam.WorkshopItemHook Verse.ModMetaData::workshopHookInt

		IL_0014: ldarg.0
		IL_0015: ldfld class Verse.Steam.WorkshopItemHook Verse.ModMetaData::workshopHookInt
		IL_001a: ret
	} // end of method ModMetaData::GetWorkshopItemHook

	.method public hidebysig 
		instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModRequirement> GetRequirements () cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = (
			01 00 29 56 65 72 73 65 2e 4d 6f 64 4d 65 74 61
			44 61 74 61 2b 3c 47 65 74 52 65 71 75 69 72 65
			6d 65 6e 74 73 3e 64 5f 5f 31 32 32 00 00
		)
		// Method begins at RVA 0xc1f70
		// Header size: 1
		// Code size: 15 (0xf)
		.maxstack 8

		IL_0000: ldc.i4.s -2
		IL_0002: newobj instance void Verse.ModMetaData/'<GetRequirements>d__122'::.ctor(int32)
		IL_0007: dup
		IL_0008: ldarg.0
		IL_0009: stfld class Verse.ModMetaData Verse.ModMetaData/'<GetRequirements>d__122'::'<>4__this'
		IL_000e: ret
	} // end of method ModMetaData::GetRequirements

	.method public hidebysig virtual 
		instance int32 GetHashCode () cil managed noinlining 
	{
		// Method begins at RVA 0xc1f80
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance string Verse.ModMetaData::get_PackageId()
		IL_0006: callvirt instance int32 [System.Runtime]System.Object::GetHashCode()
		IL_000b: ret
	} // end of method ModMetaData::GetHashCode

	.method public hidebysig virtual 
		instance string ToString () cil managed noinlining 
	{
		// Method begins at RVA 0xc1f8d
		// Header size: 1
		// Code size: 54 (0x36)
		.maxstack 8

		IL_0000: ldc.i4.5
		IL_0001: newarr [System.Runtime]System.String
		IL_0006: dup
		IL_0007: ldc.i4.0
		IL_0008: ldstr "["
		IL_000d: stelem.ref
		IL_000e: dup
		IL_000f: ldc.i4.1
		IL_0010: ldarg.0
		IL_0011: call instance string Verse.ModMetaData::get_PackageIdPlayerFacing()
		IL_0016: stelem.ref
		IL_0017: dup
		IL_0018: ldc.i4.2
		IL_0019: ldstr "|"
		IL_001e: stelem.ref
		IL_001f: dup
		IL_0020: ldc.i4.3
		IL_0021: ldarg.0
		IL_0022: call instance string Verse.ModMetaData::get_Name()
		IL_0027: stelem.ref
		IL_0028: dup
		IL_0029: ldc.i4.4
		IL_002a: ldstr "]"
		IL_002f: stelem.ref
		IL_0030: call string [System.Runtime]System.String::Concat(string[])
		IL_0035: ret
	} // end of method ModMetaData::ToString

	.method public hidebysig 
		instance string ToStringLong () cil managed noinlining 
	{
		// Method begins at RVA 0xc1fc4
		// Header size: 1
		// Code size: 33 (0x21)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance string Verse.ModMetaData::get_PackageIdPlayerFacing()
		IL_0006: ldstr "("
		IL_000b: ldarg.0
		IL_000c: call instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_0011: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_0016: ldstr ")"
		IL_001b: call string [System.Runtime]System.String::Concat(string, string, string, string)
		IL_0020: ret
	} // end of method ModMetaData::ToStringLong

	.method public hidebysig specialname rtspecialname static 
		void .cctor () cil managed noinlining 
	{
		// Method begins at RVA 0xc1fe6
		// Header size: 1
		// Code size: 45 (0x2d)
		.maxstack 8

		IL_0000: ldstr "_steam"
		IL_0005: stsfld string Verse.ModMetaData::SteamModPostfix
		IL_000a: ldstr "UI/Icons/Options/OptionsMod"
		IL_000f: newobj instance void Verse.CachedTexture::.ctor(string)
		IL_0014: stsfld class Verse.CachedTexture Verse.ModMetaData::ModIcon
		IL_0019: ldc.i4.1
		IL_001a: newarr [System.Runtime]System.String
		IL_001f: dup
		IL_0020: ldc.i4.0
		IL_0021: ldstr " and "
		IL_0026: stelem.ref
		IL_0027: stsfld string[] Verse.ModMetaData::AndToken
		IL_002c: ret
	} // end of method ModMetaData::.cctor

	// Properties
	.property instance class [UnityStubs]UnityEngine.Texture2D PreviewImage()
	{
		.get instance class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::get_PreviewImage()
	}
	.property instance class [UnityStubs]UnityEngine.Texture2D Icon()
	{
		.get instance class [UnityStubs]UnityEngine.Texture2D Verse.ModMetaData::get_Icon()
	}
	.property instance string FolderName()
	{
		.get instance string Verse.ModMetaData::get_FolderName()
	}
	.property instance class [System.Runtime]System.IO.DirectoryInfo RootDir()
	{
		.get instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
	}
	.property instance bool IsCoreMod()
	{
		.get instance bool Verse.ModMetaData::get_IsCoreMod()
	}
	.property instance bool Active()
	{
		.get instance bool Verse.ModMetaData::get_Active()
		.set instance void Verse.ModMetaData::set_Active(bool)
	}
	.property instance bool VersionCompatible()
	{
		.get instance bool Verse.ModMetaData::get_VersionCompatible()
	}
	.property instance bool MadeForNewerVersion()
	{
		.get instance bool Verse.ModMetaData::get_MadeForNewerVersion()
	}
	.property instance class RimWorld.ExpansionDef Expansion()
	{
		.get instance class RimWorld.ExpansionDef Verse.ModMetaData::get_Expansion()
	}
	.property instance string Name()
	{
		.get instance string Verse.ModMetaData::get_Name()
	}
	.property instance string ShortName()
	{
		.get instance string Verse.ModMetaData::get_ShortName()
	}
	.property instance string Description()
	{
		.get instance string Verse.ModMetaData::get_Description()
	}
	.property instance string AuthorsString()
	{
		.get instance string Verse.ModMetaData::get_AuthorsString()
	}
	.property instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> Authors()
	{
		.get instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> Verse.ModMetaData::get_Authors()
	}
	.property instance string ModVersion()
	{
		.get instance string Verse.ModMetaData::get_ModVersion()
	}
	.property instance string Url()
	{
		.get instance string Verse.ModMetaData::get_Url()
	}
	.property instance uint32 SteamAppId()
	{
		.get instance uint32 Verse.ModMetaData::get_SteamAppId()
	}
	.property instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> SupportedVersionsReadOnly()
	{
		.get instance class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Version> Verse.ModMetaData::get_SupportedVersionsReadOnly()
	}
	.property instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Version> Verse.Steam.WorkshopUploadable.SupportedVersions()
	{
		.get instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Version> Verse.ModMetaData::Verse.Steam.WorkshopUploadable.get_SupportedVersions()
	}
	.property instance string PreviewImagePath()
	{
		.get instance string Verse.ModMetaData::get_PreviewImagePath()
	}
	.property instance string ModIconImagePath()
	{
		.get instance string Verse.ModMetaData::get_ModIconImagePath()
	}
	.property instance bool Official()
	{
		.get instance bool Verse.ModMetaData::get_Official()
	}
	.property instance valuetype Verse.ContentSource Source()
	{
		.get instance valuetype Verse.ContentSource Verse.ModMetaData::get_Source()
	}
	.property instance string PackageId()
	{
		.get instance string Verse.ModMetaData::get_PackageId()
	}
	.property instance string PackageIdNonUnique()
	{
		.get instance string Verse.ModMetaData::get_PackageIdNonUnique()
	}
	.property instance string PackageIdPlayerFacing()
	{
		.get instance string Verse.ModMetaData::get_PackageIdPlayerFacing()
	}
	.property instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Dependencies()
	{
		.get instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData::get_Dependencies()
	}
	.property instance class [System.Collections]System.Collections.Generic.List`1<string> LoadBefore()
	{
		.get instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadBefore()
	}
	.property instance class [System.Collections]System.Collections.Generic.List`1<string> LoadAfter()
	{
		.get instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadAfter()
	}
	.property instance class [System.Collections]System.Collections.Generic.List`1<string> ForceLoadBefore()
	{
		.get instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
	}
	.property instance class [System.Collections]System.Collections.Generic.List`1<string> ForceLoadAfter()
	{
		.get instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
	}
	.property instance class [System.Collections]System.Collections.Generic.List`1<string> IncompatibleWith()
	{
		.get instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_IncompatibleWith()
	}
	.property instance string ModIconPath()
	{
		.get instance string Verse.ModMetaData::get_ModIconPath()
	}
	.property instance bool HadIncorrectlyFormattedVersionInMetadata()
	{
		.get instance bool Verse.ModMetaData::get_HadIncorrectlyFormattedVersionInMetadata()
		.set instance void Verse.ModMetaData::set_HadIncorrectlyFormattedVersionInMetadata(bool)
	}
	.property instance bool HadIncorrectlyFormattedPackageId()
	{
		.get instance bool Verse.ModMetaData::get_HadIncorrectlyFormattedPackageId()
		.set instance void Verse.ModMetaData::set_HadIncorrectlyFormattedPackageId(bool)
	}
	.property instance bool OnSteamWorkshop()
	{
		.get instance bool Verse.ModMetaData::get_OnSteamWorkshop()
	}
	.property instance string PublishedFileIdPath()
	{
		.get instance string Verse.ModMetaData::get_PublishedFileIdPath()
	}

} // end of class Verse.ModMetaData
