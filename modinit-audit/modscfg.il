// IL code: Assembly-CSharp
.class public auto ansi abstract sealed Verse.ModsConfig
	extends [System.Runtime]System.Object
{
	// Nested Types
	.class nested public auto ansi beforefieldinit ModsConfigData
		extends [System.Runtime]System.Object
	{
		// Fields
		.field public string version
		.custom instance void Verse.LoadAliasAttribute::.ctor(string) = (
			01 00 0b 62 75 69 6c 64 4e 75 6d 62 65 72 00 00
		)
		.field public class [System.Collections]System.Collections.Generic.List`1<string> activeMods
		.field public class [System.Collections]System.Collections.Generic.List`1<string> knownExpansions

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed noinlining 
		{
			// Method begins at RVA 0xc4f5c
			// Header size: 1
			// Code size: 29 (0x1d)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
			IL_0006: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_000b: ldarg.0
			IL_000c: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
			IL_0011: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::knownExpansions
			IL_0016: ldarg.0
			IL_0017: call instance void [System.Runtime]System.Object::.ctor()
			IL_001c: ret
		} // end of method ModsConfigData::.ctor

	} // end of class ModsConfigData

	.class nested public auto ansi sealed serializable beforefieldinit '<>c'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public static initonly class Verse.ModsConfig/'<>c' '<>9'
		.field public static class [System.Runtime]System.Func`2<string, string> '<>9__29_0'
		.field public static class [System.Runtime]System.Func`2<string, bool> '<>9__29_1'
		.field public static class [System.Runtime]System.Func`2<string, bool> '<>9__45_0'
		.field public static class [System.Runtime]System.Action '<>9__50_0'

		// Methods
		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0xc4f7a
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void Verse.ModsConfig/'<>c'::.ctor()
			IL_0005: stsfld class Verse.ModsConfig/'<>c' Verse.ModsConfig/'<>c'::'<>9'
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
			instance int32 '<.cctor>b__27_0' (
				string x
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4f86
			// Header size: 1
			// Code size: 12 (0xc)
			.maxstack 8

			IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::ExpansionsInReleaseOrder
			IL_0005: ldarg.1
			IL_0006: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
			IL_000b: ret
		} // end of method '<>c'::'<.cctor>b__27_0'

		.method public hidebysig 
			instance string '<TryGetCommandLineModList>b__29_0' (
				string s
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc342b
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance string [System.Runtime]System.String::Trim()
			IL_0006: ret
		} // end of method '<>c'::'<TryGetCommandLineModList>b__29_0'

		.method public hidebysig 
			instance bool '<TryGetCommandLineModList>b__29_1' (
				string s
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4f93
			// Header size: 1
			// Code size: 10 (0xa)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_0006: ldc.i4.0
			IL_0007: cgt
			IL_0009: ret
		} // end of method '<>c'::'<TryGetCommandLineModList>b__29_1'

		.method public hidebysig 
			instance bool '<SetActiveToList>b__45_0' (
				string mod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4f9e
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldc.i4.0
			IL_0002: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_0007: ldnull
			IL_0008: cgt.un
			IL_000a: ret
		} // end of method '<>c'::'<SetActiveToList>b__45_0'

		.method public hidebysig 
			instance void '<RestartFromChangedMods>b__50_0' () cil managed noinlining 
		{
			// Method begins at RVA 0xc4faa
			// Header size: 1
			// Code size: 6 (0x6)
			.maxstack 8

			IL_0000: call void Verse.GenCommandLine::Restart()
			IL_0005: ret
		} // end of method '<>c'::'<RestartFromChangedMods>b__50_0'

	} // end of class <>c

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass27_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public string packageId

		// Methods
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
		} // end of method '<>c__DisplayClass27_0'::.ctor

		.method public hidebysig 
			instance bool '<.cctor>b__1' (
				class Verse.ModMetaData m
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4fb1
			// Header size: 1
			// Code size: 18 (0x12)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance string Verse.ModMetaData::get_FolderName()
			IL_0006: ldarg.0
			IL_0007: ldfld string Verse.ModsConfig/'<>c__DisplayClass27_0'::packageId
			IL_000c: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_0011: ret
		} // end of method '<>c__DisplayClass27_0'::'<.cctor>b__1'

	} // end of class <>c__DisplayClass27_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass30_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public string id

		// Methods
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
		} // end of method '<>c__DisplayClass30_0'::.ctor

		.method public hidebysig 
			instance bool '<ApplyCommandLineModList>b__0' (
				class Verse.ModMetaData m
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4fc4
			// Header size: 1
			// Code size: 18 (0x12)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance string Verse.ModMetaData::get_FolderName()
			IL_0006: ldarg.0
			IL_0007: ldfld string Verse.ModsConfig/'<>c__DisplayClass30_0'::id
			IL_000c: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_0011: ret
		} // end of method '<>c__DisplayClass30_0'::'<ApplyCommandLineModList>b__0'

	} // end of class <>c__DisplayClass30_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass51_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> mods

		// Methods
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
		} // end of method '<>c__DisplayClass51_0'::.ctor

	} // end of class <>c__DisplayClass51_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass51_1'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public int32 index
		.field public class Verse.ModsConfig/'<>c__DisplayClass51_0' 'CS$<>8__locals1'

		// Methods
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
		} // end of method '<>c__DisplayClass51_1'::.ctor

		.method public hidebysig 
			instance bool '<GetModWarnings>b__0' (
				class Verse.ModMetaData beforeMod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4fd7
			// Header size: 1
			// Code size: 26 (0x1a)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class Verse.ModsConfig/'<>c__DisplayClass51_0' Verse.ModsConfig/'<>c__DisplayClass51_1'::'CS$<>8__locals1'
			IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass51_0'::mods
			IL_000b: ldarg.1
			IL_000c: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
			IL_0011: ldarg.0
			IL_0012: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass51_1'::index
			IL_0017: clt
			IL_0019: ret
		} // end of method '<>c__DisplayClass51_1'::'<GetModWarnings>b__0'

		.method public hidebysig 
			instance bool '<GetModWarnings>b__1' (
				class Verse.ModMetaData beforeMod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4fd7
			// Header size: 1
			// Code size: 26 (0x1a)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class Verse.ModsConfig/'<>c__DisplayClass51_0' Verse.ModsConfig/'<>c__DisplayClass51_1'::'CS$<>8__locals1'
			IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass51_0'::mods
			IL_000b: ldarg.1
			IL_000c: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
			IL_0011: ldarg.0
			IL_0012: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass51_1'::index
			IL_0017: clt
			IL_0019: ret
		} // end of method '<>c__DisplayClass51_1'::'<GetModWarnings>b__1'

		.method public hidebysig 
			instance bool '<GetModWarnings>b__2' (
				class Verse.ModMetaData afterMod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4ff2
			// Header size: 1
			// Code size: 26 (0x1a)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class Verse.ModsConfig/'<>c__DisplayClass51_0' Verse.ModsConfig/'<>c__DisplayClass51_1'::'CS$<>8__locals1'
			IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass51_0'::mods
			IL_000b: ldarg.1
			IL_000c: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
			IL_0011: ldarg.0
			IL_0012: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass51_1'::index
			IL_0017: cgt
			IL_0019: ret
		} // end of method '<>c__DisplayClass51_1'::'<GetModWarnings>b__2'

		.method public hidebysig 
			instance bool '<GetModWarnings>b__3' (
				class Verse.ModMetaData afterMod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc4ff2
			// Header size: 1
			// Code size: 26 (0x1a)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class Verse.ModsConfig/'<>c__DisplayClass51_0' Verse.ModsConfig/'<>c__DisplayClass51_1'::'CS$<>8__locals1'
			IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass51_0'::mods
			IL_000b: ldarg.1
			IL_000c: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
			IL_0011: ldarg.0
			IL_0012: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass51_1'::index
			IL_0017: cgt
			IL_0019: ret
		} // end of method '<>c__DisplayClass51_1'::'<GetModWarnings>b__3'

	} // end of class <>c__DisplayClass51_1

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass52_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> mods
		.field public int32 index

		// Methods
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
		} // end of method '<>c__DisplayClass52_0'::.ctor

		.method public hidebysig 
			instance bool '<ModHasAnyOrderingIssues>b__0' (
				class Verse.ModMetaData beforeMod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc500d
			// Header size: 1
			// Code size: 21 (0x15)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass52_0'::mods
			IL_0006: ldarg.1
			IL_0007: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
			IL_000c: ldarg.0
			IL_000d: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass52_0'::index
			IL_0012: clt
			IL_0014: ret
		} // end of method '<>c__DisplayClass52_0'::'<ModHasAnyOrderingIssues>b__0'

		.method public hidebysig 
			instance bool '<ModHasAnyOrderingIssues>b__1' (
				class Verse.ModMetaData afterMod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc5023
			// Header size: 1
			// Code size: 21 (0x15)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass52_0'::mods
			IL_0006: ldarg.1
			IL_0007: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
			IL_000c: ldarg.0
			IL_000d: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass52_0'::index
			IL_0012: cgt
			IL_0014: ret
		} // end of method '<>c__DisplayClass52_0'::'<ModHasAnyOrderingIssues>b__1'

	} // end of class <>c__DisplayClass52_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass54_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public string before

		// Methods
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
		} // end of method '<>c__DisplayClass54_0'::.ctor

		.method public hidebysig 
			instance bool '<TrySortMods>b__0' (
				class Verse.ModMetaData m
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc5039
			// Header size: 1
			// Code size: 14 (0xe)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldarg.0
			IL_0002: ldfld string Verse.ModsConfig/'<>c__DisplayClass54_0'::before
			IL_0007: ldc.i4.1
			IL_0008: callvirt instance bool Verse.ModMetaData::SamePackageId(string, bool)
			IL_000d: ret
		} // end of method '<>c__DisplayClass54_0'::'<TrySortMods>b__0'

	} // end of class <>c__DisplayClass54_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass54_1'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public string after

		// Methods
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
		} // end of method '<>c__DisplayClass54_1'::.ctor

		.method public hidebysig 
			instance bool '<TrySortMods>b__1' (
				class Verse.ModMetaData m
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc5048
			// Header size: 1
			// Code size: 14 (0xe)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldarg.0
			IL_0002: ldfld string Verse.ModsConfig/'<>c__DisplayClass54_1'::after
			IL_0007: ldc.i4.1
			IL_0008: callvirt instance bool Verse.ModMetaData::SamePackageId(string, bool)
			IL_000d: ret
		} // end of method '<>c__DisplayClass54_1'::'<TrySortMods>b__1'

	} // end of class <>c__DisplayClass54_1


	// Fields
	.field public static class Verse.ModsConfig/ModsConfigData data
	.field public static bool royaltyActive
	.field public static bool ideologyActive
	.field public static bool biotechActive
	.field public static bool anomalyActive
	.field public static bool odysseyActive
	.field public static class [System.Collections]System.Collections.Generic.HashSet`1<string> activeModsHashSet
	.field public static class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> activeModsInLoadOrderCached
	.field public static bool activeModsInLoadOrderCachedDirty
	.field public static class [System.Collections]System.Collections.Generic.List`1<string> newKnownExpansions
	.field public static initonly string Core
	.field public static initonly class [System.Collections]System.Collections.Generic.List`1<string> ExpansionsInReleaseOrder
	.field public static bool commandLineModList

	// Methods
	.method public hidebysig specialname static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> get_ActiveModsInLoadOrder () cil managed noinlining 
	{
		// Method begins at RVA 0xc37bc
		// Header size: 12
		// Code size: 92 (0x5c)
		.maxstack 3
		.locals init (
			[0] int32
		)

		IL_0000: call void Verse.ModLister::EnsureInit()
		IL_0005: ldsfld bool Verse.ModsConfig::activeModsInLoadOrderCachedDirty
		IL_000a: brfalse.s IL_0056

		IL_000c: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig::activeModsInLoadOrderCached
		IL_0011: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Clear()
		IL_0016: ldc.i4.0
		IL_0017: stloc.0
		IL_0018: br.s IL_003e
		// loop start (head: IL_003e)
			IL_001a: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig::activeModsInLoadOrderCached
			IL_001f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_0024: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_0029: ldloc.0
			IL_002a: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_002f: ldc.i4.0
			IL_0030: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_0035: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Add(!0)
			IL_003a: ldloc.0
			IL_003b: ldc.i4.1
			IL_003c: add
			IL_003d: stloc.0

			IL_003e: ldloc.0
			IL_003f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_0044: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_0049: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
			IL_004e: blt.s IL_001a
		// end loop

		IL_0050: ldc.i4.0
		IL_0051: stsfld bool Verse.ModsConfig::activeModsInLoadOrderCachedDirty

		IL_0056: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig::activeModsInLoadOrderCached
		IL_005b: ret
	} // end of method ModsConfig::get_ActiveModsInLoadOrder

	.method public hidebysig specialname static 
		class RimWorld.ExpansionDef get_LastInstalledExpansion () cil managed noinlining 
	{
		// Method begins at RVA 0xc3824
		// Header size: 12
		// Code size: 74 (0x4a)
		.maxstack 2
		.locals init (
			[0] int32,
			[1] class RimWorld.ExpansionDef
		)

		IL_0000: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0005: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::knownExpansions
		IL_000a: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
		IL_000f: ldc.i4.1
		IL_0010: sub
		IL_0011: stloc.0
		IL_0012: br.s IL_0044
		// loop start (head: IL_0044)
			IL_0014: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_0019: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::knownExpansions
			IL_001e: ldloc.0
			IL_001f: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_0024: call class RimWorld.ExpansionDef Verse.ModLister::GetExpansionWithIdentifier(string)
			IL_0029: stloc.1
			IL_002a: ldloc.1
			IL_002b: brfalse.s IL_0040

			IL_002d: ldloc.1
			IL_002e: ldfld bool RimWorld.ExpansionDef::isCore
			IL_0033: brtrue.s IL_0040

			IL_0035: ldloc.1
			IL_0036: callvirt instance valuetype RimWorld.ExpansionStatus RimWorld.ExpansionDef::get_Status()
			IL_003b: ldc.i4.2
			IL_003c: beq.s IL_0040

			IL_003e: ldloc.1
			IL_003f: ret

			IL_0040: ldloc.0
			IL_0041: ldc.i4.1
			IL_0042: sub
			IL_0043: stloc.0

			IL_0044: ldloc.0
			IL_0045: ldc.i4.0
			IL_0046: bge.s IL_0014
		// end loop

		IL_0048: ldnull
		IL_0049: ret
	} // end of method ModsConfig::get_LastInstalledExpansion

	.method public hidebysig specialname static 
		bool get_RoyaltyActive () cil managed noinlining 
	{
		// Method begins at RVA 0xc387a
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModsConfig::royaltyActive
		IL_0005: ret
	} // end of method ModsConfig::get_RoyaltyActive

	.method public hidebysig specialname static 
		bool get_IdeologyActive () cil managed noinlining 
	{
		// Method begins at RVA 0xc3881
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModsConfig::ideologyActive
		IL_0005: ret
	} // end of method ModsConfig::get_IdeologyActive

	.method public hidebysig specialname static 
		bool get_BiotechActive () cil managed noinlining 
	{
		// Method begins at RVA 0xc3888
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModsConfig::biotechActive
		IL_0005: ret
	} // end of method ModsConfig::get_BiotechActive

	.method public hidebysig specialname static 
		bool get_AnomalyActive () cil managed noinlining 
	{
		// Method begins at RVA 0xc388f
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModsConfig::anomalyActive
		IL_0005: ret
	} // end of method ModsConfig::get_AnomalyActive

	.method public hidebysig specialname static 
		bool get_OdysseyActive () cil managed noinlining 
	{
		// Method begins at RVA 0xc3896
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModsConfig::odysseyActive
		IL_0005: ret
	} // end of method ModsConfig::get_OdysseyActive

	.method public hidebysig specialname rtspecialname static 
		void .cctor () cil managed noinlining 
	{
		// Method begins at RVA 0xc38a0
		// Header size: 12
		// Code size: 1169 (0x491)
		.maxstack 4
		.locals init (
			[0] bool,
			[1] bool,
			[2] class [System.Collections]System.Collections.Generic.HashSet`1<string>,
			[3] class [System.Collections]System.Collections.Generic.List`1<string>,
			[4] bool,
			[5] int32,
			[6] int32,
			[7] int32,
			[8] class Verse.ModsConfig/'<>c__DisplayClass27_0',
			[9] class Verse.ModMetaData,
			[10] string,
			[11] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>,
			[12] class Verse.ModMetaData,
			[13] int32,
			[14] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[15] class Verse.ModMetaData,
			[16] int32,
			[17] string,
			[18] class Verse.ModMetaData,
			[19] int32
		)

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.HashSet`1<string>::.ctor()
		IL_0005: stsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.ModsConfig::activeModsHashSet
		IL_000a: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::.ctor()
		IL_000f: stsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig::activeModsInLoadOrderCached
		IL_0014: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_0019: stsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::newKnownExpansions
		IL_001e: ldstr "ludeon.rimworld"
		IL_0023: stsfld string Verse.ModsConfig::Core
		IL_0028: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_002d: dup
		IL_002e: ldstr "ludeon.rimworld.royalty"
		IL_0033: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0038: dup
		IL_0039: ldstr "ludeon.rimworld.ideology"
		IL_003e: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0043: dup
		IL_0044: ldstr "ludeon.rimworld.biotech"
		IL_0049: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_004e: dup
		IL_004f: ldstr "ludeon.rimworld.anomaly"
		IL_0054: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0059: dup
		IL_005a: ldstr "ludeon.rimworld.odyssey"
		IL_005f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0064: stsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::ExpansionsInReleaseOrder
		IL_0069: ldc.i4.0
		IL_006a: stloc.0
		IL_006b: ldc.i4.0
		IL_006c: stloc.1
		IL_006d: call string Verse.GenFilePaths::get_ModsConfigFilePath()
		IL_0072: ldc.i4.1
		IL_0073: call !!0 Verse.DirectXmlLoader::ItemFromXmlFile<class Verse.ModsConfig/ModsConfigData>(string, bool)
		IL_0078: stsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_007d: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0082: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_0087: brfalse IL_0175

		IL_008c: ldc.i4.0
		IL_008d: stloc.s 4
		IL_008f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0094: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_0099: ldstr "."
		IL_009e: callvirt instance bool [System.Runtime]System.String::Contains(string)
		IL_00a3: brfalse.s IL_00da

		IL_00a5: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_00aa: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_00af: call int32 RimWorld.VersionControl::MinorFromVersionString(string)
		IL_00b4: stloc.s 5
		IL_00b6: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_00bb: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_00c0: call int32 RimWorld.VersionControl::MajorFromVersionString(string)
		IL_00c5: call int32 RimWorld.VersionControl::get_CurrentMajor()
		IL_00ca: bne.un.s IL_00d5

		IL_00cc: ldloc.s 5
		IL_00ce: call int32 RimWorld.VersionControl::get_CurrentMinor()
		IL_00d3: beq.s IL_0128

		IL_00d5: ldc.i4.1
		IL_00d6: stloc.s 4
		IL_00d8: br.s IL_0128

		IL_00da: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_00df: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_00e4: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_00e9: ldc.i4.0
		IL_00ea: ble.s IL_0128

		IL_00ec: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_00f1: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_00f6: ldnull
		IL_00f7: ldftn bool [System.Runtime]System.Char::IsNumber(char)
		IL_00fd: newobj instance void class [System.Runtime]System.Func`2<char, bool>::.ctor(object, native int)
		IL_0102: call bool [System.Linq]System.Linq.Enumerable::All<char>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0107: brfalse.s IL_0128

		IL_0109: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_010e: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_0113: ldloca.s 6
		IL_0115: call bool [System.Runtime]System.Int32::TryParse(string, int32&)
		IL_011a: brfalse.s IL_0128

		IL_011c: ldloc.s 6
		IL_011e: ldc.i4 2009
		IL_0123: bgt.s IL_0128

		IL_0125: ldc.i4.1
		IL_0126: stloc.s 4

		IL_0128: ldloc.s 4
		IL_012a: brfalse.s IL_0175

		IL_012c: ldc.i4.5
		IL_012d: newarr [System.Runtime]System.String
		IL_0132: dup
		IL_0133: ldc.i4.0
		IL_0134: ldstr "Mods config data is from version "
		IL_0139: stelem.ref
		IL_013a: dup
		IL_013b: ldc.i4.1
		IL_013c: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0141: ldfld string Verse.ModsConfig/ModsConfigData::version
		IL_0146: stelem.ref
		IL_0147: dup
		IL_0148: ldc.i4.2
		IL_0149: ldstr " while we are running "
		IL_014e: stelem.ref
		IL_014f: dup
		IL_0150: ldc.i4.3
		IL_0151: call string RimWorld.VersionControl::get_CurrentVersionStringWithRev()
		IL_0156: stelem.ref
		IL_0157: dup
		IL_0158: ldc.i4.4
		IL_0159: ldstr ". Resetting."
		IL_015e: stelem.ref
		IL_015f: call string [System.Runtime]System.String::Concat(string[])
		IL_0164: call void Verse.Log::Message(string)
		IL_0169: newobj instance void Verse.ModsConfig/ModsConfigData::.ctor()
		IL_016e: stsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0173: ldc.i4.1
		IL_0174: stloc.0

		IL_0175: ldc.i4.0
		IL_0176: stloc.s 7
		IL_0178: br IL_0215
		// loop start (head: IL_0215)
			IL_017d: newobj instance void Verse.ModsConfig/'<>c__DisplayClass27_0'::.ctor()
			IL_0182: stloc.s 8
			IL_0184: ldloc.s 8
			IL_0186: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_018b: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_0190: ldloc.s 7
			IL_0192: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_0197: stfld string Verse.ModsConfig/'<>c__DisplayClass27_0'::packageId
			IL_019c: ldloc.s 8
			IL_019e: ldfld string Verse.ModsConfig/'<>c__DisplayClass27_0'::packageId
			IL_01a3: ldc.i4.0
			IL_01a4: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_01a9: brtrue.s IL_020f

			IL_01ab: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModLister::get_AllInstalledMods()
			IL_01b0: ldloc.s 8
			IL_01b2: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass27_0'::'<.cctor>b__1'(class Verse.ModMetaData)
			IL_01b8: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
			IL_01bd: call !!0 [System.Linq]System.Linq.Enumerable::FirstOrDefault<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
			IL_01c2: stloc.s 9
			IL_01c4: ldloc.s 9
			IL_01c6: brfalse.s IL_01e2

			IL_01c8: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_01cd: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_01d2: ldloc.s 7
			IL_01d4: ldloc.s 9
			IL_01d6: callvirt instance string Verse.ModMetaData::get_PackageId()
			IL_01db: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::set_Item(int32, !0)
			IL_01e0: ldc.i4.1
			IL_01e1: stloc.1

			IL_01e2: ldloc.s 8
			IL_01e4: ldfld string Verse.ModsConfig/'<>c__DisplayClass27_0'::packageId
			IL_01e9: ldloca.s 10
			IL_01eb: call bool Verse.ModsConfig::TryGetPackageIdWithoutExtraSteamPostfix(string, string&)
			IL_01f0: brfalse.s IL_020f

			IL_01f2: ldloc.s 10
			IL_01f4: ldc.i4.0
			IL_01f5: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_01fa: brfalse.s IL_020f

			IL_01fc: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_0201: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_0206: ldloc.s 7
			IL_0208: ldloc.s 10
			IL_020a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::set_Item(int32, !0)

			IL_020f: ldloc.s 7
			IL_0211: ldc.i4.1
			IL_0212: add
			IL_0213: stloc.s 7

			IL_0215: ldloc.s 7
			IL_0217: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_021c: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_0221: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
			IL_0226: blt IL_017d
		// end loop

		IL_022b: newobj instance void class [System.Collections]System.Collections.Generic.HashSet`1<string>::.ctor()
		IL_0230: stloc.2
		IL_0231: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModLister::get_AllInstalledMods()
		IL_0236: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData>::GetEnumerator()
		IL_023b: stloc.s 11
		.try
		{
			IL_023d: br IL_03fe
			// loop start (head: IL_03fe)
				IL_0242: ldloc.s 11
				IL_0244: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>::get_Current()
				IL_0249: stloc.s 12
				IL_024b: ldloc.s 12
				IL_024d: callvirt instance bool Verse.ModMetaData::get_Active()
				IL_0252: brfalse.s IL_0299

				IL_0254: ldloc.2
				IL_0255: ldloc.s 12
				IL_0257: callvirt instance string Verse.ModMetaData::get_PackageIdNonUnique()
				IL_025c: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Contains(!0)
				IL_0261: brfalse.s IL_028b

				IL_0263: ldloc.s 12
				IL_0265: ldc.i4.0
				IL_0266: callvirt instance void Verse.ModMetaData::set_Active(bool)
				IL_026b: ldstr "There was more than one enabled instance of mod with PackageID: "
				IL_0270: ldloc.s 12
				IL_0272: callvirt instance string Verse.ModMetaData::get_PackageIdNonUnique()
				IL_0277: ldstr ". Disabling the duplicates."
				IL_027c: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_0281: call void Verse.Log::Warning(string)
				IL_0286: br IL_03fe

				IL_028b: ldloc.2
				IL_028c: ldloc.s 12
				IL_028e: callvirt instance string Verse.ModMetaData::get_PackageIdNonUnique()
				IL_0293: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
				IL_0298: pop

				IL_0299: ldloc.s 12
				IL_029b: callvirt instance bool Verse.ModMetaData::get_IsCoreMod()
				IL_02a0: brtrue IL_03fe

				IL_02a5: ldloc.s 12
				IL_02a7: callvirt instance bool Verse.ModMetaData::get_Official()
				IL_02ac: brfalse IL_03fe

				IL_02b1: ldloc.s 12
				IL_02b3: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_02b8: call bool Verse.ModsConfig::IsExpansionNew(string)
				IL_02bd: brfalse IL_03fe

				IL_02c2: ldloc.s 12
				IL_02c4: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_02c9: ldc.i4.1
				IL_02ca: call void Verse.ModsConfig::SetActive(string, bool)
				IL_02cf: ldloc.s 12
				IL_02d1: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_02d6: call void Verse.ModsConfig::AddKnownExpansion(string)
				IL_02db: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_02e0: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_02e5: ldloc.s 12
				IL_02e7: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_02ec: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
				IL_02f1: stloc.s 13
				IL_02f3: ldloc.s 12
				IL_02f5: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
				IL_02fa: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
				IL_02ff: brtrue.s IL_0375

				IL_0301: ldloc.s 12
				IL_0303: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
				IL_0308: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
				IL_030d: stloc.s 14
				.try
				{
					IL_030f: br.s IL_035c
					// loop start (head: IL_035c)
						IL_0311: ldloca.s 14
						IL_0313: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
						IL_0318: ldc.i4.0
						IL_0319: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
						IL_031e: stloc.s 15
						IL_0320: ldloc.s 15
						IL_0322: brfalse.s IL_035c

						IL_0324: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
						IL_0329: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
						IL_032e: ldloc.s 15
						IL_0330: callvirt instance string Verse.ModMetaData::get_PackageId()
						IL_0335: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
						IL_033a: stloc.s 16
						IL_033c: ldloc.s 16
						IL_033e: ldc.i4.m1
						IL_033f: beq.s IL_035c

						IL_0341: ldloc.s 16
						IL_0343: ldloc.s 13
						IL_0345: ble.s IL_035c

						IL_0347: ldloc.s 13
						IL_0349: ldloc.s 16
						IL_034b: ldloca.s 17
						IL_034d: call bool Verse.ModsConfig::TryReorder(int32, int32, string&)
						IL_0352: pop
						IL_0353: ldloca.s 16
						IL_0355: ldloca.s 13
						IL_0357: call void Verse.Gen::Swap<int32>(!!0&, !!0&)

						IL_035c: ldloca.s 14
						IL_035e: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
						IL_0363: brtrue.s IL_0311
					// end loop

					IL_0365: leave.s IL_0375
				} // end .try
				finally
				{
					IL_0367: ldloca.s 14
					IL_0369: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
					IL_036f: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
					IL_0374: endfinally
				} // end handler

				IL_0375: ldloc.s 12
				IL_0377: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
				IL_037c: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
				IL_0381: brtrue.s IL_03f7

				IL_0383: ldloc.s 12
				IL_0385: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
				IL_038a: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
				IL_038f: stloc.s 14
				.try
				{
					IL_0391: br.s IL_03de
					// loop start (head: IL_03de)
						IL_0393: ldloca.s 14
						IL_0395: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
						IL_039a: ldc.i4.0
						IL_039b: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
						IL_03a0: stloc.s 18
						IL_03a2: ldloc.s 18
						IL_03a4: brfalse.s IL_03de

						IL_03a6: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
						IL_03ab: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
						IL_03b0: ldloc.s 18
						IL_03b2: callvirt instance string Verse.ModMetaData::get_PackageId()
						IL_03b7: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
						IL_03bc: stloc.s 19
						IL_03be: ldloc.s 19
						IL_03c0: ldc.i4.m1
						IL_03c1: beq.s IL_03de

						IL_03c3: ldloc.s 19
						IL_03c5: ldloc.s 13
						IL_03c7: bge.s IL_03de

						IL_03c9: ldloc.s 13
						IL_03cb: ldloc.s 19
						IL_03cd: ldloca.s 17
						IL_03cf: call bool Verse.ModsConfig::TryReorder(int32, int32, string&)
						IL_03d4: pop
						IL_03d5: ldloca.s 19
						IL_03d7: ldloca.s 13
						IL_03d9: call void Verse.Gen::Swap<int32>(!!0&, !!0&)

						IL_03de: ldloca.s 14
						IL_03e0: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
						IL_03e5: brtrue.s IL_0393
					// end loop

					IL_03e7: leave.s IL_03f7
				} // end .try
				finally
				{
					IL_03e9: ldloca.s 14
					IL_03eb: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
					IL_03f1: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
					IL_03f6: endfinally
				} // end handler

				IL_03f7: call void Verse.Prefs::Notify_NewExpansion()
				IL_03fc: ldc.i4.1
				IL_03fd: stloc.1

				IL_03fe: ldloc.s 11
				IL_0400: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0405: brtrue IL_0242
			// end loop

			IL_040a: leave.s IL_0418
		} // end .try
		finally
		{
			IL_040c: ldloc.s 11
			IL_040e: brfalse.s IL_0417

			IL_0410: ldloc.s 11
			IL_0412: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0417: endfinally
		} // end handler

		IL_0418: ldsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::newKnownExpansions
		IL_041d: call bool Verse.GenCollection::Any<string>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
		IL_0422: brfalse.s IL_045c

		IL_0424: ldsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::newKnownExpansions
		IL_0429: ldsfld class Verse.ModsConfig/'<>c' Verse.ModsConfig/'<>c'::'<>9'
		IL_042e: ldftn instance int32 Verse.ModsConfig/'<>c'::'<.cctor>b__27_0'(string)
		IL_0434: newobj instance void class [System.Runtime]System.Func`2<string, int32>::.ctor(object, native int)
		IL_0439: call void Verse.GenCollection::SortBy<string, int32>(class [System.Collections]System.Collections.Generic.List`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
		IL_043e: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0443: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::knownExpansions
		IL_0448: ldsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::newKnownExpansions
		IL_044d: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::AddRange(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!0>)
		IL_0452: ldsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::newKnownExpansions
		IL_0457: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Clear()

		IL_045c: call string Verse.GenFilePaths::get_ModsConfigFilePath()
		IL_0461: call bool [System.Runtime]System.IO.File::Exists(string)
		IL_0466: ldc.i4.0
		IL_0467: ceq
		IL_0469: ldloc.0
		IL_046a: or
		IL_046b: brfalse.s IL_0474

		IL_046d: call void Verse.ModsConfig::Reset()
		IL_0472: br.s IL_047c

		IL_0474: ldloc.1
		IL_0475: brfalse.s IL_047c

		IL_0477: call void Verse.ModsConfig::Save()

		IL_047c: ldloca.s 3
		IL_047e: call bool Verse.ModsConfig::TryGetCommandLineModList(class [System.Collections]System.Collections.Generic.List`1<string>&)
		IL_0483: brfalse.s IL_048b

		IL_0485: ldloc.3
		IL_0486: call void Verse.ModsConfig::ApplyCommandLineModList(class [System.Collections]System.Collections.Generic.List`1<string>)

		IL_048b: call void Verse.ModsConfig::RecacheActiveMods()
		IL_0490: ret
	} // end of method ModsConfig::.cctor

	.method public hidebysig static 
		bool TryGetCommandLineModList (
			[out] class [System.Collections]System.Collections.Generic.List`1<string>& ids
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc3d8c
		// Header size: 12
		// Code size: 193 (0xc1)
		.maxstack 6
		.locals init (
			[0] string[],
			[1] int32,
			[2] string
		)

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: stind.ref
		IL_0003: call string[] [AndroidCompat]AndroidCompat.Process::GetCommandLineArgs()
		IL_0008: stloc.0
		IL_0009: ldc.i4.0
		IL_000a: stloc.1
		IL_000b: br IL_00b6
		// loop start (head: IL_00b6)
			IL_0010: ldloc.0
			IL_0011: ldloc.1
			IL_0012: ldelem.ref
			IL_0013: ldstr "-mod="
			IL_0018: ldc.i4.5
			IL_0019: callvirt instance bool [System.Runtime]System.String::StartsWith(string, valuetype [System.Runtime]System.StringComparison)
			IL_001e: brfalse.s IL_002c

			IL_0020: ldloc.0
			IL_0021: ldloc.1
			IL_0022: ldelem.ref
			IL_0023: ldc.i4.5
			IL_0024: callvirt instance string [System.Runtime]System.String::Substring(int32)
			IL_0029: stloc.2
			IL_002a: br.s IL_004a

			IL_002c: ldloc.0
			IL_002d: ldloc.1
			IL_002e: ldelem.ref
			IL_002f: ldstr "-mod"
			IL_0034: ldc.i4.5
			IL_0035: call bool [System.Runtime]System.String::Equals(string, string, valuetype [System.Runtime]System.StringComparison)
			IL_003a: brfalse.s IL_00b2

			IL_003c: ldloc.1
			IL_003d: ldc.i4.1
			IL_003e: add
			IL_003f: ldloc.0
			IL_0040: ldlen
			IL_0041: conv.i4
			IL_0042: bge.s IL_00b2

			IL_0044: ldloc.0
			IL_0045: ldloc.1
			IL_0046: ldc.i4.1
			IL_0047: add
			IL_0048: ldelem.ref
			IL_0049: stloc.2

			IL_004a: ldarg.0
			IL_004b: ldloc.2
			IL_004c: ldc.i4.2
			IL_004d: newarr [System.Runtime]System.Char
			IL_0052: dup
			IL_0053: ldc.i4.0
			IL_0054: ldc.i4.s 59
			IL_0056: stelem.i2
			IL_0057: dup
			IL_0058: ldc.i4.1
			IL_0059: ldc.i4.s 44
			IL_005b: stelem.i2
			IL_005c: ldc.i4.1
			IL_005d: callvirt instance string[] [System.Runtime]System.String::Split(char[], valuetype [System.Runtime]System.StringSplitOptions)
			IL_0062: ldsfld class [System.Runtime]System.Func`2<string, string> Verse.ModsConfig/'<>c'::'<>9__29_0'
			IL_0067: dup
			IL_0068: brtrue.s IL_0081

			IL_006a: pop
			IL_006b: ldsfld class Verse.ModsConfig/'<>c' Verse.ModsConfig/'<>c'::'<>9'
			IL_0070: ldftn instance string Verse.ModsConfig/'<>c'::'<TryGetCommandLineModList>b__29_0'(string)
			IL_0076: newobj instance void class [System.Runtime]System.Func`2<string, string>::.ctor(object, native int)
			IL_007b: dup
			IL_007c: stsfld class [System.Runtime]System.Func`2<string, string> Verse.ModsConfig/'<>c'::'<>9__29_0'

			IL_0081: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1> [System.Linq]System.Linq.Enumerable::Select<string, string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
			IL_0086: ldsfld class [System.Runtime]System.Func`2<string, bool> Verse.ModsConfig/'<>c'::'<>9__29_1'
			IL_008b: dup
			IL_008c: brtrue.s IL_00a5

			IL_008e: pop
			IL_008f: ldsfld class Verse.ModsConfig/'<>c' Verse.ModsConfig/'<>c'::'<>9'
			IL_0094: ldftn instance bool Verse.ModsConfig/'<>c'::'<TryGetCommandLineModList>b__29_1'(string)
			IL_009a: newobj instance void class [System.Runtime]System.Func`2<string, bool>::.ctor(object, native int)
			IL_009f: dup
			IL_00a0: stsfld class [System.Runtime]System.Func`2<string, bool> Verse.ModsConfig/'<>c'::'<>9__29_1'

			IL_00a5: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
			IL_00aa: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
			IL_00af: stind.ref
			IL_00b0: ldc.i4.1
			IL_00b1: ret

			IL_00b2: ldloc.1
			IL_00b3: ldc.i4.1
			IL_00b4: add
			IL_00b5: stloc.1

			IL_00b6: ldloc.1
			IL_00b7: ldloc.0
			IL_00b8: ldlen
			IL_00b9: conv.i4
			IL_00ba: blt IL_0010
		// end loop

		IL_00bf: ldc.i4.0
		IL_00c0: ret
	} // end of method ModsConfig::TryGetCommandLineModList

	.method public hidebysig static 
		void ApplyCommandLineModList (
			class [System.Collections]System.Collections.Generic.List`1<string> ids
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc3e5c
		// Header size: 12
		// Code size: 395 (0x18b)
		.maxstack 4
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>,
			[1] class Verse.ModMetaData,
			[2] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[3] class Verse.ModsConfig/'<>c__DisplayClass30_0',
			[4] class Verse.ModMetaData
		)

		IL_0000: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0005: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_000a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Clear()
		IL_000f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0014: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0019: ldstr "ludeon.rimworld"
		IL_001e: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0023: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModLister::get_AllInstalledMods()
		IL_0028: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData>::GetEnumerator()
		IL_002d: stloc.0
		.try
		{
			IL_002e: br.s IL_0064
			// loop start (head: IL_0064)
				IL_0030: ldloc.0
				IL_0031: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>::get_Current()
				IL_0036: stloc.1
				IL_0037: ldloc.1
				IL_0038: callvirt instance bool Verse.ModMetaData::get_Official()
				IL_003d: brfalse.s IL_0064

				IL_003f: ldloc.1
				IL_0040: callvirt instance bool Verse.ModMetaData::get_IsCoreMod()
				IL_0045: brtrue.s IL_0064

				IL_0047: ldloc.1
				IL_0048: callvirt instance bool Verse.ModMetaData::get_VersionCompatible()
				IL_004d: brfalse.s IL_0064

				IL_004f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_0054: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_0059: ldloc.1
				IL_005a: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_005f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

				IL_0064: ldloc.0
				IL_0065: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_006a: brtrue.s IL_0030
			// end loop

			IL_006c: leave.s IL_0078
		} // end .try
		finally
		{
			IL_006e: ldloc.0
			IL_006f: brfalse.s IL_0077

			IL_0071: ldloc.0
			IL_0072: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0077: endfinally
		} // end handler

		IL_0078: ldarg.0
		IL_0079: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_007e: stloc.2
		.try
		{
			IL_007f: br IL_013d
			// loop start (head: IL_013d)
				IL_0084: newobj instance void Verse.ModsConfig/'<>c__DisplayClass30_0'::.ctor()
				IL_0089: stloc.3
				IL_008a: ldloc.3
				IL_008b: ldloca.s 2
				IL_008d: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0092: stfld string Verse.ModsConfig/'<>c__DisplayClass30_0'::id
				IL_0097: ldloc.3
				IL_0098: ldfld string Verse.ModsConfig/'<>c__DisplayClass30_0'::id
				IL_009d: callvirt instance string [System.Runtime]System.String::ToLowerInvariant()
				IL_00a2: callvirt instance string [System.Runtime]System.String::Trim()
				IL_00a7: ldc.i4.1
				IL_00a8: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
				IL_00ad: dup
				IL_00ae: brtrue.s IL_00c7

				IL_00b0: pop
				IL_00b1: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModLister::get_AllInstalledMods()
				IL_00b6: ldloc.3
				IL_00b7: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass30_0'::'<ApplyCommandLineModList>b__0'(class Verse.ModMetaData)
				IL_00bd: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
				IL_00c2: call !!0 [System.Linq]System.Linq.Enumerable::FirstOrDefault<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)

				IL_00c7: stloc.s 4
				IL_00c9: ldloc.s 4
				IL_00cb: brtrue.s IL_00e9

				IL_00cd: ldstr "-mod: no installed mod matches '"
				IL_00d2: ldloc.3
				IL_00d3: ldfld string Verse.ModsConfig/'<>c__DisplayClass30_0'::id
				IL_00d8: ldstr "'"
				IL_00dd: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_00e2: call void Verse.Log::Warning(string)
				IL_00e7: br.s IL_013d

				IL_00e9: ldloc.s 4
				IL_00eb: callvirt instance valuetype Verse.ContentSource Verse.ModMetaData::get_Source()
				IL_00f0: ldc.i4.2
				IL_00f1: beq.s IL_010f

				IL_00f3: ldstr "-mod: '"
				IL_00f8: ldloc.3
				IL_00f9: ldfld string Verse.ModsConfig/'<>c__DisplayClass30_0'::id
				IL_00fe: ldstr "' is not in the local Mods folder, ignoring"
				IL_0103: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_0108: call void Verse.Log::Warning(string)
				IL_010d: br.s IL_013d

				IL_010f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_0114: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_0119: ldloc.s 4
				IL_011b: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_0120: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<string>::Contains(!0)
				IL_0125: brtrue.s IL_013d

				IL_0127: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_012c: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_0131: ldloc.s 4
				IL_0133: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_0138: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

				IL_013d: ldloca.s 2
				IL_013f: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0144: brtrue IL_0084
			// end loop

			IL_0149: leave.s IL_0159
		} // end .try
		finally
		{
			IL_014b: ldloca.s 2
			IL_014d: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0153: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0158: endfinally
		} // end handler

		IL_0159: ldc.i4.1
		IL_015a: stsfld bool Verse.ModsConfig::commandLineModList
		IL_015f: ldc.i4.1
		IL_0160: stsfld bool Verse.ModsConfig::activeModsInLoadOrderCachedDirty
		IL_0165: call void Verse.ModsConfig::TrySortMods()
		IL_016a: ldstr "Running with command line mod list: "
		IL_016f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0174: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0179: ldc.i4.0
		IL_017a: ldc.i4.0
		IL_017b: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
		IL_0180: call string [System.Runtime]System.String::Concat(string, string)
		IL_0185: call void Verse.Log::Message(string)
		IL_018a: ret
	} // end of method ModsConfig::ApplyCommandLineModList

	.method public hidebysig static 
		bool TryGetPackageIdWithoutExtraSteamPostfix (
			string packageId,
			[out] string& nonSteamPackageId
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4010
		// Header size: 1
		// Code size: 46 (0x2e)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldsfld string Verse.ModMetaData::SteamModPostfix
		IL_0006: callvirt instance bool [System.Runtime]System.String::EndsWith(string)
		IL_000b: brfalse.s IL_0029

		IL_000d: ldarg.1
		IL_000e: ldarg.0
		IL_000f: ldc.i4.0
		IL_0010: ldarg.0
		IL_0011: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_0016: ldsfld string Verse.ModMetaData::SteamModPostfix
		IL_001b: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_0020: sub
		IL_0021: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)
		IL_0026: stind.ref
		IL_0027: ldc.i4.1
		IL_0028: ret

		IL_0029: ldarg.1
		IL_002a: ldnull
		IL_002b: stind.ref
		IL_002c: ldc.i4.0
		IL_002d: ret
	} // end of method ModsConfig::TryGetPackageIdWithoutExtraSteamPostfix

	.method public hidebysig static 
		void DeactivateNotInstalledMods (
			[opt] class [System.Runtime]System.Action`1<string> logCallback
		) cil managed noinlining 
	{
		.param [1] = nullref
		// Method begins at RVA 0xc4040
		// Header size: 12
		// Code size: 147 (0x93)
		.maxstack 4
		.locals init (
			[0] int32,
			[1] class Verse.ModMetaData,
			[2] string
		)

		IL_0000: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0005: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_000a: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
		IL_000f: ldc.i4.1
		IL_0010: sub
		IL_0011: stloc.0
		IL_0012: br.s IL_0089
		// loop start (head: IL_0089)
			IL_0014: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_0019: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_001e: ldloc.0
			IL_001f: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_0024: ldc.i4.0
			IL_0025: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_002a: stloc.1
			IL_002b: ldloc.1
			IL_002c: brtrue.s IL_004f

			IL_002e: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_0033: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_0038: ldloc.0
			IL_0039: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_003e: ldloca.s 2
			IL_0040: call bool Verse.ModsConfig::TryGetPackageIdWithoutExtraSteamPostfix(string, string&)
			IL_0045: brfalse.s IL_004f

			IL_0047: ldloc.2
			IL_0048: ldc.i4.0
			IL_0049: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_004e: stloc.1

			IL_004f: ldloc.1
			IL_0050: brtrue.s IL_0085

			IL_0052: ldarg.0
			IL_0053: brfalse.s IL_0075

			IL_0055: ldarg.0
			IL_0056: ldstr "Deactivating "
			IL_005b: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_0060: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_0065: ldloc.0
			IL_0066: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_006b: call string [System.Runtime]System.String::Concat(string, string)
			IL_0070: callvirt instance void class [System.Runtime]System.Action`1<string>::Invoke(!0)

			IL_0075: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
			IL_007a: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
			IL_007f: ldloc.0
			IL_0080: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::RemoveAt(int32)

			IL_0085: ldloc.0
			IL_0086: ldc.i4.1
			IL_0087: sub
			IL_0088: stloc.0

			IL_0089: ldloc.0
			IL_008a: ldc.i4.0
			IL_008b: bge.s IL_0014
		// end loop

		IL_008d: call void Verse.ModsConfig::RecacheActiveMods()
		IL_0092: ret
	} // end of method ModsConfig::DeactivateNotInstalledMods

	.method public hidebysig static 
		void Reset () cil managed noinlining 
	{
		// Method begins at RVA 0xc40e0
		// Header size: 12
		// Code size: 142 (0x8e)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>,
			[1] class Verse.ModMetaData
		)

		IL_0000: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0005: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_000a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Clear()
		IL_000f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0014: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0019: ldstr "ludeon.rimworld"
		IL_001e: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0023: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModLister::get_AllInstalledMods()
		IL_0028: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData>::GetEnumerator()
		IL_002d: stloc.0
		.try
		{
			IL_002e: br.s IL_0064
			// loop start (head: IL_0064)
				IL_0030: ldloc.0
				IL_0031: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>::get_Current()
				IL_0036: stloc.1
				IL_0037: ldloc.1
				IL_0038: callvirt instance bool Verse.ModMetaData::get_Official()
				IL_003d: brfalse.s IL_0064

				IL_003f: ldloc.1
				IL_0040: callvirt instance bool Verse.ModMetaData::get_IsCoreMod()
				IL_0045: brtrue.s IL_0064

				IL_0047: ldloc.1
				IL_0048: callvirt instance bool Verse.ModMetaData::get_VersionCompatible()
				IL_004d: brfalse.s IL_0064

				IL_004f: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_0054: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_0059: ldloc.1
				IL_005a: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_005f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

				IL_0064: ldloc.0
				IL_0065: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_006a: brtrue.s IL_0030
			// end loop

			IL_006c: leave.s IL_0078
		} // end .try
		finally
		{
			IL_006e: ldloc.0
			IL_006f: brfalse.s IL_0077

			IL_0071: ldloc.0
			IL_0072: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0077: endfinally
		} // end handler

		IL_0078: ldc.i4.1
		IL_0079: stsfld bool Verse.ModsConfig::activeModsInLoadOrderCachedDirty
		IL_007e: call void Verse.ModsConfig::TrySortMods()
		IL_0083: call void Verse.ModsConfig::Save()
		IL_0088: call void Verse.ModsConfig::RecacheActiveMods()
		IL_008d: ret
	} // end of method ModsConfig::Reset

	.method public hidebysig static 
		bool TryReorder (
			int32 modIndex,
			int32 newIndex,
			[out] string& errorMessage
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc418c
		// Header size: 12
		// Code size: 86 (0x56)
		.maxstack 4

		IL_0000: ldarg.2
		IL_0001: ldnull
		IL_0002: stind.ref
		IL_0003: ldarg.0
		IL_0004: ldarg.1
		IL_0005: bne.un.s IL_0009

		IL_0007: ldc.i4.0
		IL_0008: ret

		IL_0009: ldarg.0
		IL_000a: ldarg.1
		IL_000b: ldarg.2
		IL_000c: call bool Verse.ModsConfig::ReorderConflict(int32, int32, string&)
		IL_0011: brfalse.s IL_0015

		IL_0013: ldc.i4.0
		IL_0014: ret

		IL_0015: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_001a: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_001f: ldarg.1
		IL_0020: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0025: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_002a: ldarg.0
		IL_002b: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
		IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Insert(int32, !0)
		IL_0035: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_003a: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_003f: ldarg.0
		IL_0040: ldarg.1
		IL_0041: blt.s IL_0048

		IL_0043: ldarg.0
		IL_0044: ldc.i4.1
		IL_0045: add
		IL_0046: br.s IL_0049

		IL_0048: ldarg.0

		IL_0049: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::RemoveAt(int32)
		IL_004e: ldc.i4.1
		IL_004f: stsfld bool Verse.ModsConfig::activeModsInLoadOrderCachedDirty
		IL_0054: ldc.i4.1
		IL_0055: ret
	} // end of method ModsConfig::TryReorder

	.method public hidebysig static 
		bool ReorderConflict (
			int32 modIndex,
			int32 newIndex,
			[out] string& errorMessage
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc41f0
		// Header size: 12
		// Code size: 643 (0x283)
		.maxstack 5
		.locals init (
			[0] class Verse.ModMetaData,
			[1] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[2] string,
			[3] int32,
			[4] bool,
			[5] class Verse.ModMetaData,
			[6] int32,
			[7] class Verse.ModMetaData,
			[8] int32
		)

		IL_0000: ldarg.2
		IL_0001: ldnull
		IL_0002: stind.ref
		IL_0003: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0008: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_000d: ldarg.0
		IL_000e: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
		IL_0013: ldc.i4.0
		IL_0014: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
		IL_0019: stloc.0
		IL_001a: ldloc.0
		IL_001b: callvirt instance bool Verse.ModMetaData::get_IsCoreMod()
		IL_0020: brfalse.s IL_009e

		IL_0022: ldsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::ExpansionsInReleaseOrder
		IL_0027: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_002c: stloc.1
		.try
		{
			IL_002d: br.s IL_0085
			// loop start (head: IL_0085)
				IL_002f: ldloca.s 1
				IL_0031: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0036: stloc.2
				IL_0037: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_003c: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_0041: ldloc.2
				IL_0042: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
				IL_0047: stloc.3
				IL_0048: ldloc.3
				IL_0049: ldc.i4.m1
				IL_004a: beq.s IL_0085

				IL_004c: ldloc.3
				IL_004d: ldarg.1
				IL_004e: bge.s IL_0085

				IL_0050: ldarg.2
				IL_0051: ldstr "ModReorderConflict_MustLoadBefore"
				IL_0056: ldloc.0
				IL_0057: callvirt instance string Verse.ModMetaData::get_Name()
				IL_005c: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
				IL_0061: ldloc.2
				IL_0062: ldc.i4.0
				IL_0063: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
				IL_0068: callvirt instance string Verse.ModMetaData::get_Name()
				IL_006d: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
				IL_0072: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument, valuetype Verse.NamedArgument)
				IL_0077: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
				IL_007c: stind.ref
				IL_007d: ldc.i4.1
				IL_007e: stloc.s 4
				IL_0080: leave IL_0280

				IL_0085: ldloca.s 1
				IL_0087: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_008c: brtrue.s IL_002f
			// end loop

			IL_008e: leave.s IL_009e
		} // end .try
		finally
		{
			IL_0090: ldloca.s 1
			IL_0092: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0098: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_009d: endfinally
		} // end handler

		IL_009e: ldloc.0
		IL_009f: callvirt instance valuetype Verse.ContentSource Verse.ModMetaData::get_Source()
		IL_00a4: ldc.i4.1
		IL_00a5: bne.un.s IL_00f1

		IL_00a7: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_00ac: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_00b1: ldsfld string Verse.ModsConfig::Core
		IL_00b6: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
		IL_00bb: ldarg.1
		IL_00bc: blt.s IL_00f1

		IL_00be: ldarg.2
		IL_00bf: ldstr "ModReorderConflict_MustLoadAfter"
		IL_00c4: ldloc.0
		IL_00c5: callvirt instance string Verse.ModMetaData::get_Name()
		IL_00ca: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
		IL_00cf: ldsfld string Verse.ModsConfig::Core
		IL_00d4: ldc.i4.0
		IL_00d5: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
		IL_00da: callvirt instance string Verse.ModMetaData::get_Name()
		IL_00df: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
		IL_00e4: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument, valuetype Verse.NamedArgument)
		IL_00e9: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
		IL_00ee: stind.ref
		IL_00ef: ldc.i4.1
		IL_00f0: ret

		IL_00f1: ldloc.0
		IL_00f2: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
		IL_00f7: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
		IL_00fc: brtrue IL_01b3

		IL_0101: ldloc.0
		IL_0102: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
		IL_0107: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_010c: stloc.1
		.try
		{
			IL_010d: br IL_0197
			// loop start (head: IL_0197)
				IL_0112: ldloca.s 1
				IL_0114: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0119: ldc.i4.0
				IL_011a: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
				IL_011f: stloc.s 5
				IL_0121: ldloc.s 5
				IL_0123: brfalse.s IL_0197

				IL_0125: ldarg.1
				IL_0126: ldc.i4.1
				IL_0127: sub
				IL_0128: stloc.s 6
				IL_012a: br.s IL_0192
				// loop start (head: IL_0192)
					IL_012c: ldloc.s 5
					IL_012e: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
					IL_0133: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
					IL_0138: ldloc.s 6
					IL_013a: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
					IL_013f: ldc.i4.0
					IL_0140: callvirt instance bool Verse.ModMetaData::SamePackageId(string, bool)
					IL_0145: brfalse.s IL_018c

					IL_0147: ldarg.2
					IL_0148: ldstr "ModReorderConflict_MustLoadBefore"
					IL_014d: ldloc.0
					IL_014e: callvirt instance string Verse.ModMetaData::get_Name()
					IL_0153: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
					IL_0158: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
					IL_015d: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
					IL_0162: ldloc.s 6
					IL_0164: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
					IL_0169: ldc.i4.0
					IL_016a: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
					IL_016f: callvirt instance string Verse.ModMetaData::get_Name()
					IL_0174: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
					IL_0179: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument, valuetype Verse.NamedArgument)
					IL_017e: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
					IL_0183: stind.ref
					IL_0184: ldc.i4.1
					IL_0185: stloc.s 4
					IL_0187: leave IL_0280

					IL_018c: ldloc.s 6
					IL_018e: ldc.i4.1
					IL_018f: sub
					IL_0190: stloc.s 6

					IL_0192: ldloc.s 6
					IL_0194: ldc.i4.0
					IL_0195: bge.s IL_012c
				// end loop

				IL_0197: ldloca.s 1
				IL_0199: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_019e: brtrue IL_0112
			// end loop

			IL_01a3: leave.s IL_01b3
		} // end .try
		finally
		{
			IL_01a5: ldloca.s 1
			IL_01a7: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_01ad: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_01b2: endfinally
		} // end handler

		IL_01b3: ldloc.0
		IL_01b4: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
		IL_01b9: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
		IL_01be: brtrue IL_027e

		IL_01c3: ldloc.0
		IL_01c4: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
		IL_01c9: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_01ce: stloc.1
		.try
		{
			IL_01cf: br IL_0262
			// loop start (head: IL_0262)
				IL_01d4: ldloca.s 1
				IL_01d6: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_01db: ldc.i4.0
				IL_01dc: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
				IL_01e1: stloc.s 7
				IL_01e3: ldloc.s 7
				IL_01e5: brfalse.s IL_0262

				IL_01e7: ldarg.1
				IL_01e8: stloc.s 8
				IL_01ea: br.s IL_024f
				// loop start (head: IL_024f)
					IL_01ec: ldloc.s 7
					IL_01ee: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
					IL_01f3: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
					IL_01f8: ldloc.s 8
					IL_01fa: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
					IL_01ff: ldc.i4.0
					IL_0200: callvirt instance bool Verse.ModMetaData::SamePackageId(string, bool)
					IL_0205: brfalse.s IL_0249

					IL_0207: ldarg.2
					IL_0208: ldstr "ModReorderConflict_MustLoadAfter"
					IL_020d: ldloc.0
					IL_020e: callvirt instance string Verse.ModMetaData::get_Name()
					IL_0213: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
					IL_0218: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
					IL_021d: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
					IL_0222: ldloc.s 8
					IL_0224: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
					IL_0229: ldc.i4.0
					IL_022a: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
					IL_022f: callvirt instance string Verse.ModMetaData::get_Name()
					IL_0234: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
					IL_0239: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument, valuetype Verse.NamedArgument)
					IL_023e: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
					IL_0243: stind.ref
					IL_0244: ldc.i4.1
					IL_0245: stloc.s 4
					IL_0247: leave.s IL_0280

					IL_0249: ldloc.s 8
					IL_024b: ldc.i4.1
					IL_024c: add
					IL_024d: stloc.s 8

					IL_024f: ldloc.s 8
					IL_0251: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
					IL_0256: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
					IL_025b: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
					IL_0260: blt.s IL_01ec
				// end loop

				IL_0262: ldloca.s 1
				IL_0264: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0269: brtrue IL_01d4
			// end loop

			IL_026e: leave.s IL_027e
		} // end .try
		finally
		{
			IL_0270: ldloca.s 1
			IL_0272: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0278: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_027d: endfinally
		} // end handler

		IL_027e: ldc.i4.0
		IL_027f: ret

		IL_0280: ldloc.s 4
		IL_0282: ret
	} // end of method ModsConfig::ReorderConflict

	.method public hidebysig static 
		void Reorder (
			class [System.Collections]System.Collections.Generic.List`1<int32> newIndices
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc44a8
		// Header size: 12
		// Code size: 88 (0x58)
		.maxstack 3
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<string>,
			[1] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<int32>,
			[2] int32
		)

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_0005: stloc.0
		IL_0006: ldarg.0
		IL_0007: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<int32>::GetEnumerator()
		IL_000c: stloc.1
		.try
		{
			IL_000d: br.s IL_002d
			// loop start (head: IL_002d)
				IL_000f: ldloca.s 1
				IL_0011: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
				IL_0016: stloc.2
				IL_0017: ldloc.0
				IL_0018: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_001d: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_0022: ldloc.2
				IL_0023: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
				IL_0028: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

				IL_002d: ldloca.s 1
				IL_002f: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
				IL_0034: brtrue.s IL_000f
			// end loop

			IL_0036: leave.s IL_0046
		} // end .try
		finally
		{
			IL_0038: ldloca.s 1
			IL_003a: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<int32>
			IL_0040: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0045: endfinally
		} // end handler

		IL_0046: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_004b: ldloc.0
		IL_004c: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0051: ldc.i4.1
		IL_0052: stsfld bool Verse.ModsConfig::activeModsInLoadOrderCachedDirty
		IL_0057: ret
	} // end of method ModsConfig::Reorder

	.method public hidebysig static 
		bool IsActive (
			class Verse.ModMetaData mod
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc451c
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: callvirt instance string Verse.ModMetaData::get_PackageId()
		IL_0006: call bool Verse.ModsConfig::IsActive(string)
		IL_000b: ret
	} // end of method ModsConfig::IsActive

	.method public hidebysig static 
		bool AreAllActive (
			string mods
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.ObsoleteAttribute::.ctor(string) = (
			01 00 65 43 61 6c 6c 65 72 73 20 73 68 6f 75 6c
			64 20 75 73 65 20 4d 6f 64 4c 69 73 74 65 72 2e
			41 6c 6c 4d 6f 64 73 41 63 74 69 76 65 4e 6f 53
			75 66 66 69 78 20 69 6e 73 74 65 61 64 20 77 68
			69 63 68 20 61 75 74 6f 6d 61 74 69 63 61 6c 6c
			79 20 74 72 69 6d 73 20 5f 73 74 65 61 6d 20 73
			75 66 66 69 78 65 73 2e 00 00
		)
		// Method begins at RVA 0xc4529
		// Header size: 1
		// Code size: 40 (0x28)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_0021

		IL_0003: ldarg.0
		IL_0004: ldc.i4.s 44
		IL_0006: callvirt instance bool [System.Runtime]System.String::Contains(char)
		IL_000b: brfalse.s IL_0021

		IL_000d: ldarg.0
		IL_000e: callvirt instance string [System.Runtime]System.String::ToLower()
		IL_0013: ldc.i4.s 44
		IL_0015: ldc.i4.0
		IL_0016: callvirt instance string[] [System.Runtime]System.String::Split(char, valuetype [System.Runtime]System.StringSplitOptions)
		IL_001b: call bool Verse.ModsConfig::AreAllActive(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>)
		IL_0020: ret

		IL_0021: ldarg.0
		IL_0022: call bool Verse.ModsConfig::IsActive(string)
		IL_0027: ret
	} // end of method ModsConfig::AreAllActive

	.method public hidebysig static 
		bool AreAllActive (
			class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> mods
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.ObsoleteAttribute::.ctor(string) = (
			01 00 65 43 61 6c 6c 65 72 73 20 73 68 6f 75 6c
			64 20 75 73 65 20 4d 6f 64 4c 69 73 74 65 72 2e
			41 6c 6c 4d 6f 64 73 41 63 74 69 76 65 4e 6f 53
			75 66 66 69 78 20 69 6e 73 74 65 61 64 20 77 68
			69 63 68 20 61 75 74 6f 6d 61 74 69 63 61 6c 6c
			79 20 74 72 69 6d 73 20 5f 73 74 65 61 6d 20 73
			75 66 66 69 78 65 73 2e 00 00
		)
		// Method begins at RVA 0xc4554
		// Header size: 12
		// Code size: 55 (0x37)
		.maxstack 1
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
			[1] bool
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
		IL_0006: stloc.0
		.try
		{
			IL_0007: br.s IL_001f
			// loop start (head: IL_001f)
				IL_0009: ldloc.0
				IL_000a: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
				IL_000f: callvirt instance string [System.Runtime]System.String::Trim()
				IL_0014: call bool Verse.ModsConfig::IsActive(string)
				IL_0019: brtrue.s IL_001f

				IL_001b: ldc.i4.0
				IL_001c: stloc.1
				IL_001d: leave.s IL_0035

				IL_001f: ldloc.0
				IL_0020: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0025: brtrue.s IL_0009
			// end loop

			IL_0027: leave.s IL_0033
		} // end .try
		finally
		{
			IL_0029: ldloc.0
			IL_002a: brfalse.s IL_0032

			IL_002c: ldloc.0
			IL_002d: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0032: endfinally
		} // end handler

		IL_0033: ldc.i4.1
		IL_0034: ret

		IL_0035: ldloc.1
		IL_0036: ret
	} // end of method ModsConfig::AreAllActive

	.method public hidebysig static 
		bool IsAnyActiveOrEmpty (
			class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> mods,
			[opt] bool trimNames
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.ObsoleteAttribute::.ctor(string) = (
			01 00 64 43 61 6c 6c 65 72 73 20 73 68 6f 75 6c
			64 20 75 73 65 20 4d 6f 64 4c 69 73 74 65 72 2e
			41 6e 79 4d 6f 64 41 63 74 69 76 65 4e 6f 53 75
			66 66 69 78 20 69 6e 73 74 65 61 64 20 77 68 69
			63 68 20 61 75 74 6f 6d 61 74 69 63 61 6c 6c 79
			20 74 72 69 6d 73 20 5f 73 74 65 61 6d 20 73 75
			66 66 69 78 65 73 2e 00 00
		)
		.param [2] = bool(false)
		// Method begins at RVA 0xc45a8
		// Header size: 12
		// Code size: 73 (0x49)
		.maxstack 1
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
			[1] string,
			[2] bool
		)

		IL_0000: ldarg.0
		IL_0001: call bool Verse.GenCollection::EnumerableNullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0006: brtrue.s IL_0045

		IL_0008: ldarg.0
		IL_0009: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
		IL_000e: stloc.0
		.try
		{
			IL_000f: br.s IL_002f
			// loop start (head: IL_002f)
				IL_0011: ldloc.0
				IL_0012: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
				IL_0017: stloc.1
				IL_0018: ldarg.1
				IL_0019: brtrue.s IL_001e

				IL_001b: ldloc.1
				IL_001c: br.s IL_0024

				IL_001e: ldloc.1
				IL_001f: callvirt instance string [System.Runtime]System.String::Trim()

				IL_0024: call bool Verse.ModsConfig::IsActive(string)
				IL_0029: brfalse.s IL_002f

				IL_002b: ldc.i4.1
				IL_002c: stloc.2
				IL_002d: leave.s IL_0047

				IL_002f: ldloc.0
				IL_0030: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0035: brtrue.s IL_0011
			// end loop

			IL_0037: leave.s IL_0043
		} // end .try
		finally
		{
			IL_0039: ldloc.0
			IL_003a: brfalse.s IL_0042

			IL_003c: ldloc.0
			IL_003d: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0042: endfinally
		} // end handler

		IL_0043: ldc.i4.0
		IL_0044: ret

		IL_0045: ldc.i4.1
		IL_0046: ret

		IL_0047: ldloc.2
		IL_0048: ret
	} // end of method ModsConfig::IsAnyActiveOrEmpty

	.method public hidebysig static 
		bool IsActive (
			string id
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4610
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.ModsConfig::activeModsHashSet
		IL_0005: ldarg.0
		IL_0006: callvirt instance string [System.Runtime]System.String::ToLower()
		IL_000b: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Contains(!0)
		IL_0010: ret
	} // end of method ModsConfig::IsActive

	.method public hidebysig static 
		void SetActive (
			class Verse.ModMetaData mod,
			bool active
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4622
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: callvirt instance string Verse.ModMetaData::get_PackageId()
		IL_0006: ldarg.1
		IL_0007: call void Verse.ModsConfig::SetActive(string, bool)
		IL_000c: ret
	} // end of method ModsConfig::SetActive

	.method public hidebysig static 
		void SetActive (
			string modIdentifier,
			bool active
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4630
		// Header size: 12
		// Code size: 93 (0x5d)
		.maxstack 2
		.locals init (
			[0] string
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance string [System.Runtime]System.String::ToLower()
		IL_0006: stloc.0
		IL_0007: ldarg.1
		IL_0008: brfalse.s IL_0034

		IL_000a: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_000f: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0014: ldloc.0
		IL_0015: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<string>::Contains(!0)
		IL_001a: brtrue.s IL_0057

		IL_001c: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0021: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0026: ldloc.0
		IL_0027: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_002c: ldarg.0
		IL_002d: call void Verse.ModsConfig::EnsureModAdheresToForcedLoadOrder(string)
		IL_0032: br.s IL_0057

		IL_0034: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0039: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_003e: ldloc.0
		IL_003f: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<string>::Contains(!0)
		IL_0044: brfalse.s IL_0057

		IL_0046: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_004b: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0050: ldloc.0
		IL_0051: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<string>::Remove(!0)
		IL_0056: pop

		IL_0057: call void Verse.ModsConfig::RecacheActiveMods()
		IL_005c: ret
	} // end of method ModsConfig::SetActive

	.method public hidebysig static 
		void EnsureModAdheresToForcedLoadOrder (
			string modIdentifier
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc469c
		// Header size: 12
		// Code size: 357 (0x165)
		.maxstack 3
		.locals init (
			[0] class Verse.ModMetaData,
			[1] string,
			[2] valuetype [System.Runtime]System.Nullable`1<int32>,
			[3] int32,
			[4] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[5] string,
			[6] int32,
			[7] string,
			[8] int32
		)

		IL_0000: ldarg.0
		IL_0001: ldc.i4.0
		IL_0002: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: brtrue.s IL_000c

		IL_000b: ret

		IL_000c: ldarg.0
		IL_000d: callvirt instance string [System.Runtime]System.String::ToLower()
		IL_0012: stloc.1
		IL_0013: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0018: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_001d: ldloc.1
		IL_001e: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<string>::Contains(!0)
		IL_0023: brtrue.s IL_0026

		IL_0025: ret

		IL_0026: ldloca.s 2
		IL_0028: initobj valuetype [System.Runtime]System.Nullable`1<int32>
		IL_002e: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0033: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0038: ldloc.1
		IL_0039: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
		IL_003e: stloc.3
		IL_003f: ldloc.0
		IL_0040: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
		IL_0045: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
		IL_004a: brtrue.s IL_00b5

		IL_004c: ldloc.0
		IL_004d: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
		IL_0052: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_0057: stloc.s 4
		.try
		{
			IL_0059: br.s IL_009c
			// loop start (head: IL_009c)
				IL_005b: ldloca.s 4
				IL_005d: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0062: stloc.s 5
				IL_0064: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_0069: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_006e: ldloc.s 5
				IL_0070: callvirt instance string [System.Runtime]System.String::ToLower()
				IL_0075: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
				IL_007a: stloc.s 6
				IL_007c: ldloc.s 6
				IL_007e: ldc.i4.m1
				IL_007f: beq.s IL_009c

				IL_0081: ldloca.s 2
				IL_0083: ldc.i4 -2147483648 // 0x80000000
				IL_0088: call instance !0 valuetype [System.Runtime]System.Nullable`1<int32>::GetValueOrDefault(!0)
				IL_008d: ldloc.s 6
				IL_008f: ldc.i4.1
				IL_0090: add
				IL_0091: call int32 [UnityStubs]UnityEngine.Mathf::Max(int32, int32)
				IL_0096: newobj instance void valuetype [System.Runtime]System.Nullable`1<int32>::.ctor(!0)
				IL_009b: stloc.2

				IL_009c: ldloca.s 4
				IL_009e: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_00a3: brtrue.s IL_005b
			// end loop

			IL_00a5: leave.s IL_00b5
		} // end .try
		finally
		{
			IL_00a7: ldloca.s 4
			IL_00a9: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_00af: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_00b4: endfinally
		} // end handler

		IL_00b5: ldloc.0
		IL_00b6: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
		IL_00bb: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
		IL_00c0: brtrue.s IL_0129

		IL_00c2: ldloc.0
		IL_00c3: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
		IL_00c8: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_00cd: stloc.s 4
		.try
		{
			IL_00cf: br.s IL_0110
			// loop start (head: IL_0110)
				IL_00d1: ldloca.s 4
				IL_00d3: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_00d8: stloc.s 7
				IL_00da: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
				IL_00df: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
				IL_00e4: ldloc.s 7
				IL_00e6: callvirt instance string [System.Runtime]System.String::ToLower()
				IL_00eb: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::IndexOf(!0)
				IL_00f0: stloc.s 8
				IL_00f2: ldloc.s 8
				IL_00f4: ldc.i4.m1
				IL_00f5: beq.s IL_0110

				IL_00f7: ldloca.s 2
				IL_00f9: ldc.i4 2147483647
				IL_00fe: call instance !0 valuetype [System.Runtime]System.Nullable`1<int32>::GetValueOrDefault(!0)
				IL_0103: ldloc.s 8
				IL_0105: call int32 [UnityStubs]UnityEngine.Mathf::Min(int32, int32)
				IL_010a: newobj instance void valuetype [System.Runtime]System.Nullable`1<int32>::.ctor(!0)
				IL_010f: stloc.2

				IL_0110: ldloca.s 4
				IL_0112: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0117: brtrue.s IL_00d1
			// end loop

			IL_0119: leave.s IL_0129
		} // end .try
		finally
		{
			IL_011b: ldloca.s 4
			IL_011d: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0123: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0128: endfinally
		} // end handler

		IL_0129: ldloca.s 2
		IL_012b: call instance bool valuetype [System.Runtime]System.Nullable`1<int32>::get_HasValue()
		IL_0130: brfalse.s IL_0164

		IL_0132: ldloca.s 2
		IL_0134: call instance !0 valuetype [System.Runtime]System.Nullable`1<int32>::get_Value()
		IL_0139: ldloc.3
		IL_013a: beq.s IL_0164

		IL_013c: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0141: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0146: ldloc.1
		IL_0147: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<string>::Remove(!0)
		IL_014c: pop
		IL_014d: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0152: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0157: ldloca.s 2
		IL_0159: call instance !0 valuetype [System.Runtime]System.Nullable`1<int32>::get_Value()
		IL_015e: ldloc.1
		IL_015f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Insert(int32, !0)

		IL_0164: ret
	} // end of method ModsConfig::EnsureModAdheresToForcedLoadOrder

	.method public hidebysig static 
		void SetActiveToList (
			class [System.Collections]System.Collections.Generic.List`1<string> mods
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc482c
		// Header size: 1
		// Code size: 58 (0x3a)
		.maxstack 8

		IL_0000: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0005: ldarg.0
		IL_0006: ldsfld class [System.Runtime]System.Func`2<string, bool> Verse.ModsConfig/'<>c'::'<>9__45_0'
		IL_000b: dup
		IL_000c: brtrue.s IL_0025

		IL_000e: pop
		IL_000f: ldsfld class Verse.ModsConfig/'<>c' Verse.ModsConfig/'<>c'::'<>9'
		IL_0014: ldftn instance bool Verse.ModsConfig/'<>c'::'<SetActiveToList>b__45_0'(string)
		IL_001a: newobj instance void class [System.Runtime]System.Func`2<string, bool>::.ctor(object, native int)
		IL_001f: dup
		IL_0020: stsfld class [System.Runtime]System.Func`2<string, bool> Verse.ModsConfig/'<>c'::'<>9__45_0'

		IL_0025: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_002a: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_002f: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0034: call void Verse.ModsConfig::RecacheActiveMods()
		IL_0039: ret
	} // end of method ModsConfig::SetActiveToList

	.method public hidebysig static 
		bool IsExpansionNew (
			string id
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4867
		// Header size: 1
		// Code size: 25 (0x19)
		.maxstack 8

		IL_0000: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0005: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::knownExpansions
		IL_000a: ldarg.0
		IL_000b: callvirt instance string [System.Runtime]System.String::ToLower()
		IL_0010: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<string>::Contains(!0)
		IL_0015: ldc.i4.0
		IL_0016: ceq
		IL_0018: ret
	} // end of method ModsConfig::IsExpansionNew

	.method public hidebysig static 
		void AddKnownExpansion (
			string id
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4881
		// Header size: 1
		// Code size: 42 (0x2a)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call bool Verse.ModsConfig::IsExpansionNew(string)
		IL_0006: brtrue.s IL_0019

		IL_0008: ldstr "Tried to add already known expansion: "
		IL_000d: ldarg.0
		IL_000e: call string [System.Runtime]System.String::Concat(string, string)
		IL_0013: call void Verse.Log::Error(string)
		IL_0018: ret

		IL_0019: ldsfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::newKnownExpansions
		IL_001e: ldarg.0
		IL_001f: callvirt instance string [System.Runtime]System.String::ToLower()
		IL_0024: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
		IL_0029: ret
	} // end of method ModsConfig::AddKnownExpansion

	.method public hidebysig static 
		void Save () cil managed noinlining 
	{
		// Method begins at RVA 0xc48ac
		// Header size: 1
		// Code size: 49 (0x31)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModsConfig::commandLineModList
		IL_0005: brfalse.s IL_0012

		IL_0007: ldstr "ModsConfig.xml not saved, the mod list came from the command line"
		IL_000c: call void Verse.Log::Message(string)
		IL_0011: ret

		IL_0012: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0017: call string RimWorld.VersionControl::get_CurrentVersionStringWithRev()
		IL_001c: stfld string Verse.ModsConfig/ModsConfigData::version
		IL_0021: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_0026: call string Verse.GenFilePaths::get_ModsConfigFilePath()
		IL_002b: call void Verse.DirectXmlSaver::SaveDataObject(object, string)
		IL_0030: ret
	} // end of method ModsConfig::Save

	.method public hidebysig static 
		void SaveFromList (
			class [System.Collections]System.Collections.Generic.List`1<string> mods
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc48e0
		// Header size: 12
		// Code size: 68 (0x44)
		.maxstack 3

		IL_0000: ldsfld bool Verse.ModsConfig::commandLineModList
		IL_0005: brfalse.s IL_0012

		IL_0007: ldstr "ModsConfig.xml not saved, the mod list came from the command line"
		IL_000c: call void Verse.Log::Message(string)
		IL_0011: ret

		IL_0012: newobj instance void Verse.ModsConfig/ModsConfigData::.ctor()
		IL_0017: dup
		IL_0018: call string RimWorld.VersionControl::get_CurrentVersionStringWithRev()
		IL_001d: stfld string Verse.ModsConfig/ModsConfigData::version
		IL_0022: dup
		IL_0023: ldarg.0
		IL_0024: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0029: dup
		IL_002a: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_002f: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::knownExpansions
		IL_0034: stfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::knownExpansions
		IL_0039: call string Verse.GenFilePaths::get_ModsConfigFilePath()
		IL_003e: call void Verse.DirectXmlSaver::SaveDataObject(object, string)
		IL_0043: ret
	} // end of method ModsConfig::SaveFromList

	.method public hidebysig static 
		void RestartFromChangedMods () cil managed noinlining 
	{
		// Method begins at RVA 0xc4930
		// Header size: 12
		// Code size: 65 (0x41)
		.maxstack 11

		IL_0000: call class Verse.WindowStack Verse.Find::get_WindowStack()
		IL_0005: ldstr "ModsChanged"
		IL_000a: call valuetype Verse.TaggedString Verse.Translator::Translate(string)
		IL_000f: ldnull
		IL_0010: ldsfld class [System.Runtime]System.Action Verse.ModsConfig/'<>c'::'<>9__50_0'
		IL_0015: dup
		IL_0016: brtrue.s IL_002f

		IL_0018: pop
		IL_0019: ldsfld class Verse.ModsConfig/'<>c' Verse.ModsConfig/'<>c'::'<>9'
		IL_001e: ldftn instance void Verse.ModsConfig/'<>c'::'<RestartFromChangedMods>b__50_0'()
		IL_0024: newobj instance void [System.Runtime]System.Action::.ctor(object, native int)
		IL_0029: dup
		IL_002a: stsfld class [System.Runtime]System.Action Verse.ModsConfig/'<>c'::'<>9__50_0'

		IL_002f: ldnull
		IL_0030: ldnull
		IL_0031: ldnull
		IL_0032: ldc.i4.0
		IL_0033: ldnull
		IL_0034: ldnull
		IL_0035: ldc.i4.1
		IL_0036: newobj instance void Verse.Dialog_MessageBox::.ctor(valuetype Verse.TaggedString, string, class [System.Runtime]System.Action, string, class [System.Runtime]System.Action, string, bool, class [System.Runtime]System.Action, class [System.Runtime]System.Action, valuetype Verse.WindowLayer)
		IL_003b: callvirt instance void Verse.WindowStack::Add(class Verse.Window)
		IL_0040: ret
	} // end of method ModsConfig::RestartFromChangedMods

	.method public hidebysig static 
		class [System.Collections]System.Collections.Generic.Dictionary`2<string, string> GetModWarnings () cil managed noinlining 
	{
		// Method begins at RVA 0xc4980
		// Header size: 12
		// Code size: 617 (0x269)
		.maxstack 5
		.locals init (
			[0] class Verse.ModsConfig/'<>c__DisplayClass51_0',
			[1] class [System.Collections]System.Collections.Generic.Dictionary`2<string, string>,
			[2] int32,
			[3] class Verse.ModsConfig/'<>c__DisplayClass51_1',
			[4] class Verse.ModMetaData,
			[5] class [System.Runtime]System.Text.StringBuilder,
			[6] class Verse.ModMetaData,
			[7] class [System.Collections]System.Collections.Generic.List`1<string>,
			[8] class [System.Collections]System.Collections.Generic.List`1<string>,
			[9] class [System.Collections]System.Collections.Generic.List`1<string>,
			[10] class [System.Collections]System.Collections.Generic.List`1<string>,
			[11] class [System.Collections]System.Collections.Generic.List`1<string>,
			[12] class [System.Collections]System.Collections.Generic.List`1<string>
		)

		IL_0000: newobj instance void Verse.ModsConfig/'<>c__DisplayClass51_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, string>::.ctor()
		IL_000b: stloc.1
		IL_000c: ldloc.0
		IL_000d: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModsConfig::get_ActiveModsInLoadOrder()
		IL_0012: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0017: stfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass51_0'::mods
		IL_001c: ldc.i4.0
		IL_001d: stloc.2
		IL_001e: br IL_0256
		// loop start (head: IL_0256)
			IL_0023: newobj instance void Verse.ModsConfig/'<>c__DisplayClass51_1'::.ctor()
			IL_0028: stloc.3
			IL_0029: ldloc.3
			IL_002a: ldloc.0
			IL_002b: stfld class Verse.ModsConfig/'<>c__DisplayClass51_0' Verse.ModsConfig/'<>c__DisplayClass51_1'::'CS$<>8__locals1'
			IL_0030: ldloc.3
			IL_0031: ldloc.2
			IL_0032: stfld int32 Verse.ModsConfig/'<>c__DisplayClass51_1'::index
			IL_0037: ldloc.3
			IL_0038: ldfld class Verse.ModsConfig/'<>c__DisplayClass51_0' Verse.ModsConfig/'<>c__DisplayClass51_1'::'CS$<>8__locals1'
			IL_003d: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass51_0'::mods
			IL_0042: ldloc.3
			IL_0043: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass51_1'::index
			IL_0048: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::get_Item(int32)
			IL_004d: stloc.s 4
			IL_004f: ldstr ""
			IL_0054: newobj instance void [System.Runtime]System.Text.StringBuilder::.ctor(string)
			IL_0059: stloc.s 5
			IL_005b: ldloc.s 4
			IL_005d: callvirt instance string Verse.ModMetaData::get_PackageId()
			IL_0062: ldc.i4.0
			IL_0063: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
			IL_0068: stloc.s 6
			IL_006a: ldloc.s 6
			IL_006c: brfalse.s IL_0097

			IL_006e: ldloc.s 4
			IL_0070: ldloc.s 6
			IL_0072: beq.s IL_0097

			IL_0074: ldloc.s 5
			IL_0076: ldstr "ModWithSameIdAlreadyActive"
			IL_007b: ldloc.s 6
			IL_007d: callvirt instance string Verse.ModMetaData::get_Name()
			IL_0082: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
			IL_0087: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
			IL_008c: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
			IL_0091: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::AppendLine(string)
			IL_0096: pop

			IL_0097: ldloc.s 4
			IL_0099: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_IncompatibleWith()
			IL_009e: ldnull
			IL_009f: call class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::FindConflicts(class [System.Collections]System.Collections.Generic.List`1<string>, class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>)
			IL_00a4: stloc.s 7
			IL_00a6: ldloc.s 7
			IL_00a8: call bool Verse.GenCollection::Any<string>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_00ad: brfalse.s IL_00d4

			IL_00af: ldloc.s 5
			IL_00b1: ldstr "ModIncompatibleWithTip"
			IL_00b6: ldloc.s 7
			IL_00b8: ldc.i4.1
			IL_00b9: ldc.i4.0
			IL_00ba: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
			IL_00bf: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
			IL_00c4: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
			IL_00c9: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
			IL_00ce: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::AppendLine(string)
			IL_00d3: pop

			IL_00d4: ldloc.s 4
			IL_00d6: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadBefore()
			IL_00db: ldloc.3
			IL_00dc: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass51_1'::'<GetModWarnings>b__0'(class Verse.ModMetaData)
			IL_00e2: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
			IL_00e7: call class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::FindConflicts(class [System.Collections]System.Collections.Generic.List`1<string>, class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>)
			IL_00ec: stloc.s 8
			IL_00ee: ldloc.s 8
			IL_00f0: call bool Verse.GenCollection::Any<string>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_00f5: brfalse.s IL_011c

			IL_00f7: ldloc.s 5
			IL_00f9: ldstr "ModMustLoadBefore"
			IL_00fe: ldloc.s 8
			IL_0100: ldc.i4.1
			IL_0101: ldc.i4.0
			IL_0102: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
			IL_0107: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
			IL_010c: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
			IL_0111: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
			IL_0116: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::AppendLine(string)
			IL_011b: pop

			IL_011c: ldloc.s 4
			IL_011e: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
			IL_0123: ldloc.3
			IL_0124: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass51_1'::'<GetModWarnings>b__1'(class Verse.ModMetaData)
			IL_012a: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
			IL_012f: call class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::FindConflicts(class [System.Collections]System.Collections.Generic.List`1<string>, class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>)
			IL_0134: stloc.s 9
			IL_0136: ldloc.s 9
			IL_0138: call bool Verse.GenCollection::Any<string>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_013d: brfalse.s IL_0164

			IL_013f: ldloc.s 5
			IL_0141: ldstr "ModMustLoadBefore"
			IL_0146: ldloc.s 9
			IL_0148: ldc.i4.1
			IL_0149: ldc.i4.0
			IL_014a: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
			IL_014f: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
			IL_0154: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
			IL_0159: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
			IL_015e: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::AppendLine(string)
			IL_0163: pop

			IL_0164: ldloc.s 4
			IL_0166: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadAfter()
			IL_016b: ldloc.3
			IL_016c: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass51_1'::'<GetModWarnings>b__2'(class Verse.ModMetaData)
			IL_0172: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
			IL_0177: call class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::FindConflicts(class [System.Collections]System.Collections.Generic.List`1<string>, class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>)
			IL_017c: stloc.s 10
			IL_017e: ldloc.s 10
			IL_0180: call bool Verse.GenCollection::Any<string>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_0185: brfalse.s IL_01ac

			IL_0187: ldloc.s 5
			IL_0189: ldstr "ModMustLoadAfter"
			IL_018e: ldloc.s 10
			IL_0190: ldc.i4.1
			IL_0191: ldc.i4.0
			IL_0192: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
			IL_0197: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
			IL_019c: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
			IL_01a1: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
			IL_01a6: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::AppendLine(string)
			IL_01ab: pop

			IL_01ac: ldloc.s 4
			IL_01ae: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
			IL_01b3: ldloc.3
			IL_01b4: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass51_1'::'<GetModWarnings>b__3'(class Verse.ModMetaData)
			IL_01ba: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
			IL_01bf: call class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::FindConflicts(class [System.Collections]System.Collections.Generic.List`1<string>, class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>)
			IL_01c4: stloc.s 11
			IL_01c6: ldloc.s 11
			IL_01c8: call bool Verse.GenCollection::Any<string>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_01cd: brfalse.s IL_01f4

			IL_01cf: ldloc.s 5
			IL_01d1: ldstr "ModMustLoadAfter"
			IL_01d6: ldloc.s 11
			IL_01d8: ldc.i4.1
			IL_01d9: ldc.i4.0
			IL_01da: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
			IL_01df: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
			IL_01e4: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
			IL_01e9: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
			IL_01ee: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::AppendLine(string)
			IL_01f3: pop

			IL_01f4: ldloc.s 4
			IL_01f6: callvirt instance class [System.Collections]System.Collections.Generic.List`1<class Verse.ModDependency> Verse.ModMetaData::get_Dependencies()
			IL_01fb: call bool Verse.GenCollection::Any<class Verse.ModDependency>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_0200: brfalse.s IL_0239

			IL_0202: ldloc.s 4
			IL_0204: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::UnsatisfiedDependencies()
			IL_0209: stloc.s 12
			IL_020b: ldloc.s 12
			IL_020d: call bool Verse.GenCollection::Any<string>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_0212: brfalse.s IL_0239

			IL_0214: ldloc.s 5
			IL_0216: ldstr "ModUnsatisfiedDependency"
			IL_021b: ldloc.s 12
			IL_021d: ldc.i4.1
			IL_021e: ldc.i4.0
			IL_021f: call string Verse.GenText::ToCommaList(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>, bool, bool)
			IL_0224: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
			IL_0229: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
			IL_022e: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
			IL_0233: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::AppendLine(string)
			IL_0238: pop

			IL_0239: ldloc.1
			IL_023a: ldloc.s 4
			IL_023c: callvirt instance string Verse.ModMetaData::get_PackageId()
			IL_0241: ldloc.s 5
			IL_0243: callvirt instance string [System.Runtime]System.Object::ToString()
			IL_0248: call string Verse.GenText::TrimEndNewlines(string)
			IL_024d: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
			IL_0252: ldloc.2
			IL_0253: ldc.i4.1
			IL_0254: add
			IL_0255: stloc.2

			IL_0256: ldloc.2
			IL_0257: ldloc.0
			IL_0258: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass51_0'::mods
			IL_025d: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::get_Count()
			IL_0262: blt IL_0023
		// end loop

		IL_0267: ldloc.1
		IL_0268: ret
	} // end of method ModsConfig::GetModWarnings

	.method public hidebysig static 
		bool ModHasAnyOrderingIssues (
			class Verse.ModMetaData mod
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4bf8
		// Header size: 12
		// Code size: 119 (0x77)
		.maxstack 3
		.locals init (
			[0] class Verse.ModsConfig/'<>c__DisplayClass52_0'
		)

		IL_0000: newobj instance void Verse.ModsConfig/'<>c__DisplayClass52_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModsConfig::get_ActiveModsInLoadOrder()
		IL_000c: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0011: stfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass52_0'::mods
		IL_0016: ldloc.0
		IL_0017: ldloc.0
		IL_0018: ldfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModsConfig/'<>c__DisplayClass52_0'::mods
		IL_001d: ldarg.0
		IL_001e: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
		IL_0023: stfld int32 Verse.ModsConfig/'<>c__DisplayClass52_0'::index
		IL_0028: ldloc.0
		IL_0029: ldfld int32 Verse.ModsConfig/'<>c__DisplayClass52_0'::index
		IL_002e: ldc.i4.m1
		IL_002f: bne.un.s IL_0033

		IL_0031: ldc.i4.0
		IL_0032: ret

		IL_0033: ldarg.0
		IL_0034: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadBefore()
		IL_0039: ldloc.0
		IL_003a: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass52_0'::'<ModHasAnyOrderingIssues>b__0'(class Verse.ModMetaData)
		IL_0040: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
		IL_0045: call class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::FindConflicts(class [System.Collections]System.Collections.Generic.List`1<string>, class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>)
		IL_004a: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
		IL_004f: ldc.i4.0
		IL_0050: ble.s IL_0054

		IL_0052: ldc.i4.1
		IL_0053: ret

		IL_0054: ldarg.0
		IL_0055: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadAfter()
		IL_005a: ldloc.0
		IL_005b: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass52_0'::'<ModHasAnyOrderingIssues>b__1'(class Verse.ModMetaData)
		IL_0061: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
		IL_0066: call class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig::FindConflicts(class [System.Collections]System.Collections.Generic.List`1<string>, class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>)
		IL_006b: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
		IL_0070: ldc.i4.0
		IL_0071: ble.s IL_0075

		IL_0073: ldc.i4.1
		IL_0074: ret

		IL_0075: ldc.i4.0
		IL_0076: ret
	} // end of method ModsConfig::ModHasAnyOrderingIssues

	.method public hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<string> FindConflicts (
			class [System.Collections]System.Collections.Generic.List`1<string> modsToCheck,
			class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool> predicate
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc4c7c
		// Header size: 12
		// Code size: 83 (0x53)
		.maxstack 2
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<string>,
			[1] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[2] class Verse.ModMetaData
		)

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_0005: stloc.0
		IL_0006: ldarg.0
		IL_0007: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_000c: stloc.1
		.try
		{
			IL_000d: br.s IL_0038
			// loop start (head: IL_0038)
				IL_000f: ldloca.s 1
				IL_0011: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0016: ldc.i4.1
				IL_0017: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
				IL_001c: stloc.2
				IL_001d: ldloc.2
				IL_001e: brfalse.s IL_0038

				IL_0020: ldarg.1
				IL_0021: brfalse.s IL_002c

				IL_0023: ldarg.1
				IL_0024: ldloc.2
				IL_0025: callvirt instance !1 class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::Invoke(!0)
				IL_002a: brfalse.s IL_0038

				IL_002c: ldloc.0
				IL_002d: ldloc.2
				IL_002e: callvirt instance string Verse.ModMetaData::get_Name()
				IL_0033: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

				IL_0038: ldloca.s 1
				IL_003a: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_003f: brtrue.s IL_000f
			// end loop

			IL_0041: leave.s IL_0051
		} // end .try
		finally
		{
			IL_0043: ldloca.s 1
			IL_0045: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_004b: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0050: endfinally
		} // end handler

		IL_0051: ldloc.0
		IL_0052: ret
	} // end of method ModsConfig::FindConflicts

	.method public hidebysig static 
		void TrySortMods () cil managed noinlining 
	{
		// Method begins at RVA 0xc4cec
		// Header size: 12
		// Code size: 399 (0x18f)
		.maxstack 11
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>,
			[1] class Verse.DirectedAcyclicGraph,
			[2] int32,
			[3] int32,
			[4] class Verse.ModMetaData,
			[5] class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
			[6] class Verse.ModsConfig/'<>c__DisplayClass54_0',
			[7] class Verse.ModMetaData,
			[8] class Verse.ModsConfig/'<>c__DisplayClass54_1',
			[9] class Verse.ModMetaData
		)

		IL_0000: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModsConfig::get_ActiveModsInLoadOrder()
		IL_0005: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_000a: stloc.0
		IL_000b: ldloc.0
		IL_000c: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::get_Count()
		IL_0011: newobj instance void Verse.DirectedAcyclicGraph::.ctor(int32)
		IL_0016: stloc.1
		IL_0017: ldc.i4.0
		IL_0018: stloc.3
		IL_0019: br IL_010b
		// loop start (head: IL_010b)
			IL_001e: ldloc.0
			IL_001f: ldloc.3
			IL_0020: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::get_Item(int32)
			IL_0025: stloc.s 4
			IL_0027: ldloc.s 4
			IL_0029: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadBefore()
			IL_002e: ldloc.s 4
			IL_0030: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadBefore()
			IL_0035: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Concat<string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
			IL_003a: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
			IL_003f: stloc.s 5
			.try
			{
				IL_0041: br.s IL_0080
				// loop start (head: IL_0080)
					IL_0043: newobj instance void Verse.ModsConfig/'<>c__DisplayClass54_0'::.ctor()
					IL_0048: stloc.s 6
					IL_004a: ldloc.s 6
					IL_004c: ldloc.s 5
					IL_004e: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
					IL_0053: stfld string Verse.ModsConfig/'<>c__DisplayClass54_0'::before
					IL_0058: ldloc.0
					IL_0059: ldloc.s 6
					IL_005b: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass54_0'::'<TrySortMods>b__0'(class Verse.ModMetaData)
					IL_0061: newobj instance void class [System.Runtime]System.Predicate`1<class Verse.ModMetaData>::.ctor(object, native int)
					IL_0066: call !!0 Verse.GenCollection::FirstOrDefault<class Verse.ModMetaData>(class [System.Collections]System.Collections.Generic.List`1<!!0>, class [System.Runtime]System.Predicate`1<!!0>)
					IL_006b: stloc.s 7
					IL_006d: ldloc.s 7
					IL_006f: brfalse.s IL_0080

					IL_0071: ldloc.1
					IL_0072: ldloc.0
					IL_0073: ldloc.s 7
					IL_0075: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
					IL_007a: ldloc.3
					IL_007b: callvirt instance void Verse.DirectedAcyclicGraph::AddEdge(int32, int32)

					IL_0080: ldloc.s 5
					IL_0082: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
					IL_0087: brtrue.s IL_0043
				// end loop

				IL_0089: leave.s IL_0097
			} // end .try
			finally
			{
				IL_008b: ldloc.s 5
				IL_008d: brfalse.s IL_0096

				IL_008f: ldloc.s 5
				IL_0091: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

				IL_0096: endfinally
			} // end handler

			IL_0097: ldloc.s 4
			IL_0099: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_LoadAfter()
			IL_009e: ldloc.s 4
			IL_00a0: callvirt instance class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModMetaData::get_ForceLoadAfter()
			IL_00a5: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Concat<string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
			IL_00aa: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
			IL_00af: stloc.s 5
			.try
			{
				IL_00b1: br.s IL_00f0
				// loop start (head: IL_00f0)
					IL_00b3: newobj instance void Verse.ModsConfig/'<>c__DisplayClass54_1'::.ctor()
					IL_00b8: stloc.s 8
					IL_00ba: ldloc.s 8
					IL_00bc: ldloc.s 5
					IL_00be: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
					IL_00c3: stfld string Verse.ModsConfig/'<>c__DisplayClass54_1'::after
					IL_00c8: ldloc.0
					IL_00c9: ldloc.s 8
					IL_00cb: ldftn instance bool Verse.ModsConfig/'<>c__DisplayClass54_1'::'<TrySortMods>b__1'(class Verse.ModMetaData)
					IL_00d1: newobj instance void class [System.Runtime]System.Predicate`1<class Verse.ModMetaData>::.ctor(object, native int)
					IL_00d6: call !!0 Verse.GenCollection::FirstOrDefault<class Verse.ModMetaData>(class [System.Collections]System.Collections.Generic.List`1<!!0>, class [System.Runtime]System.Predicate`1<!!0>)
					IL_00db: stloc.s 9
					IL_00dd: ldloc.s 9
					IL_00df: brfalse.s IL_00f0

					IL_00e1: ldloc.1
					IL_00e2: ldloc.3
					IL_00e3: ldloc.0
					IL_00e4: ldloc.s 9
					IL_00e6: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::IndexOf(!0)
					IL_00eb: callvirt instance void Verse.DirectedAcyclicGraph::AddEdge(int32, int32)

					IL_00f0: ldloc.s 5
					IL_00f2: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
					IL_00f7: brtrue.s IL_00b3
				// end loop

				IL_00f9: leave.s IL_0107
			} // end .try
			finally
			{
				IL_00fb: ldloc.s 5
				IL_00fd: brfalse.s IL_0106

				IL_00ff: ldloc.s 5
				IL_0101: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

				IL_0106: endfinally
			} // end handler

			IL_0107: ldloc.3
			IL_0108: ldc.i4.1
			IL_0109: add
			IL_010a: stloc.3

			IL_010b: ldloc.3
			IL_010c: ldloc.0
			IL_010d: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::get_Count()
			IL_0112: blt IL_001e
		// end loop

		IL_0117: ldloc.1
		IL_0118: callvirt instance int32 Verse.DirectedAcyclicGraph::FindCycle()
		IL_011d: stloc.2
		IL_011e: ldloc.2
		IL_011f: ldc.i4.m1
		IL_0120: beq.s IL_0183

		IL_0122: call class Verse.WindowStack Verse.Find::get_WindowStack()
		IL_0127: brfalse.s IL_015d

		IL_0129: call class Verse.WindowStack Verse.Find::get_WindowStack()
		IL_012e: ldstr "ModCyclicDependency"
		IL_0133: ldloc.0
		IL_0134: ldloc.2
		IL_0135: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::get_Item(int32)
		IL_013a: callvirt instance string Verse.ModMetaData::get_Name()
		IL_013f: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
		IL_0144: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
		IL_0149: ldnull
		IL_014a: ldnull
		IL_014b: ldnull
		IL_014c: ldnull
		IL_014d: ldnull
		IL_014e: ldc.i4.0
		IL_014f: ldnull
		IL_0150: ldnull
		IL_0151: ldc.i4.1
		IL_0152: newobj instance void Verse.Dialog_MessageBox::.ctor(valuetype Verse.TaggedString, string, class [System.Runtime]System.Action, string, class [System.Runtime]System.Action, string, bool, class [System.Runtime]System.Action, class [System.Runtime]System.Action, valuetype Verse.WindowLayer)
		IL_0157: callvirt instance void Verse.WindowStack::Add(class Verse.Window)
		IL_015c: ret

		IL_015d: ldstr "ModCyclicDependency"
		IL_0162: ldloc.0
		IL_0163: ldloc.2
		IL_0164: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::get_Item(int32)
		IL_0169: callvirt instance string Verse.ModMetaData::get_Name()
		IL_016e: call valuetype Verse.NamedArgument Verse.NamedArgument::op_Implicit(string)
		IL_0173: call valuetype Verse.TaggedString Verse.TranslatorFormattedStringExtensions::Translate(string, valuetype Verse.NamedArgument)
		IL_0178: call string Verse.TaggedString::op_Implicit(valuetype Verse.TaggedString)
		IL_017d: call void Verse.Log::Error(string)
		IL_0182: ret

		IL_0183: ldloc.1
		IL_0184: callvirt instance class [System.Collections]System.Collections.Generic.List`1<int32> Verse.DirectedAcyclicGraph::TopologicalSort()
		IL_0189: call void Verse.ModsConfig::Reorder(class [System.Collections]System.Collections.Generic.List`1<int32>)
		IL_018e: ret
	} // end of method ModsConfig::TrySortMods

	.method public hidebysig static 
		void RecacheActiveMods () cil managed noinlining 
	{
		// Method begins at RVA 0xc4ea4
		// Header size: 12
		// Code size: 155 (0x9b)
		.maxstack 2
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[1] string
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.ModsConfig::activeModsHashSet
		IL_0005: callvirt instance void class [System.Collections]System.Collections.Generic.HashSet`1<string>::Clear()
		IL_000a: ldsfld class Verse.ModsConfig/ModsConfigData Verse.ModsConfig::data
		IL_000f: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModsConfig/ModsConfigData::activeMods
		IL_0014: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_0019: stloc.0
		.try
		{
			IL_001a: br.s IL_0030
			// loop start (head: IL_0030)
				IL_001c: ldloca.s 0
				IL_001e: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0023: stloc.1
				IL_0024: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.ModsConfig::activeModsHashSet
				IL_0029: ldloc.1
				IL_002a: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
				IL_002f: pop

				IL_0030: ldloca.s 0
				IL_0032: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0037: brtrue.s IL_001c
			// end loop

			IL_0039: leave.s IL_0049
		} // end .try
		finally
		{
			IL_003b: ldloca.s 0
			IL_003d: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0043: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0048: endfinally
		} // end handler

		IL_0049: ldstr "ludeon.rimworld.royalty"
		IL_004e: call bool Verse.ModsConfig::IsActive(string)
		IL_0053: stsfld bool Verse.ModsConfig::royaltyActive
		IL_0058: ldstr "ludeon.rimworld.ideology"
		IL_005d: call bool Verse.ModsConfig::IsActive(string)
		IL_0062: stsfld bool Verse.ModsConfig::ideologyActive
		IL_0067: ldstr "ludeon.rimworld.biotech"
		IL_006c: call bool Verse.ModsConfig::IsActive(string)
		IL_0071: stsfld bool Verse.ModsConfig::biotechActive
		IL_0076: ldstr "ludeon.rimworld.anomaly"
		IL_007b: call bool Verse.ModsConfig::IsActive(string)
		IL_0080: stsfld bool Verse.ModsConfig::anomalyActive
		IL_0085: ldstr "ludeon.rimworld.odyssey"
		IL_008a: call bool Verse.ModsConfig::IsActive(string)
		IL_008f: stsfld bool Verse.ModsConfig::odysseyActive
		IL_0094: ldc.i4.1
		IL_0095: stsfld bool Verse.ModsConfig::activeModsInLoadOrderCachedDirty
		IL_009a: ret
	} // end of method ModsConfig::RecacheActiveMods

	// Properties
	.property class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> ActiveModsInLoadOrder()
	{
		.get class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModsConfig::get_ActiveModsInLoadOrder()
	}
	.property class RimWorld.ExpansionDef LastInstalledExpansion()
	{
		.get class RimWorld.ExpansionDef Verse.ModsConfig::get_LastInstalledExpansion()
	}
	.property bool RoyaltyActive()
	{
		.get bool Verse.ModsConfig::get_RoyaltyActive()
	}
	.property bool IdeologyActive()
	{
		.get bool Verse.ModsConfig::get_IdeologyActive()
	}
	.property bool BiotechActive()
	{
		.get bool Verse.ModsConfig::get_BiotechActive()
	}
	.property bool AnomalyActive()
	{
		.get bool Verse.ModsConfig::get_AnomalyActive()
	}
	.property bool OdysseyActive()
	{
		.get bool Verse.ModsConfig::get_OdysseyActive()
	}

} // end of class Verse.ModsConfig
