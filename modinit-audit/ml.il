// IL code: Assembly-CSharp
.class public auto ansi abstract sealed Verse.ModLister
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
		.field public static initonly class Verse.ModLister/'<>c' '<>9'
		.field public static class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool> '<>9__15_0'
		.field public static class [System.Runtime]System.Func`2<class Verse.ModMetaData, class [System.Runtime]System.IO.DirectoryInfo> '<>9__15_1'
		.field public static class [System.Runtime]System.Func`2<class RimWorld.ExpansionDef, bool> '<>9__17_0'
		.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string> '<>9__32_3'
		.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string> '<>9__32_4'
		.field public static class [System.Runtime]System.Func`2<class Verse.Steam.WorkshopItem, bool> '<>9__32_5'
		.field public static class [System.Runtime]System.Predicate`1<class Verse.ModMetaData> '<>9__32_1'
		.field public static class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool> '<>9__32_2'

		// Methods
		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0xc175d
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void Verse.ModLister/'<>c'::.ctor()
			IL_0005: stsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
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
			instance bool '<get_AllActiveModDirs>b__15_0' (
				class Verse.ModMetaData mod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc1769
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance bool Verse.ModMetaData::get_Active()
			IL_0006: ret
		} // end of method '<>c'::'<get_AllActiveModDirs>b__15_0'

		.method public hidebysig 
			instance class [System.Runtime]System.IO.DirectoryInfo '<get_AllActiveModDirs>b__15_1' (
				class Verse.ModMetaData mod
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc1771
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
			IL_0006: ret
		} // end of method '<>c'::'<get_AllActiveModDirs>b__15_1'

		.method public hidebysig 
			instance bool '<get_AllExpansions>b__17_0' (
				class RimWorld.ExpansionDef e
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc177c
			// Header size: 12
			// Code size: 25 (0x19)
			.maxstack 2
			.locals init (
				[0] class Verse.ModMetaData
			)

			IL_0000: ldarg.1
			IL_0001: ldfld string RimWorld.ExpansionDef::linkedMod
			IL_0006: ldc.i4.0
			IL_0007: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
			IL_000c: stloc.0
			IL_000d: ldloc.0
			IL_000e: brfalse.s IL_0017

			IL_0010: ldloc.0
			IL_0011: callvirt instance bool Verse.ModMetaData::get_Official()
			IL_0016: ret

			IL_0017: ldc.i4.1
			IL_0018: ret
		} // end of method '<>c'::'<get_AllExpansions>b__17_0'

		.method public hidebysig 
			instance string '<RebuildModList>b__32_3' (
				class [System.Runtime]System.IO.DirectoryInfo d
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc17a1
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
			IL_0006: ret
		} // end of method '<>c'::'<RebuildModList>b__32_3'

		.method public hidebysig 
			instance string '<RebuildModList>b__32_4' (
				class [System.Runtime]System.IO.DirectoryInfo d
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc17a1
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
			IL_0006: ret
		} // end of method '<>c'::'<RebuildModList>b__32_4'

		.method public hidebysig 
			instance bool '<RebuildModList>b__32_5' (
				class Verse.Steam.WorkshopItem it
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc17a9
			// Header size: 1
			// Code size: 10 (0xa)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: isinst Verse.Steam.WorkshopItem_Mod
			IL_0006: ldnull
			IL_0007: cgt.un
			IL_0009: ret
		} // end of method '<>c'::'<RebuildModList>b__32_5'

		.method public hidebysig 
			instance bool '<RebuildModList>b__32_1' (
				class Verse.ModMetaData m
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc1769
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance bool Verse.ModMetaData::get_Active()
			IL_0006: ret
		} // end of method '<>c'::'<RebuildModList>b__32_1'

		.method public hidebysig 
			instance bool '<RebuildModList>b__32_2' (
				class Verse.ModMetaData m
			) cil managed noinlining 
		{
			// Method begins at RVA 0x40552
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance bool Verse.ModMetaData::get_IsCoreMod()
			IL_0006: ret
		} // end of method '<>c'::'<RebuildModList>b__32_2'

	} // end of class <>c

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass32_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public string s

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
		} // end of method '<>c__DisplayClass32_0'::.ctor

		.method public hidebysig 
			instance void '<RebuildModList>b__0' (
				string log
			) cil managed noinlining 
		{
			// Method begins at RVA 0xc17b4
			// Header size: 1
			// Code size: 24 (0x18)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.0
			IL_0002: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
			IL_0007: ldstr "\n   "
			IL_000c: ldarg.1
			IL_000d: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0012: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
			IL_0017: ret
		} // end of method '<>c__DisplayClass32_0'::'<RebuildModList>b__0'

	} // end of class <>c__DisplayClass32_0


	// Fields
	.field public static class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> mods
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> modsByPackageId
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> modsByPackageIdIgnorePostfix
	.field public static bool modListBuilt
	.field public static bool rebuildingModList
	.field public static bool nestedRebuildInProgress
	.field public static class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> AllExpansionsCached
	.field public static bool royaltyInstalled
	.field public static bool ideologyInstalled
	.field public static bool biotechInstalled
	.field public static bool anomalyInstalled
	.field public static bool odysseyInstalled

	// Methods
	.method public hidebysig specialname static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> get_AllInstalledMods () cil managed noinlining 
	{
		// Method begins at RVA 0xc0b13
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_0005: ret
	} // end of method ModLister::get_AllInstalledMods

	.method public hidebysig specialname static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.IO.DirectoryInfo> get_AllActiveModDirs () cil managed noinlining 
	{
		// Method begins at RVA 0xc0b1c
		// Header size: 12
		// Code size: 78 (0x4e)
		.maxstack 3

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_0005: ldsfld class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool> Verse.ModLister/'<>c'::'<>9__15_0'
		IL_000a: dup
		IL_000b: brtrue.s IL_0024

		IL_000d: pop
		IL_000e: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_0013: ldftn instance bool Verse.ModLister/'<>c'::'<get_AllActiveModDirs>b__15_0'(class Verse.ModMetaData)
		IL_0019: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
		IL_001e: dup
		IL_001f: stsfld class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool> Verse.ModLister/'<>c'::'<>9__15_0'

		IL_0024: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0029: ldsfld class [System.Runtime]System.Func`2<class Verse.ModMetaData, class [System.Runtime]System.IO.DirectoryInfo> Verse.ModLister/'<>c'::'<>9__15_1'
		IL_002e: dup
		IL_002f: brtrue.s IL_0048

		IL_0031: pop
		IL_0032: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_0037: ldftn instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModLister/'<>c'::'<get_AllActiveModDirs>b__15_1'(class Verse.ModMetaData)
		IL_003d: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, class [System.Runtime]System.IO.DirectoryInfo>::.ctor(object, native int)
		IL_0042: dup
		IL_0043: stsfld class [System.Runtime]System.Func`2<class Verse.ModMetaData, class [System.Runtime]System.IO.DirectoryInfo> Verse.ModLister/'<>c'::'<>9__15_1'

		IL_0048: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1> [System.Linq]System.Linq.Enumerable::Select<class Verse.ModMetaData, class [System.Runtime]System.IO.DirectoryInfo>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
		IL_004d: ret
	} // end of method ModLister::get_AllActiveModDirs

	.method public hidebysig specialname static 
		class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> get_AllExpansions () cil managed noinlining 
	{
		// Method begins at RVA 0xc0b78
		// Header size: 12
		// Code size: 69 (0x45)
		.maxstack 3

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> Verse.ModLister::AllExpansionsCached
		IL_0005: call bool Verse.GenList::NullOrEmpty<class RimWorld.ExpansionDef>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
		IL_000a: brfalse.s IL_003f

		IL_000c: call class [System.Collections]System.Collections.Generic.List`1<!0> class Verse.DefDatabase`1<class RimWorld.ExpansionDef>::get_AllDefsListForReading()
		IL_0011: ldsfld class [System.Runtime]System.Func`2<class RimWorld.ExpansionDef, bool> Verse.ModLister/'<>c'::'<>9__17_0'
		IL_0016: dup
		IL_0017: brtrue.s IL_0030

		IL_0019: pop
		IL_001a: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_001f: ldftn instance bool Verse.ModLister/'<>c'::'<get_AllExpansions>b__17_0'(class RimWorld.ExpansionDef)
		IL_0025: newobj instance void class [System.Runtime]System.Func`2<class RimWorld.ExpansionDef, bool>::.ctor(object, native int)
		IL_002a: dup
		IL_002b: stsfld class [System.Runtime]System.Func`2<class RimWorld.ExpansionDef, bool> Verse.ModLister/'<>c'::'<>9__17_0'

		IL_0030: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<class RimWorld.ExpansionDef>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0035: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<class RimWorld.ExpansionDef>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_003a: stsfld class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> Verse.ModLister::AllExpansionsCached

		IL_003f: ldsfld class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> Verse.ModLister::AllExpansionsCached
		IL_0044: ret
	} // end of method ModLister::get_AllExpansions

	.method public hidebysig specialname static 
		bool get_RoyaltyInstalled () cil managed noinlining 
	{
		// Method begins at RVA 0xc0bc9
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModLister::royaltyInstalled
		IL_0005: ret
	} // end of method ModLister::get_RoyaltyInstalled

	.method public hidebysig specialname static 
		bool get_IdeologyInstalled () cil managed noinlining 
	{
		// Method begins at RVA 0xc0bd0
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModLister::ideologyInstalled
		IL_0005: ret
	} // end of method ModLister::get_IdeologyInstalled

	.method public hidebysig specialname static 
		bool get_BiotechInstalled () cil managed noinlining 
	{
		// Method begins at RVA 0xc0bd7
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModLister::biotechInstalled
		IL_0005: ret
	} // end of method ModLister::get_BiotechInstalled

	.method public hidebysig specialname static 
		bool get_AnomalyInstalled () cil managed noinlining 
	{
		// Method begins at RVA 0xc0bde
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModLister::anomalyInstalled
		IL_0005: ret
	} // end of method ModLister::get_AnomalyInstalled

	.method public hidebysig specialname static 
		bool get_OdysseyInstalled () cil managed noinlining 
	{
		// Method begins at RVA 0xc0be5
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModLister::odysseyInstalled
		IL_0005: ret
	} // end of method ModLister::get_OdysseyInstalled

	.method public hidebysig specialname static 
		bool get_ShouldLogIssues () cil managed noinlining 
	{
		// Method begins at RVA 0xc0bec
		// Header size: 1
		// Code size: 18 (0x12)
		.maxstack 8

		IL_0000: ldsfld bool Verse.ModLister::modListBuilt
		IL_0005: brtrue.s IL_0010

		IL_0007: ldsfld bool Verse.ModLister::nestedRebuildInProgress
		IL_000c: ldc.i4.0
		IL_000d: ceq
		IL_000f: ret

		IL_0010: ldc.i4.0
		IL_0011: ret
	} // end of method ModLister::get_ShouldLogIssues

	.method public hidebysig specialname rtspecialname static 
		void .cctor () cil managed noinlining 
	{
		// Method begins at RVA 0xc0bff
		// Header size: 1
		// Code size: 52 (0x34)
		.maxstack 8

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::.ctor()
		IL_0005: stsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_000a: call class [System.Runtime]System.StringComparer [System.Runtime]System.StringComparer::get_CurrentCultureIgnoreCase()
		IL_000f: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::.ctor(class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<!0>)
		IL_0014: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0019: call class [System.Runtime]System.StringComparer [System.Runtime]System.StringComparer::get_CurrentCultureIgnoreCase()
		IL_001e: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::.ctor(class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<!0>)
		IL_0023: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix
		IL_0028: call void Verse.ModLister::RebuildModList()
		IL_002d: ldc.i4.1
		IL_002e: stsfld bool Verse.ModLister::modListBuilt
		IL_0033: ret
	} // end of method ModLister::.cctor

	.method public hidebysig static 
		void EnsureInit () cil managed noinlining 
	{
		// Method begins at RVA 0x2c4d
		// Header size: 1
		// Code size: 1 (0x1)
		.maxstack 8

		IL_0000: ret
	} // end of method ModLister::EnsureInit

	.method public hidebysig static 
		void RebuildModList () cil managed noinlining 
	{
		// Method begins at RVA 0xc0c34
		// Header size: 12
		// Code size: 708 (0x2c4)
		.maxstack 4
		.locals init (
			[0] class Verse.ModLister/'<>c__DisplayClass32_0',
			[1] class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
			[2] class Verse.ModMetaData,
			[3] class Verse.ModMetaData,
			[4] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.Steam.WorkshopItem>,
			[5] class Verse.ModMetaData
		)

		IL_0000: newobj instance void Verse.ModLister/'<>c__DisplayClass32_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldsfld bool Verse.ModLister::rebuildingModList
		IL_000b: stsfld bool Verse.ModLister::nestedRebuildInProgress
		IL_0010: ldc.i4.1
		IL_0011: stsfld bool Verse.ModLister::rebuildingModList
		IL_0016: ldloc.0
		IL_0017: ldstr "Rebuilding mods list"
		IL_001c: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_0021: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_0026: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Clear()
		IL_002b: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::Clear()
		IL_0035: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix
		IL_003a: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::Clear()
		IL_003f: call void Verse.Steam.WorkshopItems::EnsureInit()
		IL_0044: ldc.i4.1
		IL_0045: call void Verse.DirectXmlCrossRefLoader::ResolveAllWantedCrossReferences(valuetype Verse.FailMode)
		IL_004a: ldloc.0
		IL_004b: ldloc.0
		IL_004c: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_0051: ldstr "\nAdding official mods from content folder:"
		IL_0056: call string [System.Runtime]System.String::Concat(string, string)
		IL_005b: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_0060: call string Verse.GenFilePaths::get_OfficialModsFolderPath()
		IL_0065: newobj instance void [System.Runtime]System.IO.DirectoryInfo::.ctor(string)
		IL_006a: call instance class [System.Runtime]System.IO.DirectoryInfo[] [System.Runtime]System.IO.DirectoryInfo::GetDirectories()
		IL_006f: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string> Verse.ModLister/'<>c'::'<>9__32_3'
		IL_0074: dup
		IL_0075: brtrue.s IL_008e

		IL_0077: pop
		IL_0078: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_007d: ldftn instance string Verse.ModLister/'<>c'::'<RebuildModList>b__32_3'(class [System.Runtime]System.IO.DirectoryInfo)
		IL_0083: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string>::.ctor(object, native int)
		IL_0088: dup
		IL_0089: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string> Verse.ModLister/'<>c'::'<>9__32_3'

		IL_008e: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1> [System.Linq]System.Linq.Enumerable::Select<class [System.Runtime]System.IO.DirectoryInfo, string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
		IL_0093: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
		IL_0098: stloc.1
		.try
		{
			IL_0099: br.s IL_00cc
			// loop start (head: IL_00cc)
				IL_009b: ldloc.1
				IL_009c: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
				IL_00a1: ldc.i4.1
				IL_00a2: newobj instance void Verse.ModMetaData::.ctor(string, bool)
				IL_00a7: stloc.2
				IL_00a8: ldloc.2
				IL_00a9: call bool Verse.ModLister::TryAddMod(class Verse.ModMetaData)
				IL_00ae: brfalse.s IL_00cc

				IL_00b0: ldloc.0
				IL_00b1: ldloc.0
				IL_00b2: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
				IL_00b7: ldstr "\n  Adding "
				IL_00bc: ldloc.2
				IL_00bd: callvirt instance string Verse.ModMetaData::ToStringLong()
				IL_00c2: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_00c7: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s

				IL_00cc: ldloc.1
				IL_00cd: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_00d2: brtrue.s IL_009b
			// end loop

			IL_00d4: leave.s IL_00e0
		} // end .try
		finally
		{
			IL_00d6: ldloc.1
			IL_00d7: brfalse.s IL_00df

			IL_00d9: ldloc.1
			IL_00da: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_00df: endfinally
		} // end handler

		IL_00e0: ldloc.0
		IL_00e1: ldloc.0
		IL_00e2: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_00e7: ldstr "\nAdding mods from mods folder:"
		IL_00ec: call string [System.Runtime]System.String::Concat(string, string)
		IL_00f1: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_00f6: call string Verse.GenFilePaths::get_ModsFolderPath()
		IL_00fb: newobj instance void [System.Runtime]System.IO.DirectoryInfo::.ctor(string)
		IL_0100: call instance class [System.Runtime]System.IO.DirectoryInfo[] [System.Runtime]System.IO.DirectoryInfo::GetDirectories()
		IL_0105: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string> Verse.ModLister/'<>c'::'<>9__32_4'
		IL_010a: dup
		IL_010b: brtrue.s IL_0124

		IL_010d: pop
		IL_010e: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_0113: ldftn instance string Verse.ModLister/'<>c'::'<RebuildModList>b__32_4'(class [System.Runtime]System.IO.DirectoryInfo)
		IL_0119: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string>::.ctor(object, native int)
		IL_011e: dup
		IL_011f: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.IO.DirectoryInfo, string> Verse.ModLister/'<>c'::'<>9__32_4'

		IL_0124: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1> [System.Linq]System.Linq.Enumerable::Select<class [System.Runtime]System.IO.DirectoryInfo, string>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, !!1>)
		IL_0129: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
		IL_012e: stloc.1
		.try
		{
			IL_012f: br.s IL_0162
			// loop start (head: IL_0162)
				IL_0131: ldloc.1
				IL_0132: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
				IL_0137: ldc.i4.0
				IL_0138: newobj instance void Verse.ModMetaData::.ctor(string, bool)
				IL_013d: stloc.3
				IL_013e: ldloc.3
				IL_013f: call bool Verse.ModLister::TryAddMod(class Verse.ModMetaData)
				IL_0144: brfalse.s IL_0162

				IL_0146: ldloc.0
				IL_0147: ldloc.0
				IL_0148: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
				IL_014d: ldstr "\n  Adding "
				IL_0152: ldloc.3
				IL_0153: callvirt instance string Verse.ModMetaData::ToStringLong()
				IL_0158: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_015d: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s

				IL_0162: ldloc.1
				IL_0163: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0168: brtrue.s IL_0131
			// end loop

			IL_016a: leave.s IL_0176
		} // end .try
		finally
		{
			IL_016c: ldloc.1
			IL_016d: brfalse.s IL_0175

			IL_016f: ldloc.1
			IL_0170: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0175: endfinally
		} // end handler

		IL_0176: ldloc.0
		IL_0177: ldloc.0
		IL_0178: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_017d: ldstr "\nAdding mods from Steam:"
		IL_0182: call string [System.Runtime]System.String::Concat(string, string)
		IL_0187: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_018c: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.Steam.WorkshopItem> Verse.Steam.WorkshopItems::get_AllSubscribedItems()
		IL_0191: ldsfld class [System.Runtime]System.Func`2<class Verse.Steam.WorkshopItem, bool> Verse.ModLister/'<>c'::'<>9__32_5'
		IL_0196: dup
		IL_0197: brtrue.s IL_01b0

		IL_0199: pop
		IL_019a: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_019f: ldftn instance bool Verse.ModLister/'<>c'::'<RebuildModList>b__32_5'(class Verse.Steam.WorkshopItem)
		IL_01a5: newobj instance void class [System.Runtime]System.Func`2<class Verse.Steam.WorkshopItem, bool>::.ctor(object, native int)
		IL_01aa: dup
		IL_01ab: stsfld class [System.Runtime]System.Func`2<class Verse.Steam.WorkshopItem, bool> Verse.ModLister/'<>c'::'<>9__32_5'

		IL_01b0: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<class Verse.Steam.WorkshopItem>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_01b5: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.Steam.WorkshopItem>::GetEnumerator()
		IL_01ba: stloc.s 4
		.try
		{
			IL_01bc: br.s IL_01f2
			// loop start (head: IL_01f2)
				IL_01be: ldloc.s 4
				IL_01c0: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.Steam.WorkshopItem>::get_Current()
				IL_01c5: newobj instance void Verse.ModMetaData::.ctor(class Verse.Steam.WorkshopItem)
				IL_01ca: stloc.s 5
				IL_01cc: ldloc.s 5
				IL_01ce: call bool Verse.ModLister::TryAddMod(class Verse.ModMetaData)
				IL_01d3: brfalse.s IL_01f2

				IL_01d5: ldloc.0
				IL_01d6: ldloc.0
				IL_01d7: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
				IL_01dc: ldstr "\n  Adding "
				IL_01e1: ldloc.s 5
				IL_01e3: callvirt instance string Verse.ModMetaData::ToStringLong()
				IL_01e8: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_01ed: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s

				IL_01f2: ldloc.s 4
				IL_01f4: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_01f9: brtrue.s IL_01be
			// end loop

			IL_01fb: leave.s IL_0209
		} // end .try
		finally
		{
			IL_01fd: ldloc.s 4
			IL_01ff: brfalse.s IL_0208

			IL_0201: ldloc.s 4
			IL_0203: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0208: endfinally
		} // end handler

		IL_0209: ldloc.0
		IL_020a: ldloc.0
		IL_020b: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_0210: ldstr "\nDeactivating not-installed mods:"
		IL_0215: call string [System.Runtime]System.String::Concat(string, string)
		IL_021a: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_021f: ldloc.0
		IL_0220: ldftn instance void Verse.ModLister/'<>c__DisplayClass32_0'::'<RebuildModList>b__0'(string)
		IL_0226: newobj instance void class [System.Runtime]System.Action`1<string>::.ctor(object, native int)
		IL_022b: call void Verse.ModsConfig::DeactivateNotInstalledMods(class [System.Runtime]System.Action`1<string>)
		IL_0230: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_0235: ldsfld class [System.Runtime]System.Predicate`1<class Verse.ModMetaData> Verse.ModLister/'<>c'::'<>9__32_1'
		IL_023a: dup
		IL_023b: brtrue.s IL_0254

		IL_023d: pop
		IL_023e: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_0243: ldftn instance bool Verse.ModLister/'<>c'::'<RebuildModList>b__32_1'(class Verse.ModMetaData)
		IL_0249: newobj instance void class [System.Runtime]System.Predicate`1<class Verse.ModMetaData>::.ctor(object, native int)
		IL_024e: dup
		IL_024f: stsfld class [System.Runtime]System.Predicate`1<class Verse.ModMetaData> Verse.ModLister/'<>c'::'<>9__32_1'

		IL_0254: call int32 Verse.GenCollection::Count<class Verse.ModMetaData>(class [System.Collections]System.Collections.Generic.List`1<!!0>, class [System.Runtime]System.Predicate`1<!!0>)
		IL_0259: brtrue.s IL_02a0

		IL_025b: ldloc.0
		IL_025c: ldloc.0
		IL_025d: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_0262: ldstr "\nThere are no active mods. Activating Core mod."
		IL_0267: call string [System.Runtime]System.String::Concat(string, string)
		IL_026c: stfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_0271: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_0276: ldsfld class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool> Verse.ModLister/'<>c'::'<>9__32_2'
		IL_027b: dup
		IL_027c: brtrue.s IL_0295

		IL_027e: pop
		IL_027f: ldsfld class Verse.ModLister/'<>c' Verse.ModLister/'<>c'::'<>9'
		IL_0284: ldftn instance bool Verse.ModLister/'<>c'::'<RebuildModList>b__32_2'(class Verse.ModMetaData)
		IL_028a: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool>::.ctor(object, native int)
		IL_028f: dup
		IL_0290: stsfld class [System.Runtime]System.Func`2<class Verse.ModMetaData, bool> Verse.ModLister/'<>c'::'<>9__32_2'

		IL_0295: call !!0 [System.Linq]System.Linq.Enumerable::First<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_029a: ldc.i4.1
		IL_029b: callvirt instance void Verse.ModMetaData::set_Active(bool)

		IL_02a0: call void Verse.ModLister::RecacheExpansionsInstalled()
		IL_02a5: call bool Verse.Prefs::get_LogVerbose()
		IL_02aa: brfalse.s IL_02b7

		IL_02ac: ldloc.0
		IL_02ad: ldfld string Verse.ModLister/'<>c__DisplayClass32_0'::s
		IL_02b2: call void Verse.Log::Message(string)

		IL_02b7: ldc.i4.0
		IL_02b8: stsfld bool Verse.ModLister::rebuildingModList
		IL_02bd: ldc.i4.0
		IL_02be: stsfld bool Verse.ModLister::nestedRebuildInProgress
		IL_02c3: ret
	} // end of method ModLister::RebuildModList

	.method public hidebysig static 
		int32 InstalledModsListHash (
			bool activeOnly
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc0f2c
		// Header size: 12
		// Code size: 92 (0x5c)
		.maxstack 3
		.locals init (
			[0] int32,
			[1] int32,
			[2] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>,
			[3] class Verse.ModMetaData
		)

		IL_0000: ldc.i4.s 17
		IL_0002: stloc.0
		IL_0003: ldc.i4.0
		IL_0004: stloc.1
		IL_0005: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModsConfig::get_ActiveModsInLoadOrder()
		IL_000a: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData>::GetEnumerator()
		IL_000f: stloc.2
		.try
		{
			IL_0010: br.s IL_0046
			// loop start (head: IL_0046)
				IL_0012: ldloc.2
				IL_0013: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModMetaData>::get_Current()
				IL_0018: stloc.3
				IL_0019: ldarg.0
				IL_001a: brfalse.s IL_0029

				IL_001c: ldloc.3
				IL_001d: callvirt instance string Verse.ModMetaData::get_PackageId()
				IL_0022: call bool Verse.ModsConfig::IsActive(string)
				IL_0027: brfalse.s IL_0046

				IL_0029: ldloc.0
				IL_002a: ldc.i4.s 31
				IL_002c: mul
				IL_002d: ldloc.3
				IL_002e: callvirt instance int32 [System.Runtime]System.Object::GetHashCode()
				IL_0033: add
				IL_0034: stloc.0
				IL_0035: ldloc.0
				IL_0036: ldc.i4.s 31
				IL_0038: mul
				IL_0039: ldloc.1
				IL_003a: ldc.i4 2654241
				IL_003f: mul
				IL_0040: add
				IL_0041: stloc.0
				IL_0042: ldloc.1
				IL_0043: ldc.i4.1
				IL_0044: add
				IL_0045: stloc.1

				IL_0046: ldloc.2
				IL_0047: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_004c: brtrue.s IL_0012
			// end loop

			IL_004e: leave.s IL_005a
		} // end .try
		finally
		{
			IL_0050: ldloc.2
			IL_0051: brfalse.s IL_0059

			IL_0053: ldloc.2
			IL_0054: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0059: endfinally
		} // end handler

		IL_005a: ldloc.0
		IL_005b: ret
	} // end of method ModLister::InstalledModsListHash

	.method public hidebysig static 
		class Verse.ModMetaData GetModWithIdentifier (
			string identifier,
			[opt] bool ignorePostfix
		) cil managed noinlining 
	{
		.param [2] = bool(false)
		// Method begins at RVA 0xc0fa4
		// Header size: 12
		// Code size: 69 (0x45)
		.maxstack 2

		IL_0000: ldarg.1
		IL_0001: brfalse.s IL_0024

		IL_0003: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix
		IL_0008: ldarg.0
		IL_0009: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_000e: brtrue.s IL_0012

		IL_0010: ldnull
		IL_0011: ret

		IL_0012: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix
		IL_0017: ldarg.0
		IL_0018: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::get_Item(!0)
		IL_001d: ldc.i4.0
		IL_001e: call !!0 [System.Linq]System.Linq.Enumerable::ElementAtOrDefault<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, int32)
		IL_0023: ret

		IL_0024: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0029: ldarg.0
		IL_002a: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_002f: brtrue.s IL_0033

		IL_0031: ldnull
		IL_0032: ret

		IL_0033: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0038: ldarg.0
		IL_0039: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::get_Item(!0)
		IL_003e: ldc.i4.0
		IL_003f: call !!0 [System.Linq]System.Linq.Enumerable::ElementAtOrDefault<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, int32)
		IL_0044: ret
	} // end of method ModLister::GetModWithIdentifier

	.method public hidebysig static 
		class Verse.ModMetaData GetActiveModWithIdentifier (
			string identifier,
			[opt] bool ignorePostfix
		) cil managed noinlining 
	{
		.param [2] = bool(false)
		// Method begins at RVA 0xc0ff8
		// Header size: 12
		// Code size: 95 (0x5f)
		.maxstack 3
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>,
			[1] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>,
			[2] class Verse.ModMetaData,
			[3] class Verse.ModMetaData
		)

		IL_0000: ldarg.1
		IL_0001: brtrue.s IL_000a

		IL_0003: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0008: br.s IL_000f

		IL_000a: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix

		IL_000f: ldarg.0
		IL_0010: callvirt instance string [System.Runtime]System.String::ToLowerInvariant()
		IL_0015: callvirt instance string [System.Runtime]System.String::Trim()
		IL_001a: ldloca.s 0
		IL_001c: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::TryGetValue(!0, !1&)
		IL_0021: brtrue.s IL_0025

		IL_0023: ldnull
		IL_0024: ret

		IL_0025: ldloc.0
		IL_0026: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::GetEnumerator()
		IL_002b: stloc.1
		.try
		{
			IL_002c: br.s IL_0042
			// loop start (head: IL_0042)
				IL_002e: ldloca.s 1
				IL_0030: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>::get_Current()
				IL_0035: stloc.2
				IL_0036: ldloc.2
				IL_0037: callvirt instance bool Verse.ModMetaData::get_Active()
				IL_003c: brfalse.s IL_0042

				IL_003e: ldloc.2
				IL_003f: stloc.3
				IL_0040: leave.s IL_005d

				IL_0042: ldloca.s 1
				IL_0044: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>::MoveNext()
				IL_0049: brtrue.s IL_002e
			// end loop

			IL_004b: leave.s IL_005b
		} // end .try
		finally
		{
			IL_004d: ldloca.s 1
			IL_004f: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>
			IL_0055: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_005a: endfinally
		} // end handler

		IL_005b: ldnull
		IL_005c: ret

		IL_005d: ldloc.3
		IL_005e: ret
	} // end of method ModLister::GetActiveModWithIdentifier

	.method public hidebysig static 
		class RimWorld.ExpansionDef GetExpansionWithIdentifier (
			string packageId
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1074
		// Header size: 12
		// Code size: 59 (0x3b)
		.maxstack 2
		.locals init (
			[0] int32
		)

		IL_0000: ldc.i4.0
		IL_0001: stloc.0
		IL_0002: br.s IL_002c
		// loop start (head: IL_002c)
			IL_0004: call class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> Verse.ModLister::get_AllExpansions()
			IL_0009: ldloc.0
			IL_000a: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef>::get_Item(int32)
			IL_000f: ldfld string RimWorld.ExpansionDef::linkedMod
			IL_0014: ldarg.0
			IL_0015: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_001a: brfalse.s IL_0028

			IL_001c: call class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> Verse.ModLister::get_AllExpansions()
			IL_0021: ldloc.0
			IL_0022: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef>::get_Item(int32)
			IL_0027: ret

			IL_0028: ldloc.0
			IL_0029: ldc.i4.1
			IL_002a: add
			IL_002b: stloc.0

			IL_002c: ldloc.0
			IL_002d: call class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> Verse.ModLister::get_AllExpansions()
			IL_0032: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef>::get_Count()
			IL_0037: blt.s IL_0004
		// end loop

		IL_0039: ldnull
		IL_003a: ret
	} // end of method ModLister::GetExpansionWithIdentifier

	.method public hidebysig static 
		bool HasActiveModWithName (
			string name
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc10bc
		// Header size: 12
		// Code size: 76 (0x4c)
		.maxstack 2
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>,
			[1] class Verse.ModMetaData,
			[2] bool
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_0005: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::GetEnumerator()
		IL_000a: stloc.0
		.try
		{
			IL_000b: br.s IL_002f
			// loop start (head: IL_002f)
				IL_000d: ldloca.s 0
				IL_000f: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>::get_Current()
				IL_0014: stloc.1
				IL_0015: ldloc.1
				IL_0016: callvirt instance bool Verse.ModMetaData::get_Active()
				IL_001b: brfalse.s IL_002f

				IL_001d: ldloc.1
				IL_001e: callvirt instance string Verse.ModMetaData::get_Name()
				IL_0023: ldarg.0
				IL_0024: call bool [System.Runtime]System.String::op_Equality(string, string)
				IL_0029: brfalse.s IL_002f

				IL_002b: ldc.i4.1
				IL_002c: stloc.2
				IL_002d: leave.s IL_004a

				IL_002f: ldloca.s 0
				IL_0031: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>::MoveNext()
				IL_0036: brtrue.s IL_000d
			// end loop

			IL_0038: leave.s IL_0048
		} // end .try
		finally
		{
			IL_003a: ldloca.s 0
			IL_003c: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>
			IL_0042: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0047: endfinally
		} // end handler

		IL_0048: ldc.i4.0
		IL_0049: ret

		IL_004a: ldloc.2
		IL_004b: ret
	} // end of method ModLister::HasActiveModWithName

	.method public hidebysig static 
		bool AnyFromListActive (
			class [System.Collections]System.Collections.Generic.List`1<string> mods
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1124
		// Header size: 12
		// Code size: 57 (0x39)
		.maxstack 2
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[1] bool
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_0006: stloc.0
		.try
		{
			IL_0007: br.s IL_001c
			// loop start (head: IL_001c)
				IL_0009: ldloca.s 0
				IL_000b: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0010: ldc.i4.0
				IL_0011: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
				IL_0016: brfalse.s IL_001c

				IL_0018: ldc.i4.1
				IL_0019: stloc.1
				IL_001a: leave.s IL_0037

				IL_001c: ldloca.s 0
				IL_001e: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0023: brtrue.s IL_0009
			// end loop

			IL_0025: leave.s IL_0035
		} // end .try
		finally
		{
			IL_0027: ldloca.s 0
			IL_0029: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_002f: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0034: endfinally
		} // end handler

		IL_0035: ldc.i4.0
		IL_0036: ret

		IL_0037: ldloc.1
		IL_0038: ret
	} // end of method ModLister::AnyFromListActive

	.method public hidebysig static 
		bool AnyModActiveNoSuffix (
			class [System.Collections]System.Collections.Generic.List`1<string> modIds
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc117c
		// Header size: 12
		// Code size: 62 (0x3e)
		.maxstack 2
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[1] bool
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_0006: stloc.0
		.try
		{
			IL_0007: br.s IL_0021
			// loop start (head: IL_0021)
				IL_0009: ldloca.s 0
				IL_000b: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0010: callvirt instance string [System.Runtime]System.String::Trim()
				IL_0015: ldc.i4.1
				IL_0016: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
				IL_001b: brfalse.s IL_0021

				IL_001d: ldc.i4.1
				IL_001e: stloc.1
				IL_001f: leave.s IL_003c

				IL_0021: ldloca.s 0
				IL_0023: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0028: brtrue.s IL_0009
			// end loop

			IL_002a: leave.s IL_003a
		} // end .try
		finally
		{
			IL_002c: ldloca.s 0
			IL_002e: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0034: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0039: endfinally
		} // end handler

		IL_003a: ldc.i4.0
		IL_003b: ret

		IL_003c: ldloc.1
		IL_003d: ret
	} // end of method ModLister::AnyModActiveNoSuffix

	.method public hidebysig static 
		bool AnyModActiveNoSuffix (
			class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> modIds
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc11d8
		// Header size: 12
		// Code size: 56 (0x38)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
			[1] bool
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
		IL_0006: stloc.0
		.try
		{
			IL_0007: br.s IL_0020
			// loop start (head: IL_0020)
				IL_0009: ldloc.0
				IL_000a: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
				IL_000f: callvirt instance string [System.Runtime]System.String::Trim()
				IL_0014: ldc.i4.1
				IL_0015: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
				IL_001a: brfalse.s IL_0020

				IL_001c: ldc.i4.1
				IL_001d: stloc.1
				IL_001e: leave.s IL_0036

				IL_0020: ldloc.0
				IL_0021: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0026: brtrue.s IL_0009
			// end loop

			IL_0028: leave.s IL_0034
		} // end .try
		finally
		{
			IL_002a: ldloc.0
			IL_002b: brfalse.s IL_0033

			IL_002d: ldloc.0
			IL_002e: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0033: endfinally
		} // end handler

		IL_0034: ldc.i4.0
		IL_0035: ret

		IL_0036: ldloc.1
		IL_0037: ret
	} // end of method ModLister::AnyModActiveNoSuffix

	.method public hidebysig static 
		bool AllModsActiveNoSuffix (
			class [System.Collections]System.Collections.Generic.List`1<string> modIds
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc122c
		// Header size: 12
		// Code size: 62 (0x3e)
		.maxstack 2
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>,
			[1] bool
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<string>::GetEnumerator()
		IL_0006: stloc.0
		.try
		{
			IL_0007: br.s IL_0021
			// loop start (head: IL_0021)
				IL_0009: ldloca.s 0
				IL_000b: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
				IL_0010: callvirt instance string [System.Runtime]System.String::Trim()
				IL_0015: ldc.i4.1
				IL_0016: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
				IL_001b: brtrue.s IL_0021

				IL_001d: ldc.i4.0
				IL_001e: stloc.1
				IL_001f: leave.s IL_003c

				IL_0021: ldloca.s 0
				IL_0023: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
				IL_0028: brtrue.s IL_0009
			// end loop

			IL_002a: leave.s IL_003a
		} // end .try
		finally
		{
			IL_002c: ldloca.s 0
			IL_002e: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<string>
			IL_0034: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0039: endfinally
		} // end handler

		IL_003a: ldc.i4.1
		IL_003b: ret

		IL_003c: ldloc.1
		IL_003d: ret
	} // end of method ModLister::AllModsActiveNoSuffix

	.method public hidebysig static 
		bool AllModsActiveNoSuffix (
			class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> modIds
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1288
		// Header size: 12
		// Code size: 56 (0x38)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
			[1] bool
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
		IL_0006: stloc.0
		.try
		{
			IL_0007: br.s IL_0020
			// loop start (head: IL_0020)
				IL_0009: ldloc.0
				IL_000a: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
				IL_000f: callvirt instance string [System.Runtime]System.String::Trim()
				IL_0014: ldc.i4.1
				IL_0015: call class Verse.ModMetaData Verse.ModLister::GetActiveModWithIdentifier(string, bool)
				IL_001a: brtrue.s IL_0020

				IL_001c: ldc.i4.0
				IL_001d: stloc.1
				IL_001e: leave.s IL_0036

				IL_0020: ldloc.0
				IL_0021: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0026: brtrue.s IL_0009
			// end loop

			IL_0028: leave.s IL_0034
		} // end .try
		finally
		{
			IL_002a: ldloc.0
			IL_002b: brfalse.s IL_0033

			IL_002d: ldloc.0
			IL_002e: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0033: endfinally
		} // end handler

		IL_0034: ldc.i4.1
		IL_0035: ret

		IL_0036: ldloc.1
		IL_0037: ret
	} // end of method ModLister::AllModsActiveNoSuffix

	.method public hidebysig static 
		void RecacheExpansionsInstalled () cil managed noinlining 
	{
		// Method begins at RVA 0xc12dc
		// Header size: 12
		// Code size: 101 (0x65)
		.maxstack 2

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0005: ldstr "ludeon.rimworld.royalty"
		IL_000a: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_000f: stsfld bool Verse.ModLister::royaltyInstalled
		IL_0014: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0019: ldstr "ludeon.rimworld.ideology"
		IL_001e: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_0023: stsfld bool Verse.ModLister::ideologyInstalled
		IL_0028: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_002d: ldstr "ludeon.rimworld.biotech"
		IL_0032: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_0037: stsfld bool Verse.ModLister::biotechInstalled
		IL_003c: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0041: ldstr "ludeon.rimworld.anomaly"
		IL_0046: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_004b: stsfld bool Verse.ModLister::anomalyInstalled
		IL_0050: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0055: ldstr "ludeon.rimworld.odyssey"
		IL_005a: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_005f: stsfld bool Verse.ModLister::odysseyInstalled
		IL_0064: ret
	} // end of method ModLister::RecacheExpansionsInstalled

	.method public hidebysig static 
		bool TryAddMod (
			class Verse.ModMetaData mod
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1350
		// Header size: 12
		// Code size: 422 (0x1a6)
		.maxstack 5
		.locals init (
			[0] class Verse.ModMetaData,
			[1] bool,
			[2] class [System.Runtime]System.Exception,
			[3] class Verse.ModMetaData
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance bool Verse.ModMetaData::get_Official()
		IL_0006: brfalse.s IL_0058

		IL_0008: ldarg.0
		IL_0009: callvirt instance bool Verse.ModMetaData::get_IsCoreMod()
		IL_000e: brtrue.s IL_0058

		IL_0010: call bool Verse.Steam.SteamManager::get_Initialized()
		IL_0015: brfalse.s IL_0058

		IL_0017: ldarg.0
		IL_0018: callvirt instance uint32 Verse.ModMetaData::get_SteamAppId()
		IL_001d: brfalse.s IL_0058

		IL_001f: ldc.i4.1
		IL_0020: stloc.1
		.try
		{
			IL_0021: ldarg.0
			IL_0022: callvirt instance uint32 Verse.ModMetaData::get_SteamAppId()
			IL_0027: newobj instance void [com.rlabrecque.steamworks.net]Steamworks.AppId_t::.ctor(uint32)
			IL_002c: call bool [com.rlabrecque.steamworks.net]Steamworks.SteamApps::BIsDlcInstalled(valuetype [com.rlabrecque.steamworks.net]Steamworks.AppId_t)
			IL_0031: stloc.1
			IL_0032: leave.s IL_0053
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0034: stloc.2
			IL_0035: ldstr "Could not determine if a DLC is installed: "
			IL_003a: ldloc.2
			IL_003b: dup
			IL_003c: brtrue.s IL_0042

			IL_003e: pop
			IL_003f: ldnull
			IL_0040: br.s IL_0047

			IL_0042: callvirt instance string [System.Runtime]System.Object::ToString()

			IL_0047: call string [System.Runtime]System.String::Concat(string, string)
			IL_004c: call void Verse.Log::Error(string)
			IL_0051: leave.s IL_0053
		} // end handler

		IL_0053: ldloc.1
		IL_0054: brtrue.s IL_0058

		IL_0056: ldc.i4.0
		IL_0057: ret

		IL_0058: ldarg.0
		IL_0059: callvirt instance string Verse.ModMetaData::get_PackageId()
		IL_005e: ldc.i4.0
		IL_005f: call class Verse.ModMetaData Verse.ModLister::GetModWithIdentifier(string, bool)
		IL_0064: stloc.0
		IL_0065: ldloc.0
		IL_0066: brfalse IL_010d

		IL_006b: ldarg.0
		IL_006c: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_0071: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_0076: ldloc.0
		IL_0077: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_007c: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_0081: call bool [System.Runtime]System.String::op_Inequality(string, string)
		IL_0086: brfalse IL_010b

		IL_008b: ldarg.0
		IL_008c: callvirt instance bool Verse.ModMetaData::get_OnSteamWorkshop()
		IL_0091: ldloc.0
		IL_0092: callvirt instance bool Verse.ModMetaData::get_OnSteamWorkshop()
		IL_0097: beq.s IL_00bc

		IL_0099: ldarg.0
		IL_009a: callvirt instance bool Verse.ModMetaData::get_OnSteamWorkshop()
		IL_009f: brtrue.s IL_00a4

		IL_00a1: ldloc.0
		IL_00a2: br.s IL_00a5

		IL_00a4: ldarg.0

		IL_00a5: stloc.3
		IL_00a6: ldloc.3
		IL_00a7: ldfld bool Verse.ModMetaData::appendPackageIdSteamPostfix
		IL_00ac: brtrue.s IL_00bc

		IL_00ae: ldloc.3
		IL_00af: ldc.i4.1
		IL_00b0: stfld bool Verse.ModMetaData::appendPackageIdSteamPostfix
		IL_00b5: ldarg.0
		IL_00b6: call bool Verse.ModLister::TryAddMod(class Verse.ModMetaData)
		IL_00bb: ret

		IL_00bc: ldc.i4.6
		IL_00bd: newarr [System.Runtime]System.String
		IL_00c2: dup
		IL_00c3: ldc.i4.0
		IL_00c4: ldstr "Tried loading mod with the same packageId multiple times: "
		IL_00c9: stelem.ref
		IL_00ca: dup
		IL_00cb: ldc.i4.1
		IL_00cc: ldarg.0
		IL_00cd: callvirt instance string Verse.ModMetaData::get_PackageIdPlayerFacing()
		IL_00d2: stelem.ref
		IL_00d3: dup
		IL_00d4: ldc.i4.2
		IL_00d5: ldstr ". Ignoring the duplicates.\n"
		IL_00da: stelem.ref
		IL_00db: dup
		IL_00dc: ldc.i4.3
		IL_00dd: ldarg.0
		IL_00de: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_00e3: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_00e8: stelem.ref
		IL_00e9: dup
		IL_00ea: ldc.i4.4
		IL_00eb: ldstr "\n"
		IL_00f0: stelem.ref
		IL_00f1: dup
		IL_00f2: ldc.i4.5
		IL_00f3: ldloc.0
		IL_00f4: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
		IL_00f9: callvirt instance string [System.Runtime]System.IO.FileSystemInfo::get_FullName()
		IL_00fe: stelem.ref
		IL_00ff: call string [System.Runtime]System.String::Concat(string[])
		IL_0104: call void Verse.Log::Error(string)
		IL_0109: ldc.i4.0
		IL_010a: ret

		IL_010b: ldc.i4.0
		IL_010c: ret

		IL_010d: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData> Verse.ModLister::mods
		IL_0112: ldarg.0
		IL_0113: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Add(!0)
		IL_0118: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_011d: ldarg.0
		IL_011e: callvirt instance string Verse.ModMetaData::get_PackageId()
		IL_0123: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_0128: brfalse.s IL_0142

		IL_012a: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_012f: ldarg.0
		IL_0130: callvirt instance string Verse.ModMetaData::get_PackageId()
		IL_0135: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::get_Item(!0)
		IL_013a: ldarg.0
		IL_013b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Add(!0)
		IL_0140: br.s IL_015e

		IL_0142: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageId
		IL_0147: ldarg.0
		IL_0148: callvirt instance string Verse.ModMetaData::get_PackageId()
		IL_014d: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::.ctor()
		IL_0152: dup
		IL_0153: ldarg.0
		IL_0154: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Add(!0)
		IL_0159: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::Add(!0, !1)

		IL_015e: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix
		IL_0163: ldarg.0
		IL_0164: ldfld string Verse.ModMetaData::packageIdLowerCase
		IL_0169: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::ContainsKey(!0)
		IL_016e: brfalse.s IL_0188

		IL_0170: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix
		IL_0175: ldarg.0
		IL_0176: ldfld string Verse.ModMetaData::packageIdLowerCase
		IL_017b: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::get_Item(!0)
		IL_0180: ldarg.0
		IL_0181: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Add(!0)
		IL_0186: br.s IL_01a4

		IL_0188: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>> Verse.ModLister::modsByPackageIdIgnorePostfix
		IL_018d: ldarg.0
		IL_018e: ldfld string Verse.ModMetaData::packageIdLowerCase
		IL_0193: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::.ctor()
		IL_0198: dup
		IL_0199: ldarg.0
		IL_019a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::Add(!0)
		IL_019f: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>>::Add(!0, !1)

		IL_01a4: ldc.i4.1
		IL_01a5: ret
	} // end of method ModLister::TryAddMod

	.method public hidebysig static 
		bool CheckDLC (
			bool dlc,
			string featureName,
			string dlcNameIndef,
			string installedPropertyName
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1514
		// Header size: 12
		// Code size: 93 (0x5d)
		.maxstack 3
		.locals init (
			[0] valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler
		)

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_005b

		IL_0003: ldloca.s 0
		IL_0005: ldc.i4.s 98
		IL_0007: ldc.i4.3
		IL_0008: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32, int32)
		IL_000d: ldloca.s 0
		IL_000f: ldarg.1
		IL_0010: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted(string)
		IL_0015: ldloca.s 0
		IL_0017: ldstr " is "
		IL_001c: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
		IL_0021: ldloca.s 0
		IL_0023: ldarg.2
		IL_0024: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted(string)
		IL_0029: ldloca.s 0
		IL_002b: ldstr "-specific game system. If you want to use this code please check ModLister."
		IL_0030: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
		IL_0035: ldloca.s 0
		IL_0037: ldarg.3
		IL_0038: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted(string)
		IL_003d: ldloca.s 0
		IL_003f: ldstr " before calling it."
		IL_0044: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
		IL_0049: ldloca.s 0
		IL_004b: call instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
		IL_0050: ldarg.1
		IL_0051: callvirt instance int32 [System.Runtime]System.Object::GetHashCode()
		IL_0056: call void Verse.Log::ErrorOnce(string, int32)

		IL_005b: ldarg.0
		IL_005c: ret
	} // end of method ModLister::CheckDLC

	.method public hidebysig static 
		bool CheckRoyalty (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc157d
		// Header size: 1
		// Code size: 22 (0x16)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: ldarg.0
		IL_0006: ldstr "a Royalty"
		IL_000b: ldstr "RoyaltyInstalled"
		IL_0010: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0015: ret
	} // end of method ModLister::CheckRoyalty

	.method public hidebysig static 
		bool CheckIdeology (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1594
		// Header size: 1
		// Code size: 22 (0x16)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_IdeologyInstalled()
		IL_0005: ldarg.0
		IL_0006: ldstr "an Ideology"
		IL_000b: ldstr "IdeologyInstalled"
		IL_0010: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0015: ret
	} // end of method ModLister::CheckIdeology

	.method public hidebysig static 
		bool CheckBiotech (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc15ab
		// Header size: 1
		// Code size: 22 (0x16)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_BiotechInstalled()
		IL_0005: ldarg.0
		IL_0006: ldstr "a Biotech"
		IL_000b: ldstr "BiotechInstalled"
		IL_0010: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0015: ret
	} // end of method ModLister::CheckBiotech

	.method public hidebysig static 
		bool CheckAnomaly (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc15c2
		// Header size: 1
		// Code size: 22 (0x16)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_AnomalyInstalled()
		IL_0005: ldarg.0
		IL_0006: ldstr "an Anomaly"
		IL_000b: ldstr "AnomalyInstalled"
		IL_0010: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0015: ret
	} // end of method ModLister::CheckAnomaly

	.method public hidebysig static 
		bool CheckOdyssey (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc15d9
		// Header size: 1
		// Code size: 22 (0x16)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_OdysseyInstalled()
		IL_0005: ldarg.0
		IL_0006: ldstr "an Odyssey"
		IL_000b: ldstr "OdysseyInstalled"
		IL_0010: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0015: ret
	} // end of method ModLister::CheckOdyssey

	.method public hidebysig static 
		bool CheckIdeologyOrBiotech (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc15f0
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_IdeologyInstalled()
		IL_0005: brtrue.s IL_000e

		IL_0007: call bool Verse.ModLister::get_BiotechInstalled()
		IL_000c: br.s IL_000f

		IL_000e: ldc.i4.1

		IL_000f: ldarg.0
		IL_0010: ldstr "a Ideology or Biotech"
		IL_0015: ldstr "IdeologyInstalled or BiotechInstalled"
		IL_001a: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_001f: ret
	} // end of method ModLister::CheckIdeologyOrBiotech

	.method public hidebysig static 
		bool CheckRoyaltyAndIdeology (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1611
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: brfalse.s IL_000e

		IL_0007: call bool Verse.ModLister::get_IdeologyInstalled()
		IL_000c: br.s IL_000f

		IL_000e: ldc.i4.0

		IL_000f: ldarg.0
		IL_0010: ldstr "a Royalty and Ideology"
		IL_0015: ldstr "RoyaltyInstalled and IdeologyInstalled"
		IL_001a: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_001f: ret
	} // end of method ModLister::CheckRoyaltyAndIdeology

	.method public hidebysig static 
		bool CheckRoyaltyOrIdeology (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1632
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: brtrue.s IL_000e

		IL_0007: call bool Verse.ModLister::get_IdeologyInstalled()
		IL_000c: br.s IL_000f

		IL_000e: ldc.i4.1

		IL_000f: ldarg.0
		IL_0010: ldstr "a Royalty or Ideology"
		IL_0015: ldstr "RoyaltyInstalled or IdeologyInstalled"
		IL_001a: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_001f: ret
	} // end of method ModLister::CheckRoyaltyOrIdeology

	.method public hidebysig static 
		bool CheckRoyaltyOrBiotech (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1653
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: brtrue.s IL_000e

		IL_0007: call bool Verse.ModLister::get_BiotechInstalled()
		IL_000c: br.s IL_000f

		IL_000e: ldc.i4.1

		IL_000f: ldarg.0
		IL_0010: ldstr "a Royalty or Biotech"
		IL_0015: ldstr "RoyaltyInstalled or BiotechInstalled"
		IL_001a: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_001f: ret
	} // end of method ModLister::CheckRoyaltyOrBiotech

	.method public hidebysig static 
		bool CheckRoyaltyOrAnomaly (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1674
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: brtrue.s IL_000e

		IL_0007: call bool Verse.ModLister::get_AnomalyInstalled()
		IL_000c: br.s IL_000f

		IL_000e: ldc.i4.1

		IL_000f: ldarg.0
		IL_0010: ldstr "a Royalty or Anomaly"
		IL_0015: ldstr "RoyaltyInstalled or AnomalyInstalled"
		IL_001a: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_001f: ret
	} // end of method ModLister::CheckRoyaltyOrAnomaly

	.method public hidebysig static 
		bool CheckBiotechOrAnomaly (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1695
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_BiotechInstalled()
		IL_0005: brtrue.s IL_000e

		IL_0007: call bool Verse.ModLister::get_AnomalyInstalled()
		IL_000c: br.s IL_000f

		IL_000e: ldc.i4.1

		IL_000f: ldarg.0
		IL_0010: ldstr "a Biotech or Anomaly"
		IL_0015: ldstr "BiotechInstalled or AnomalyInstalled"
		IL_001a: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_001f: ret
	} // end of method ModLister::CheckBiotechOrAnomaly

	.method public hidebysig static 
		bool CheckRoyaltyOrOdyssey (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc16b6
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: brtrue.s IL_000e

		IL_0007: call bool Verse.ModLister::get_OdysseyInstalled()
		IL_000c: br.s IL_000f

		IL_000e: ldc.i4.1

		IL_000f: ldarg.0
		IL_0010: ldstr "a Royalty or Odyssey"
		IL_0015: ldstr "RoyaltyInstalled or OdysseyInstalled"
		IL_001a: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_001f: ret
	} // end of method ModLister::CheckRoyaltyOrOdyssey

	.method public hidebysig static 
		bool CheckRoyaltyOrIdeologyOrBiotech (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc16d7
		// Header size: 1
		// Code size: 39 (0x27)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: brtrue.s IL_0015

		IL_0007: call bool Verse.ModLister::get_BiotechInstalled()
		IL_000c: brtrue.s IL_0015

		IL_000e: call bool Verse.ModLister::get_IdeologyInstalled()
		IL_0013: br.s IL_0016

		IL_0015: ldc.i4.1

		IL_0016: ldarg.0
		IL_0017: ldstr "a Royalty or Ideology or Biotech"
		IL_001c: ldstr "RoyaltyInstalled or IdeologyInstalled or BiotechInstalled"
		IL_0021: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0026: ret
	} // end of method ModLister::CheckRoyaltyOrIdeologyOrBiotech

	.method public hidebysig static 
		bool CheckBiotechOrAnomalyOrOdyssey (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc16ff
		// Header size: 1
		// Code size: 39 (0x27)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_BiotechInstalled()
		IL_0005: brtrue.s IL_0015

		IL_0007: call bool Verse.ModLister::get_AnomalyInstalled()
		IL_000c: brtrue.s IL_0015

		IL_000e: call bool Verse.ModLister::get_OdysseyInstalled()
		IL_0013: br.s IL_0016

		IL_0015: ldc.i4.1

		IL_0016: ldarg.0
		IL_0017: ldstr "a Biotech or Anomaly or Odyssey"
		IL_001c: ldstr "BiotechInstalled or AnomalyInstalled or OdysseyInstalled"
		IL_0021: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0026: ret
	} // end of method ModLister::CheckBiotechOrAnomalyOrOdyssey

	.method public hidebysig static 
		bool CheckAnyExpansion (
			string featureNameSingular
		) cil managed noinlining 
	{
		// Method begins at RVA 0xc1727
		// Header size: 1
		// Code size: 53 (0x35)
		.maxstack 8

		IL_0000: call bool Verse.ModLister::get_RoyaltyInstalled()
		IL_0005: brtrue.s IL_0023

		IL_0007: call bool Verse.ModLister::get_IdeologyInstalled()
		IL_000c: brtrue.s IL_0023

		IL_000e: call bool Verse.ModLister::get_BiotechInstalled()
		IL_0013: brtrue.s IL_0023

		IL_0015: call bool Verse.ModLister::get_AnomalyInstalled()
		IL_001a: brtrue.s IL_0023

		IL_001c: call bool Verse.ModLister::get_OdysseyInstalled()
		IL_0021: br.s IL_0024

		IL_0023: ldc.i4.1

		IL_0024: ldarg.0
		IL_0025: ldstr "a Royalty or Ideology or Biotech or Anomaly or Odyssey"
		IL_002a: ldstr "RoyaltyInstalled or IdeologyInstalled or BiotechInstalled or AnomalyInstalled or OdysseyInstalled"
		IL_002f: call bool Verse.ModLister::CheckDLC(bool, string, string, string)
		IL_0034: ret
	} // end of method ModLister::CheckAnyExpansion

	// Properties
	.property class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> AllInstalledMods()
	{
		.get class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModLister::get_AllInstalledMods()
	}
	.property class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.IO.DirectoryInfo> AllActiveModDirs()
	{
		.get class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.IO.DirectoryInfo> Verse.ModLister::get_AllActiveModDirs()
	}
	.property class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> AllExpansions()
	{
		.get class [System.Collections]System.Collections.Generic.List`1<class RimWorld.ExpansionDef> Verse.ModLister::get_AllExpansions()
	}
	.property bool RoyaltyInstalled()
	{
		.get bool Verse.ModLister::get_RoyaltyInstalled()
	}
	.property bool IdeologyInstalled()
	{
		.get bool Verse.ModLister::get_IdeologyInstalled()
	}
	.property bool BiotechInstalled()
	{
		.get bool Verse.ModLister::get_BiotechInstalled()
	}
	.property bool AnomalyInstalled()
	{
		.get bool Verse.ModLister::get_AnomalyInstalled()
	}
	.property bool OdysseyInstalled()
	{
		.get bool Verse.ModLister::get_OdysseyInstalled()
	}
	.property bool ShouldLogIssues()
	{
		.get bool Verse.ModLister::get_ShouldLogIssues()
	}

} // end of class Verse.ModLister
