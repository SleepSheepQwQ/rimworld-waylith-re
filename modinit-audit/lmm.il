// IL code: Assembly-CSharp
.class public auto ansi abstract sealed beforefieldinit Verse.LoadedModManager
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
		.field public static initonly class Verse.LoadedModManager/'<>c' '<>9'
		.field public static class [System.Runtime]System.Action '<>9__13_0'
		.field public static class [System.Runtime]System.Action '<>9__13_1'
		.field public static class [System.Runtime]System.Func`2<class Verse.ModContentPack, class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation>> '<>9__17_0'
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
			01 00 04 00 00 00 00 00 01 00 00 00
		)
		.field public static class [System.Runtime]System.Action`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> '<>9__19_1'

		// Methods
		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0xbdac4
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void Verse.LoadedModManager/'<>c'::.ctor()
			IL_0005: stsfld class Verse.LoadedModManager/'<>c' Verse.LoadedModManager/'<>c'::'<>9'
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
			instance void '<LoadModContent>b__13_0' () cil managed noinlining 
		{
			// Method begins at RVA 0xbdad0
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: ldstr "LoadModContent"
			IL_0005: call void Verse.DeepProfiler::Start(string)
			IL_000a: ret
		} // end of method '<>c'::'<LoadModContent>b__13_0'

		.method public hidebysig 
			instance void '<LoadModContent>b__13_1' () cil managed noinlining 
		{
			// Method begins at RVA 0xbdadc
			// Header size: 12
			// Code size: 104 (0x68)
			.maxstack 5
			.locals init (
				[0] int32,
				[1] class Verse.ModContentPack
			)

			IL_0000: call void Verse.DeepProfiler::End()
			IL_0005: call void [Waylith]Waylith.Rendering.AssetPrefetcher::Drain()
			IL_000a: call void [Waylith]Waylith.Rendering.TextureBuildBatch::Flush()
			IL_000f: call void [Waylith]Waylith.Rendering.GpuTextureService::FlushTextureCache()
			IL_0014: ldc.i4.0
			IL_0015: stloc.0
			IL_0016: br.s IL_005a
			// loop start (head: IL_005a)
				IL_0018: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
				IL_001d: ldloc.0
				IL_001e: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::get_Item(int32)
				IL_0023: stloc.1
				IL_0024: ldloc.1
				IL_0025: callvirt instance bool Verse.ModContentPack::AnyContentLoaded()
				IL_002a: brtrue.s IL_0056

				IL_002c: ldstr "Mod "
				IL_0031: ldloc.1
				IL_0032: callvirt instance string Verse.ModContentPack::get_Name()
				IL_0037: ldstr " did not load any content. Following load folders were used:\n"
				IL_003c: ldloc.1
				IL_003d: ldfld class [System.Collections]System.Collections.Generic.List`1<string> Verse.ModContentPack::foldersToLoadDescendingOrder
				IL_0042: ldstr "  - "
				IL_0047: call string Verse.GenText::ToLineList(class [System.Runtime]System.Collections.Generic.IList`1<string>, string)
				IL_004c: call string [System.Runtime]System.String::Concat(string, string, string, string)
				IL_0051: call void Verse.Log::Error(string)

				IL_0056: ldloc.0
				IL_0057: ldc.i4.1
				IL_0058: add
				IL_0059: stloc.0

				IL_005a: ldloc.0
				IL_005b: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
				IL_0060: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::get_Count()
				IL_0065: blt.s IL_0018
			// end loop

			IL_0067: ret
		} // end of method '<>c'::'<LoadModContent>b__13_1'

		.method public hidebysig 
			instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation> '<ApplyPatches>b__17_0' (
				class Verse.ModContentPack rm
			) cil managed noinlining 
		{
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0xbdb50
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation> Verse.ModContentPack::get_Patches()
			IL_0006: ret
		} // end of method '<>c'::'<ApplyPatches>b__17_0'

		.method public hidebysig 
			instance void '<ParseAndProcessXML>b__19_1' (
				valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def> toCopy
			) cil managed noinlining 
		{
			// Method begins at RVA 0xbdb58
			// Header size: 12
			// Code size: 149 (0x95)
			.maxstack 4
			.locals init (
				[0] class Verse.Def,
				[1] uint16,
				[2] uint16,
				[3] uint16,
				[4] class Verse.ModContentPack,
				[5] class Verse.TreeNode_ThingCategory
			)

			IL_0000: ldarg.1
			IL_0001: ldfld !0 valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>::Item1
			IL_0006: ldarg.1
			IL_0007: ldfld !1 valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>::Item2
			IL_000c: stloc.0
			IL_000d: ldloc.0
			IL_000e: ldfld uint16 Verse.Def::shortHash
			IL_0013: stloc.1
			IL_0014: ldloc.0
			IL_0015: ldfld uint16 Verse.Def::index
			IL_001a: stloc.2
			IL_001b: ldloc.0
			IL_001c: ldfld uint16 Verse.Def::debugRandomId
			IL_0021: stloc.3
			IL_0022: ldloc.0
			IL_0023: ldfld class Verse.ModContentPack Verse.Def::modContentPack
			IL_0028: stloc.s 4
			IL_002a: ldloc.0
			IL_002b: isinst Verse.ThingCategoryDef
			IL_0030: dup
			IL_0031: brtrue.s IL_0037

			IL_0033: pop
			IL_0034: ldnull
			IL_0035: br.s IL_003c

			IL_0037: ldfld class Verse.TreeNode_ThingCategory Verse.ThingCategoryDef::treeNode

			IL_003c: stloc.s 5
			IL_003e: dup
			IL_003f: ldloc.0
			IL_0040: call void Verse.Gen::MemberwiseShallowCopy(object, object)
			IL_0045: ldloc.0
			IL_0046: ldloc.1
			IL_0047: stfld uint16 Verse.Def::shortHash
			IL_004c: ldloc.0
			IL_004d: ldloc.2
			IL_004e: stfld uint16 Verse.Def::index
			IL_0053: ldloc.0
			IL_0054: ldloc.3
			IL_0055: stfld uint16 Verse.Def::debugRandomId
			IL_005a: ldloc.0
			IL_005b: ldloc.s 4
			IL_005d: stfld class Verse.ModContentPack Verse.Def::modContentPack
			IL_0062: ldloc.s 5
			IL_0064: brfalse.s IL_0073

			IL_0066: ldloc.0
			IL_0067: castclass Verse.ThingCategoryDef
			IL_006c: ldloc.s 5
			IL_006e: stfld class Verse.TreeNode_ThingCategory Verse.ThingCategoryDef::treeNode

			IL_0073: dup
			IL_0074: dup
			IL_0075: ldfld string Verse.Def::defName
			IL_007a: ldstr "_HotReloadedThrowaway"
			IL_007f: call string [System.Runtime]System.String::Concat(string, string)
			IL_0084: stfld string Verse.Def::defName
			IL_0089: dup
			IL_008a: callvirt instance void Verse.Def::ResolveDefNameHash()
			IL_008f: callvirt instance void Verse.Def::ClearCachedData()
			IL_0094: ret
		} // end of method '<>c'::'<ParseAndProcessXML>b__19_1'

	} // end of class <>c

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass14_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Runtime]System.Type 'type'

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
		} // end of method '<>c__DisplayClass14_0'::.ctor

		.method public hidebysig 
			instance bool '<CreateModClasses>b__0' (
				class Verse.ModContentPack modpack
			) cil managed noinlining 
		{
			// Method begins at RVA 0xbdbf9
			// Header size: 1
			// Code size: 28 (0x1c)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldfld class Verse.ModAssemblyHandler Verse.ModContentPack::assemblies
			IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly> Verse.ModAssemblyHandler::loadedAssemblies
			IL_000b: ldarg.0
			IL_000c: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass14_0'::'type'
			IL_0011: callvirt instance class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Type::get_Assembly()
			IL_0016: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly>::Contains(!0)
			IL_001b: ret
		} // end of method '<>c__DisplayClass14_0'::'<CreateModClasses>b__0'

	} // end of class <>c__DisplayClass14_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass19_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> toHotReloadCopy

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
		} // end of method '<>c__DisplayClass19_0'::.ctor

		.method public hidebysig 
			instance void '<ParseAndProcessXML>b__0' () cil managed noinlining 
		{
			// Method begins at RVA 0xbdc16
			// Header size: 1
			// Code size: 44 (0x2c)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> Verse.LoadedModManager/'<>c__DisplayClass19_0'::toHotReloadCopy
			IL_0006: ldsfld class [System.Runtime]System.Action`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> Verse.LoadedModManager/'<>c'::'<>9__19_1'
			IL_000b: dup
			IL_000c: brtrue.s IL_0025

			IL_000e: pop
			IL_000f: ldsfld class Verse.LoadedModManager/'<>c' Verse.LoadedModManager/'<>c'::'<>9'
			IL_0014: ldftn instance void Verse.LoadedModManager/'<>c'::'<ParseAndProcessXML>b__19_1'(valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>)
			IL_001a: newobj instance void class [System.Runtime]System.Action`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>>::.ctor(object, native int)
			IL_001f: dup
			IL_0020: stsfld class [System.Runtime]System.Action`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> Verse.LoadedModManager/'<>c'::'<>9__19_1'

			IL_0025: call valuetype [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelLoopResult [System.Threading.Tasks.Parallel]System.Threading.Tasks.Parallel::ForEach<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Action`1<!!0>)
			IL_002a: pop
			IL_002b: ret
		} // end of method '<>c__DisplayClass19_0'::'<ParseAndProcessXML>b__0'

	} // end of class <>c__DisplayClass19_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass23_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Runtime]System.Type 'type'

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
		} // end of method '<>c__DisplayClass23_0'::.ctor

		.method public hidebysig 
			instance bool '<GetMod>b__0' (
				valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod> kvp
			) cil managed noinlining 
		{
			// Method begins at RVA 0xbdc43
			// Header size: 1
			// Code size: 19 (0x13)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass23_0'::'type'
			IL_0006: ldarga.s kvp
			IL_0008: call instance !0 valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod>::get_Key()
			IL_000d: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_0012: ret
		} // end of method '<>c__DisplayClass23_0'::'<GetMod>b__0'

	} // end of class <>c__DisplayClass23_0


	// Fields
	.field public static class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> runningMods
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> runningModClasses
	.field public static class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> patchedDefs

	// Methods
	.method public hidebysig specialname static 
		class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> get_RunningModsListForReading () cil managed noinlining 
	{
		// Method begins at RVA 0xbc9b7
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_0005: ret
	} // end of method LoadedModManager::get_RunningModsListForReading

	.method public hidebysig specialname static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModContentPack> get_RunningMods () cil managed noinlining 
	{
		// Method begins at RVA 0xbc9b7
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_0005: ret
	} // end of method LoadedModManager::get_RunningMods

	.method public hidebysig specialname static 
		class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> get_PatchedDefsForReading () cil managed noinlining 
	{
		// Method begins at RVA 0xbc9be
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> Verse.LoadedModManager::patchedDefs
		IL_0005: ret
	} // end of method LoadedModManager::get_PatchedDefsForReading

	.method public hidebysig specialname static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.Mod> get_ModHandles () cil managed noinlining 
	{
		// Method begins at RVA 0xbc9c5
		// Header size: 1
		// Code size: 11 (0xb)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> Verse.LoadedModManager::runningModClasses
		IL_0005: callvirt instance class [System.Collections]System.Collections.Generic.Dictionary`2/ValueCollection<!0, !1> class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod>::get_Values()
		IL_000a: ret
	} // end of method LoadedModManager::get_ModHandles

	.method public hidebysig static 
		void LoadAllActiveMods (
			[opt] bool hotReload
		) cil managed noinlining 
	{
		.param [1] = bool(false)
		// Method begins at RVA 0xbc9d4
		// Header size: 12
		// Code size: 318 (0x13e)
		.maxstack 3
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset>,
			[1] class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>,
			[2] class [System.Xml.ReaderWriter]System.Xml.XmlDocument
		)

		IL_0000: ldstr "XmlInheritance.Clear()"
		IL_0005: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_000a: call void Verse.XmlInheritance::Clear()
			IL_000f: leave.s IL_0017
		} // end .try
		finally
		{
			IL_0011: call void Verse.DeepProfiler::End()
			IL_0016: endfinally
		} // end handler

		IL_0017: ldarg.0
		IL_0018: brtrue.s IL_0036

		IL_001a: ldstr "InitializeMods()"
		IL_001f: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0024: call void Verse.LoadedModManager::InitializeMods()
			IL_0029: leave.s IL_0031
		} // end .try
		finally
		{
			IL_002b: call void Verse.DeepProfiler::End()
			IL_0030: endfinally
		} // end handler

		IL_0031: call void Verse.ShaderDefRegistry::RegisterShaderDirectories()

		IL_0036: ldstr "LoadModContent()"
		IL_003b: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0040: ldarg.0
			IL_0041: call void Verse.LoadedModManager::LoadModContent(bool)
			IL_0046: leave.s IL_004e
		} // end .try
		finally
		{
			IL_0048: call void Verse.DeepProfiler::End()
			IL_004d: endfinally
		} // end handler

		IL_004e: ldstr "CreateModClasses()"
		IL_0053: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0058: call void Verse.LoadedModManager::CreateModClasses()
			IL_005d: leave.s IL_0065
		} // end .try
		finally
		{
			IL_005f: call void Verse.DeepProfiler::End()
			IL_0064: endfinally
		} // end handler

		IL_0065: ldnull
		IL_0066: stloc.0
		IL_0067: ldstr "LoadModXML()"
		IL_006c: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0071: ldarg.0
			IL_0072: call class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset> Verse.LoadedModManager::LoadModXML(bool)
			IL_0077: stloc.0
			IL_0078: leave.s IL_0080
		} // end .try
		finally
		{
			IL_007a: call void Verse.DeepProfiler::End()
			IL_007f: endfinally
		} // end handler

		IL_0080: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>::.ctor()
		IL_0085: stloc.1
		IL_0086: ldnull
		IL_0087: stloc.2
		IL_0088: ldstr "CombineIntoUnifiedXML()"
		IL_008d: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0092: ldloc.0
			IL_0093: ldloc.1
			IL_0094: call class [System.Xml.ReaderWriter]System.Xml.XmlDocument Verse.LoadedModManager::CombineIntoUnifiedXML(class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset>, class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>)
			IL_0099: stloc.2
			IL_009a: leave.s IL_00a2
		} // end .try
		finally
		{
			IL_009c: call void Verse.DeepProfiler::End()
			IL_00a1: endfinally
		} // end handler

		IL_00a2: ldarg.0
		IL_00a3: brtrue.s IL_00c2

		IL_00a5: call void Verse.TKeySystem::Clear()
		IL_00aa: ldstr "TKeySystem.Parse()"
		IL_00af: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_00b4: ldloc.2
			IL_00b5: call void Verse.TKeySystem::Parse(class [System.Xml.ReaderWriter]System.Xml.XmlDocument)
			IL_00ba: leave.s IL_00c2
		} // end .try
		finally
		{
			IL_00bc: call void Verse.DeepProfiler::End()
			IL_00c1: endfinally
		} // end handler

		IL_00c2: ldarg.0
		IL_00c3: brtrue.s IL_00dc

		IL_00c5: ldstr "ErrorCheckPatches()"
		IL_00ca: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_00cf: call void Verse.LoadedModManager::ErrorCheckPatches()
			IL_00d4: leave.s IL_00dc
		} // end .try
		finally
		{
			IL_00d6: call void Verse.DeepProfiler::End()
			IL_00db: endfinally
		} // end handler

		IL_00dc: ldstr "ApplyPatches()"
		IL_00e1: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_00e6: ldloc.2
			IL_00e7: ldloc.1
			IL_00e8: call void Verse.LoadedModManager::ApplyPatches(class [System.Xml.ReaderWriter]System.Xml.XmlDocument, class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>)
			IL_00ed: leave.s IL_00f5
		} // end .try
		finally
		{
			IL_00ef: call void Verse.DeepProfiler::End()
			IL_00f4: endfinally
		} // end handler

		IL_00f5: ldstr "ParseAndProcessXML()"
		IL_00fa: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_00ff: ldloc.2
			IL_0100: ldloc.1
			IL_0101: ldarg.0
			IL_0102: call void Verse.LoadedModManager::ParseAndProcessXML(class [System.Xml.ReaderWriter]System.Xml.XmlDocument, class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>, bool)
			IL_0107: leave.s IL_010f
		} // end .try
		finally
		{
			IL_0109: call void Verse.DeepProfiler::End()
			IL_010e: endfinally
		} // end handler

		IL_010f: ldstr "ClearCachedPatches()"
		IL_0114: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0119: call void Verse.LoadedModManager::ClearCachedPatches()
			IL_011e: leave.s IL_0126
		} // end .try
		finally
		{
			IL_0120: call void Verse.DeepProfiler::End()
			IL_0125: endfinally
		} // end handler

		IL_0126: ldstr "XmlInheritance.Clear()"
		IL_012b: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0130: call void Verse.XmlInheritance::Clear()
			IL_0135: leave.s IL_013d
		} // end .try
		finally
		{
			IL_0137: call void Verse.DeepProfiler::End()
			IL_013c: endfinally
		} // end handler

		IL_013d: ret
	} // end of method LoadedModManager::LoadAllActiveMods

	.method public hidebysig static 
		void InitializeMods () cil managed noinlining 
	{
		// Method begins at RVA 0xbcbb4
		// Header size: 12
		// Code size: 304 (0x130)
		.maxstack 6
		.locals init (
			[0] int32,
			[1] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>,
			[2] class Verse.ModMetaData,
			[3] class Verse.ModContentPack,
			[4] class [System.Runtime]System.Exception
		)

		IL_0000: ldc.i4.0
		IL_0001: stloc.0
		IL_0002: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModMetaData> Verse.ModsConfig::get_ActiveModsInLoadOrder()
		IL_0007: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq]System.Linq.Enumerable::ToList<class Verse.ModMetaData>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_000c: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.ModMetaData>::GetEnumerator()
		IL_0011: stloc.1
		.try
		{
			IL_0012: br IL_0113
			// loop start (head: IL_0113)
				IL_0017: ldloca.s 1
				IL_0019: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>::get_Current()
				IL_001e: stloc.2
				IL_001f: ldstr "Initializing "
				IL_0024: ldloc.2
				IL_0025: dup
				IL_0026: brtrue.s IL_002c

				IL_0028: pop
				IL_0029: ldnull
				IL_002a: br.s IL_0031

				IL_002c: callvirt instance string [System.Runtime]System.Object::ToString()

				IL_0031: call string [System.Runtime]System.String::Concat(string, string)
				IL_0036: call void Verse.DeepProfiler::Start(string)
				.try
				{
					.try
					{
						IL_003b: ldloc.2
						IL_003c: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
						IL_0041: callvirt instance bool [System.Runtime]System.IO.FileSystemInfo::get_Exists()
						IL_0046: brtrue.s IL_00a5

						IL_0048: ldloc.2
						IL_0049: callvirt instance string Verse.ModMetaData::get_PackageId()
						IL_004e: ldc.i4.0
						IL_004f: call void Verse.ModsConfig::SetActive(string, bool)
						IL_0054: ldc.i4.6
						IL_0055: newarr [System.Runtime]System.String
						IL_005a: dup
						IL_005b: ldc.i4.0
						IL_005c: ldstr "Failed to find active mod "
						IL_0061: stelem.ref
						IL_0062: dup
						IL_0063: ldc.i4.1
						IL_0064: ldloc.2
						IL_0065: callvirt instance string Verse.ModMetaData::get_Name()
						IL_006a: stelem.ref
						IL_006b: dup
						IL_006c: ldc.i4.2
						IL_006d: ldstr "("
						IL_0072: stelem.ref
						IL_0073: dup
						IL_0074: ldc.i4.3
						IL_0075: ldloc.2
						IL_0076: callvirt instance string Verse.ModMetaData::get_PackageIdPlayerFacing()
						IL_007b: stelem.ref
						IL_007c: dup
						IL_007d: ldc.i4.4
						IL_007e: ldstr ") at "
						IL_0083: stelem.ref
						IL_0084: dup
						IL_0085: ldc.i4.5
						IL_0086: ldloc.2
						IL_0087: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
						IL_008c: dup
						IL_008d: brtrue.s IL_0093

						IL_008f: pop
						IL_0090: ldnull
						IL_0091: br.s IL_0098

						IL_0093: callvirt instance string [System.Runtime]System.Object::ToString()

						IL_0098: stelem.ref
						IL_0099: call string [System.Runtime]System.String::Concat(string[])
						IL_009e: call void Verse.Log::Warning(string)
						IL_00a3: leave.s IL_0113

						IL_00a5: ldloc.2
						IL_00a6: callvirt instance class [System.Runtime]System.IO.DirectoryInfo Verse.ModMetaData::get_RootDir()
						IL_00ab: ldloc.2
						IL_00ac: callvirt instance string Verse.ModMetaData::get_PackageId()
						IL_00b1: ldloc.2
						IL_00b2: callvirt instance string Verse.ModMetaData::get_PackageIdPlayerFacing()
						IL_00b7: ldloc.0
						IL_00b8: ldloc.2
						IL_00b9: callvirt instance string Verse.ModMetaData::get_Name()
						IL_00be: ldloc.2
						IL_00bf: callvirt instance bool Verse.ModMetaData::get_Official()
						IL_00c4: newobj instance void Verse.ModContentPack::.ctor(class [System.Runtime]System.IO.DirectoryInfo, string, string, int32, string, bool)
						IL_00c9: stloc.3
						IL_00ca: ldloc.0
						IL_00cb: ldc.i4.1
						IL_00cc: add
						IL_00cd: stloc.0
						IL_00ce: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
						IL_00d3: ldloc.3
						IL_00d4: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::Add(!0)
						IL_00d9: call void Verse.GenTypes::ClearCache()
						IL_00de: leave.s IL_0113
					} // end .try
					catch [System.Runtime]System.Exception
					{
						IL_00e0: stloc.s 4
						IL_00e2: ldstr "Error initializing mod: "
						IL_00e7: ldloc.s 4
						IL_00e9: dup
						IL_00ea: brtrue.s IL_00f0

						IL_00ec: pop
						IL_00ed: ldnull
						IL_00ee: br.s IL_00f5

						IL_00f0: callvirt instance string [System.Runtime]System.Object::ToString()

						IL_00f5: call string [System.Runtime]System.String::Concat(string, string)
						IL_00fa: call void Verse.Log::Error(string)
						IL_00ff: ldloc.2
						IL_0100: callvirt instance string Verse.ModMetaData::get_PackageId()
						IL_0105: ldc.i4.0
						IL_0106: call void Verse.ModsConfig::SetActive(string, bool)
						IL_010b: leave.s IL_0113
					} // end handler
				} // end .try
				finally
				{
					IL_010d: call void Verse.DeepProfiler::End()
					IL_0112: endfinally
				} // end handler

				IL_0113: ldloca.s 1
				IL_0115: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>::MoveNext()
				IL_011a: brtrue IL_0017
			// end loop

			IL_011f: leave.s IL_012f
		} // end .try
		finally
		{
			IL_0121: ldloca.s 1
			IL_0123: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModMetaData>
			IL_0129: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_012e: endfinally
		} // end handler

		IL_012f: ret
	} // end of method LoadedModManager::InitializeMods

	.method public hidebysig static 
		void LoadModContent (
			[opt] bool hotReload
		) cil managed noinlining 
	{
		.param [1] = bool(false)
		// Method begins at RVA 0xbcd3c
		// Header size: 12
		// Code size: 227 (0xe3)
		.maxstack 5
		.locals init (
			[0] int32,
			[1] class Verse.ModContentPack,
			[2] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld class [System.Runtime]System.Action Verse.LoadedModManager/'<>c'::'<>9__13_0'
		IL_0005: dup
		IL_0006: brtrue.s IL_001f

		IL_0008: pop
		IL_0009: ldsfld class Verse.LoadedModManager/'<>c' Verse.LoadedModManager/'<>c'::'<>9'
		IL_000e: ldftn instance void Verse.LoadedModManager/'<>c'::'<LoadModContent>b__13_0'()
		IL_0014: newobj instance void [System.Runtime]System.Action::.ctor(object, native int)
		IL_0019: dup
		IL_001a: stsfld class [System.Runtime]System.Action Verse.LoadedModManager/'<>c'::'<>9__13_0'

		IL_001f: call void Verse.LongEventHandler::ExecuteWhenFinished(class [System.Runtime]System.Action)
		IL_0024: ldc.i4.0
		IL_0025: stloc.0
		IL_0026: br IL_00ae
		// loop start (head: IL_00ae)
			IL_002b: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
			IL_0030: ldloc.0
			IL_0031: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::get_Item(int32)
			IL_0036: stloc.1
			IL_0037: ldstr "Loading "
			IL_003c: ldloc.1
			IL_003d: dup
			IL_003e: brtrue.s IL_0044

			IL_0040: pop
			IL_0041: ldnull
			IL_0042: br.s IL_0049

			IL_0044: callvirt instance string [System.Runtime]System.Object::ToString()

			IL_0049: ldstr " content"
			IL_004e: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0053: call void Verse.DeepProfiler::Start(string)
			.try
			{
				.try
				{
					IL_0058: ldarg.0
					IL_0059: brtrue.s IL_0071

					IL_005b: ldloc.1
					IL_005c: call class [System.Collections]System.Collections.Generic.List`1<string> class Verse.ModContentLoader`1<class [UnityStubs]UnityEngine.AudioClip>::PrefetchPaths(class Verse.ModContentPack)
					IL_0061: call void [Waylith]Waylith.Rendering.AssetPrefetcher::EnqueueAudio(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>)
					IL_0066: ldloc.1
					IL_0067: call class [System.Collections]System.Collections.Generic.List`1<string> class Verse.ModContentLoader`1<class [UnityStubs]UnityEngine.Texture2D>::PrefetchPaths(class Verse.ModContentPack)
					IL_006c: call void [Waylith]Waylith.Rendering.AssetPrefetcher::EnqueueTextures(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>)

					IL_0071: ldloc.1
					IL_0072: ldarg.0
					IL_0073: callvirt instance void Verse.ModContentPack::ReloadContent(bool)
					IL_0078: leave.s IL_00aa
				} // end .try
				catch [System.Runtime]System.Exception
				{
					IL_007a: stloc.2
					IL_007b: ldstr "Could not reload mod content for mod "
					IL_0080: ldloc.1
					IL_0081: callvirt instance string Verse.ModContentPack::get_PackageIdPlayerFacing()
					IL_0086: ldstr ": "
					IL_008b: ldloc.2
					IL_008c: dup
					IL_008d: brtrue.s IL_0093

					IL_008f: pop
					IL_0090: ldnull
					IL_0091: br.s IL_0098

					IL_0093: callvirt instance string [System.Runtime]System.Object::ToString()

					IL_0098: call string [System.Runtime]System.String::Concat(string, string, string, string)
					IL_009d: call void Verse.Log::Error(string)
					IL_00a2: leave.s IL_00aa
				} // end handler
			} // end .try
			finally
			{
				IL_00a4: call void Verse.DeepProfiler::End()
				IL_00a9: endfinally
			} // end handler

			IL_00aa: ldloc.0
			IL_00ab: ldc.i4.1
			IL_00ac: add
			IL_00ad: stloc.0

			IL_00ae: ldloc.0
			IL_00af: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
			IL_00b4: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::get_Count()
			IL_00b9: blt IL_002b
		// end loop

		IL_00be: ldsfld class [System.Runtime]System.Action Verse.LoadedModManager/'<>c'::'<>9__13_1'
		IL_00c3: dup
		IL_00c4: brtrue.s IL_00dd

		IL_00c6: pop
		IL_00c7: ldsfld class Verse.LoadedModManager/'<>c' Verse.LoadedModManager/'<>c'::'<>9'
		IL_00cc: ldftn instance void Verse.LoadedModManager/'<>c'::'<LoadModContent>b__13_1'()
		IL_00d2: newobj instance void [System.Runtime]System.Action::.ctor(object, native int)
		IL_00d7: dup
		IL_00d8: stsfld class [System.Runtime]System.Action Verse.LoadedModManager/'<>c'::'<>9__13_1'

		IL_00dd: call void Verse.LongEventHandler::ExecuteWhenFinished(class [System.Runtime]System.Action)
		IL_00e2: ret
	} // end of method LoadedModManager::LoadModContent

	.method public hidebysig static 
		void CreateModClasses () cil managed noinlining 
	{
		// Method begins at RVA 0xbce48
		// Header size: 12
		// Code size: 261 (0x105)
		.maxstack 7
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Type>,
			[1] class Verse.LoadedModManager/'<>c__DisplayClass14_0',
			[2] class Verse.ModContentPack,
			[3] class [System.Runtime]System.Exception
		)

		IL_0000: ldtoken Verse.Mod
		IL_0005: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000a: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Type> Verse.GenTypes::InstantiableDescendantsAndSelf(class [System.Runtime]System.Type)
		IL_000f: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Type>::GetEnumerator()
		IL_0014: stloc.0
		.try
		{
			IL_0015: br IL_00ed
			// loop start (head: IL_00ed)
				IL_001a: newobj instance void Verse.LoadedModManager/'<>c__DisplayClass14_0'::.ctor()
				IL_001f: stloc.1
				IL_0020: ldloc.1
				IL_0021: ldloc.0
				IL_0022: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Type>::get_Current()
				IL_0027: stfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass14_0'::'type'
				IL_002c: ldstr "Loading "
				IL_0031: ldloc.1
				IL_0032: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass14_0'::'type'
				IL_0037: dup
				IL_0038: brtrue.s IL_003e

				IL_003a: pop
				IL_003b: ldnull
				IL_003c: br.s IL_0043

				IL_003e: callvirt instance string [System.Runtime]System.Object::ToString()

				IL_0043: ldstr " mod class"
				IL_0048: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_004d: call void Verse.DeepProfiler::Start(string)
				.try
				{
					.try
					{
						IL_0052: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> Verse.LoadedModManager::runningModClasses
						IL_0057: ldloc.1
						IL_0058: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass14_0'::'type'
						IL_005d: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod>::ContainsKey(!0)
						IL_0062: brfalse.s IL_0069

						IL_0064: leave IL_00ed

						IL_0069: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
						IL_006e: ldloc.1
						IL_006f: ldftn instance bool Verse.LoadedModManager/'<>c__DisplayClass14_0'::'<CreateModClasses>b__0'(class Verse.ModContentPack)
						IL_0075: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModContentPack, bool>::.ctor(object, native int)
						IL_007a: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<class Verse.ModContentPack>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
						IL_007f: call !!0 [System.Linq]System.Linq.Enumerable::FirstOrDefault<class Verse.ModContentPack>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
						IL_0084: stloc.2
						IL_0085: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> Verse.LoadedModManager::runningModClasses
						IL_008a: ldloc.1
						IL_008b: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass14_0'::'type'
						IL_0090: ldloc.1
						IL_0091: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass14_0'::'type'
						IL_0096: ldc.i4.1
						IL_0097: newarr [System.Runtime]System.Object
						IL_009c: dup
						IL_009d: ldc.i4.0
						IL_009e: ldloc.2
						IL_009f: stelem.ref
						IL_00a0: call object [System.Runtime]System.Activator::CreateInstance(class [System.Runtime]System.Type, object[])
						IL_00a5: castclass Verse.Mod
						IL_00aa: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod>::set_Item(!0, !1)
						IL_00af: leave.s IL_00ed
					} // end .try
					catch [System.Runtime]System.Exception
					{
						IL_00b1: stloc.3
						IL_00b2: ldstr "Error while instantiating a mod of type "
						IL_00b7: ldloc.1
						IL_00b8: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass14_0'::'type'
						IL_00bd: dup
						IL_00be: brtrue.s IL_00c4

						IL_00c0: pop
						IL_00c1: ldnull
						IL_00c2: br.s IL_00c9

						IL_00c4: callvirt instance string [System.Runtime]System.Object::ToString()

						IL_00c9: ldstr ": "
						IL_00ce: ldloc.3
						IL_00cf: dup
						IL_00d0: brtrue.s IL_00d6

						IL_00d2: pop
						IL_00d3: ldnull
						IL_00d4: br.s IL_00db

						IL_00d6: callvirt instance string [System.Runtime]System.Object::ToString()

						IL_00db: call string [System.Runtime]System.String::Concat(string, string, string, string)
						IL_00e0: call void Verse.Log::Error(string)
						IL_00e5: leave.s IL_00ed
					} // end handler
				} // end .try
				finally
				{
					IL_00e7: call void Verse.DeepProfiler::End()
					IL_00ec: endfinally
				} // end handler

				IL_00ed: ldloc.0
				IL_00ee: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_00f3: brtrue IL_001a
			// end loop

			IL_00f8: leave.s IL_0104
		} // end .try
		finally
		{
			IL_00fa: ldloc.0
			IL_00fb: brfalse.s IL_0103

			IL_00fd: ldloc.0
			IL_00fe: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0103: endfinally
		} // end handler

		IL_0104: ret
	} // end of method LoadedModManager::CreateModClasses

	.method public hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset> LoadModXML (
			[opt] bool hotReload
		) cil managed noinlining 
	{
		.param [1] = bool(false)
		// Method begins at RVA 0xbcf84
		// Header size: 12
		// Code size: 132 (0x84)
		.maxstack 5
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset>,
			[1] int32,
			[2] class Verse.ModContentPack,
			[3] class [System.Runtime]System.Exception
		)

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset>::.ctor()
		IL_0005: stloc.0
		IL_0006: ldc.i4.0
		IL_0007: stloc.1
		IL_0008: br.s IL_0075
		// loop start (head: IL_0075)
			IL_000a: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
			IL_000f: ldloc.1
			IL_0010: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::get_Item(int32)
			IL_0015: stloc.2
			IL_0016: ldstr "Loading "
			IL_001b: ldloc.2
			IL_001c: dup
			IL_001d: brtrue.s IL_0023

			IL_001f: pop
			IL_0020: ldnull
			IL_0021: br.s IL_0028

			IL_0023: callvirt instance string [System.Runtime]System.Object::ToString()

			IL_0028: call string [System.Runtime]System.String::Concat(string, string)
			IL_002d: call void Verse.DeepProfiler::Start(string)
			.try
			{
				.try
				{
					IL_0032: ldloc.0
					IL_0033: ldloc.2
					IL_0034: ldarg.0
					IL_0035: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.LoadableXmlAsset> Verse.ModContentPack::LoadDefs(bool)
					IL_003a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset>::AddRange(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!0>)
					IL_003f: leave.s IL_0071
				} // end .try
				catch [System.Runtime]System.Exception
				{
					IL_0041: stloc.3
					IL_0042: ldstr "Could not load defs for mod "
					IL_0047: ldloc.2
					IL_0048: callvirt instance string Verse.ModContentPack::get_PackageIdPlayerFacing()
					IL_004d: ldstr ": "
					IL_0052: ldloc.3
					IL_0053: dup
					IL_0054: brtrue.s IL_005a

					IL_0056: pop
					IL_0057: ldnull
					IL_0058: br.s IL_005f

					IL_005a: callvirt instance string [System.Runtime]System.Object::ToString()

					IL_005f: call string [System.Runtime]System.String::Concat(string, string, string, string)
					IL_0064: call void Verse.Log::Error(string)
					IL_0069: leave.s IL_0071
				} // end handler
			} // end .try
			finally
			{
				IL_006b: call void Verse.DeepProfiler::End()
				IL_0070: endfinally
			} // end handler

			IL_0071: ldloc.1
			IL_0072: ldc.i4.1
			IL_0073: add
			IL_0074: stloc.1

			IL_0075: ldloc.1
			IL_0076: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
			IL_007b: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::get_Count()
			IL_0080: blt.s IL_000a
		// end loop

		IL_0082: ldloc.0
		IL_0083: ret
	} // end of method LoadedModManager::LoadModXML

	.method public hidebysig static 
		void ErrorCheckPatches () cil managed noinlining 
	{
		// Method begins at RVA 0xbd030
		// Header size: 12
		// Code size: 305 (0x131)
		.maxstack 5
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>,
			[1] class Verse.ModContentPack,
			[2] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.PatchOperation>,
			[3] class Verse.PatchOperation,
			[4] class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>,
			[5] string,
			[6] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_0005: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::GetEnumerator()
		IL_000a: stloc.0
		.try
		{
			IL_000b: br IL_0114
			// loop start (head: IL_0114)
				IL_0010: ldloca.s 0
				IL_0012: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::get_Current()
				IL_0017: stloc.1
				IL_0018: ldloc.1
				IL_0019: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation> Verse.ModContentPack::get_Patches()
				IL_001e: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation>::GetEnumerator()
				IL_0023: stloc.2
				.try
				{
					IL_0024: br IL_00fd
					// loop start (head: IL_00fd)
						IL_0029: ldloc.2
						IL_002a: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.PatchOperation>::get_Current()
						IL_002f: stloc.3
						.try
						{
							IL_0030: ldloc.3
							IL_0031: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<string> Verse.PatchOperation::ConfigErrors()
							IL_0036: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
							IL_003b: stloc.s 4
							.try
							{
								IL_003d: br.s IL_008e
								// loop start (head: IL_008e)
									IL_003f: ldloc.s 4
									IL_0041: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<string>::get_Current()
									IL_0046: stloc.s 5
									IL_0048: ldc.i4.6
									IL_0049: newarr [System.Runtime]System.String
									IL_004e: dup
									IL_004f: ldc.i4.0
									IL_0050: ldstr "Config error in "
									IL_0055: stelem.ref
									IL_0056: dup
									IL_0057: ldc.i4.1
									IL_0058: ldloc.1
									IL_0059: callvirt instance string Verse.ModContentPack::get_Name()
									IL_005e: stelem.ref
									IL_005f: dup
									IL_0060: ldc.i4.2
									IL_0061: ldstr " patch "
									IL_0066: stelem.ref
									IL_0067: dup
									IL_0068: ldc.i4.3
									IL_0069: ldloc.3
									IL_006a: dup
									IL_006b: brtrue.s IL_0071

									IL_006d: pop
									IL_006e: ldnull
									IL_006f: br.s IL_0076

									IL_0071: callvirt instance string [System.Runtime]System.Object::ToString()

									IL_0076: stelem.ref
									IL_0077: dup
									IL_0078: ldc.i4.4
									IL_0079: ldstr ": "
									IL_007e: stelem.ref
									IL_007f: dup
									IL_0080: ldc.i4.5
									IL_0081: ldloc.s 5
									IL_0083: stelem.ref
									IL_0084: call string [System.Runtime]System.String::Concat(string[])
									IL_0089: call void Verse.Log::Error(string)

									IL_008e: ldloc.s 4
									IL_0090: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
									IL_0095: brtrue.s IL_003f
								// end loop

								IL_0097: leave.s IL_00a5
							} // end .try
							finally
							{
								IL_0099: ldloc.s 4
								IL_009b: brfalse.s IL_00a4

								IL_009d: ldloc.s 4
								IL_009f: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

								IL_00a4: endfinally
							} // end handler

							IL_00a5: leave.s IL_00fd
						} // end .try
						catch [System.Runtime]System.Exception
						{
							IL_00a7: stloc.s 6
							IL_00a9: ldc.i4.6
							IL_00aa: newarr [System.Runtime]System.String
							IL_00af: dup
							IL_00b0: ldc.i4.0
							IL_00b1: ldstr "Exception in ConfigErrors() of "
							IL_00b6: stelem.ref
							IL_00b7: dup
							IL_00b8: ldc.i4.1
							IL_00b9: ldloc.1
							IL_00ba: callvirt instance string Verse.ModContentPack::get_Name()
							IL_00bf: stelem.ref
							IL_00c0: dup
							IL_00c1: ldc.i4.2
							IL_00c2: ldstr " patch "
							IL_00c7: stelem.ref
							IL_00c8: dup
							IL_00c9: ldc.i4.3
							IL_00ca: ldloc.3
							IL_00cb: dup
							IL_00cc: brtrue.s IL_00d2

							IL_00ce: pop
							IL_00cf: ldnull
							IL_00d0: br.s IL_00d7

							IL_00d2: callvirt instance string [System.Runtime]System.Object::ToString()

							IL_00d7: stelem.ref
							IL_00d8: dup
							IL_00d9: ldc.i4.4
							IL_00da: ldstr ": "
							IL_00df: stelem.ref
							IL_00e0: dup
							IL_00e1: ldc.i4.5
							IL_00e2: ldloc.s 6
							IL_00e4: dup
							IL_00e5: brtrue.s IL_00eb

							IL_00e7: pop
							IL_00e8: ldnull
							IL_00e9: br.s IL_00f0

							IL_00eb: callvirt instance string [System.Runtime]System.Object::ToString()

							IL_00f0: stelem.ref
							IL_00f1: call string [System.Runtime]System.String::Concat(string[])
							IL_00f6: call void Verse.Log::Error(string)
							IL_00fb: leave.s IL_00fd
						} // end handler

						IL_00fd: ldloc.2
						IL_00fe: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
						IL_0103: brtrue IL_0029
					// end loop

					IL_0108: leave.s IL_0114
				} // end .try
				finally
				{
					IL_010a: ldloc.2
					IL_010b: brfalse.s IL_0113

					IL_010d: ldloc.2
					IL_010e: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

					IL_0113: endfinally
				} // end handler

				IL_0114: ldloca.s 0
				IL_0116: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::MoveNext()
				IL_011b: brtrue IL_0010
			// end loop

			IL_0120: leave.s IL_0130
		} // end .try
		finally
		{
			IL_0122: ldloca.s 0
			IL_0124: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>
			IL_012a: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_012f: endfinally
		} // end handler

		IL_0130: ret
	} // end of method LoadedModManager::ErrorCheckPatches

	.method public hidebysig static 
		void ApplyPatches (
			class [System.Xml.ReaderWriter]System.Xml.XmlDocument xmlDoc,
			class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset> assetlookup
		) cil managed noinlining 
	{
		// Method begins at RVA 0xbd1d4
		// Header size: 12
		// Code size: 118 (0x76)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.PatchOperation>,
			[1] class Verse.PatchOperation,
			[2] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_0005: ldsfld class [System.Runtime]System.Func`2<class Verse.ModContentPack, class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation>> Verse.LoadedModManager/'<>c'::'<>9__17_0'
		IL_000a: dup
		IL_000b: brtrue.s IL_0024

		IL_000d: pop
		IL_000e: ldsfld class Verse.LoadedModManager/'<>c' Verse.LoadedModManager/'<>c'::'<>9'
		IL_0013: ldftn instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation> Verse.LoadedModManager/'<>c'::'<ApplyPatches>b__17_0'(class Verse.ModContentPack)
		IL_0019: newobj instance void class [System.Runtime]System.Func`2<class Verse.ModContentPack, class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation>>::.ctor(object, native int)
		IL_001e: dup
		IL_001f: stsfld class [System.Runtime]System.Func`2<class Verse.ModContentPack, class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation>> Verse.LoadedModManager/'<>c'::'<>9__17_0'

		IL_0024: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1> [System.Linq]System.Linq.Enumerable::SelectMany<class Verse.ModContentPack, class Verse.PatchOperation>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!1>>)
		IL_0029: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation>::GetEnumerator()
		IL_002e: stloc.0
		.try
		{
			IL_002f: br.s IL_0061
			// loop start (head: IL_0061)
				IL_0031: ldloc.0
				IL_0032: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.PatchOperation>::get_Current()
				IL_0037: stloc.1
				.try
				{
					IL_0038: ldloc.1
					IL_0039: ldarg.0
					IL_003a: callvirt instance bool Verse.PatchOperation::Apply(class [System.Xml.ReaderWriter]System.Xml.XmlDocument)
					IL_003f: pop
					IL_0040: leave.s IL_0061
				} // end .try
				catch [System.Runtime]System.Exception
				{
					IL_0042: stloc.2
					IL_0043: ldstr "Error in patch.Apply(): "
					IL_0048: ldloc.2
					IL_0049: dup
					IL_004a: brtrue.s IL_0050

					IL_004c: pop
					IL_004d: ldnull
					IL_004e: br.s IL_0055

					IL_0050: callvirt instance string [System.Runtime]System.Object::ToString()

					IL_0055: call string [System.Runtime]System.String::Concat(string, string)
					IL_005a: call void Verse.Log::Error(string)
					IL_005f: leave.s IL_0061
				} // end handler

				IL_0061: ldloc.0
				IL_0062: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0067: brtrue.s IL_0031
			// end loop

			IL_0069: leave.s IL_0075
		} // end .try
		finally
		{
			IL_006b: ldloc.0
			IL_006c: brfalse.s IL_0074

			IL_006e: ldloc.0
			IL_006f: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0074: endfinally
		} // end handler

		IL_0075: ret
	} // end of method LoadedModManager::ApplyPatches

	.method public hidebysig static 
		class [System.Xml.ReaderWriter]System.Xml.XmlDocument CombineIntoUnifiedXML (
			class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset> xmls,
			class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset> assetlookup
		) cil managed noinlining 
	{
		// Method begins at RVA 0xbd274
		// Header size: 12
		// Code size: 319 (0x13f)
		.maxstack 4
		.locals init (
			[0] class [System.Xml.ReaderWriter]System.Xml.XmlDocument,
			[1] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.LoadableXmlAsset>,
			[2] class Verse.LoadableXmlAsset,
			[3] class [System.Runtime]System.Collections.IEnumerator,
			[4] class [System.Xml.ReaderWriter]System.Xml.XmlNode,
			[5] class [System.Xml.ReaderWriter]System.Xml.XmlNode,
			[6] class [System.Runtime]System.IDisposable
		)

		IL_0000: newobj instance void [System.Xml.ReaderWriter]System.Xml.XmlDocument::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldloc.0
		IL_0008: ldstr "Defs"
		IL_000d: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlElement [System.Xml.ReaderWriter]System.Xml.XmlDocument::CreateElement(string)
		IL_0012: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlNode [System.Xml.ReaderWriter]System.Xml.XmlNode::AppendChild(class [System.Xml.ReaderWriter]System.Xml.XmlNode)
		IL_0017: pop
		IL_0018: ldarg.0
		IL_0019: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.LoadableXmlAsset>::GetEnumerator()
		IL_001e: stloc.1
		.try
		{
			IL_001f: br IL_0121
			// loop start (head: IL_0121)
				IL_0024: ldloca.s 1
				IL_0026: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.LoadableXmlAsset>::get_Current()
				IL_002b: stloc.2
				IL_002c: ldloc.2
				IL_002d: ldfld class [System.Xml.ReaderWriter]System.Xml.XmlDocument Verse.LoadableXmlAsset::xmlDoc
				IL_0032: brfalse.s IL_0041

				IL_0034: ldloc.2
				IL_0035: ldfld class [System.Xml.ReaderWriter]System.Xml.XmlDocument Verse.LoadableXmlAsset::xmlDoc
				IL_003a: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlElement [System.Xml.ReaderWriter]System.Xml.XmlDocument::get_DocumentElement()
				IL_003f: brtrue.s IL_006b

				IL_0041: ldstr "{0}: unknown parse failure"
				IL_0046: ldloc.2
				IL_0047: ldfld string Verse.LoadableXmlAsset::fullFolderPath
				IL_004c: ldstr "/"
				IL_0051: ldloc.2
				IL_0052: ldfld string Verse.LoadableXmlAsset::name
				IL_0057: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_005c: call string [System.Runtime]System.String::Format(string, object)
				IL_0061: call void Verse.Log::Error(string)
				IL_0066: br IL_0121

				IL_006b: ldloc.2
				IL_006c: ldfld class [System.Xml.ReaderWriter]System.Xml.XmlDocument Verse.LoadableXmlAsset::xmlDoc
				IL_0071: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlElement [System.Xml.ReaderWriter]System.Xml.XmlDocument::get_DocumentElement()
				IL_0076: callvirt instance string [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Name()
				IL_007b: ldstr "Defs"
				IL_0080: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_0085: brfalse.s IL_00bc

				IL_0087: ldstr "{0}: root element named {1}; should be named Defs"
				IL_008c: ldloc.2
				IL_008d: ldfld string Verse.LoadableXmlAsset::fullFolderPath
				IL_0092: ldstr "/"
				IL_0097: ldloc.2
				IL_0098: ldfld string Verse.LoadableXmlAsset::name
				IL_009d: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_00a2: ldloc.2
				IL_00a3: ldfld class [System.Xml.ReaderWriter]System.Xml.XmlDocument Verse.LoadableXmlAsset::xmlDoc
				IL_00a8: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlElement [System.Xml.ReaderWriter]System.Xml.XmlDocument::get_DocumentElement()
				IL_00ad: callvirt instance string [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Name()
				IL_00b2: call string [System.Runtime]System.String::Format(string, object, object)
				IL_00b7: call void Verse.Log::Error(string)

				IL_00bc: ldloc.2
				IL_00bd: ldfld class [System.Xml.ReaderWriter]System.Xml.XmlDocument Verse.LoadableXmlAsset::xmlDoc
				IL_00c2: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlElement [System.Xml.ReaderWriter]System.Xml.XmlDocument::get_DocumentElement()
				IL_00c7: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlNodeList [System.Xml.ReaderWriter]System.Xml.XmlNode::get_ChildNodes()
				IL_00cc: callvirt instance class [System.Runtime]System.Collections.IEnumerator [System.Xml.ReaderWriter]System.Xml.XmlNodeList::GetEnumerator()
				IL_00d1: stloc.3
				.try
				{
					IL_00d2: br.s IL_0103
					// loop start (head: IL_0103)
						IL_00d4: ldloc.3
						IL_00d5: callvirt instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
						IL_00da: castclass [System.Xml.ReaderWriter]System.Xml.XmlNode
						IL_00df: stloc.s 4
						IL_00e1: ldloc.0
						IL_00e2: ldloc.s 4
						IL_00e4: ldc.i4.1
						IL_00e5: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlNode [System.Xml.ReaderWriter]System.Xml.XmlDocument::ImportNode(class [System.Xml.ReaderWriter]System.Xml.XmlNode, bool)
						IL_00ea: stloc.s 5
						IL_00ec: ldarg.1
						IL_00ed: ldloc.s 5
						IL_00ef: ldloc.2
						IL_00f0: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>::set_Item(!0, !1)
						IL_00f5: ldloc.0
						IL_00f6: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlElement [System.Xml.ReaderWriter]System.Xml.XmlDocument::get_DocumentElement()
						IL_00fb: ldloc.s 5
						IL_00fd: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlNode [System.Xml.ReaderWriter]System.Xml.XmlNode::AppendChild(class [System.Xml.ReaderWriter]System.Xml.XmlNode)
						IL_0102: pop

						IL_0103: ldloc.3
						IL_0104: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
						IL_0109: brtrue.s IL_00d4
					// end loop

					IL_010b: leave.s IL_0121
				} // end .try
				finally
				{
					IL_010d: ldloc.3
					IL_010e: isinst [System.Runtime]System.IDisposable
					IL_0113: stloc.s 6
					IL_0115: ldloc.s 6
					IL_0117: brfalse.s IL_0120

					IL_0119: ldloc.s 6
					IL_011b: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

					IL_0120: endfinally
				} // end handler

				IL_0121: ldloca.s 1
				IL_0123: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.LoadableXmlAsset>::MoveNext()
				IL_0128: brtrue IL_0024
			// end loop

			IL_012d: leave.s IL_013d
		} // end .try
		finally
		{
			IL_012f: ldloca.s 1
			IL_0131: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.LoadableXmlAsset>
			IL_0137: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_013c: endfinally
		} // end handler

		IL_013d: ldloc.0
		IL_013e: ret
	} // end of method LoadedModManager::CombineIntoUnifiedXML

	.method public hidebysig static 
		void ParseAndProcessXML (
			class [System.Xml.ReaderWriter]System.Xml.XmlDocument xmlDoc,
			class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset> assetlookup,
			[opt] bool hotReload
		) cil managed noinlining 
	{
		.param [3] = bool(false)
		// Method begins at RVA 0xbd3f4
		// Header size: 12
		// Code size: 767 (0x2ff)
		.maxstack 3
		.locals init (
			[0] class Verse.LoadedModManager/'<>c__DisplayClass19_0',
			[1] class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>,
			[2] bool,
			[3] class [System.Runtime]System.Collections.IEnumerator,
			[4] object,
			[5] class [System.Runtime]System.IDisposable,
			[6] int32,
			[7] int32,
			[8] class Verse.LoadableXmlAsset,
			[9] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>,
			[10] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Xml.ReaderWriter]System.Xml.XmlNode>,
			[11] class [System.Xml.ReaderWriter]System.Xml.XmlNode,
			[12] string,
			[13] string[],
			[14] class Verse.LoadableXmlAsset,
			[15] class Verse.Def,
			[16] class Verse.ModContentPack,
			[17] class Verse.Def
		)

		IL_0000: newobj instance void Verse.LoadedModManager/'<>c__DisplayClass19_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldarg.0
		IL_0007: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlElement [System.Xml.ReaderWriter]System.Xml.XmlDocument::get_DocumentElement()
		IL_000c: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlNodeList [System.Xml.ReaderWriter]System.Xml.XmlNode::get_ChildNodes()
		IL_0011: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::.ctor()
		IL_0016: stloc.1
		IL_0017: callvirt instance class [System.Runtime]System.Collections.IEnumerator [System.Xml.ReaderWriter]System.Xml.XmlNodeList::GetEnumerator()
		IL_001c: stloc.3
		.try
		{
			IL_001d: br.s IL_0034
			// loop start (head: IL_0034)
				IL_001f: ldloc.3
				IL_0020: callvirt instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
				IL_0025: stloc.s 4
				IL_0027: ldloc.1
				IL_0028: ldloc.s 4
				IL_002a: isinst [System.Xml.ReaderWriter]System.Xml.XmlNode
				IL_002f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::Add(!0)

				IL_0034: ldloc.3
				IL_0035: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_003a: brtrue.s IL_001f
			// end loop

			IL_003c: leave.s IL_0052
		} // end .try
		finally
		{
			IL_003e: ldloc.3
			IL_003f: isinst [System.Runtime]System.IDisposable
			IL_0044: stloc.s 5
			IL_0046: ldloc.s 5
			IL_0048: brfalse.s IL_0051

			IL_004a: ldloc.s 5
			IL_004c: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_0051: endfinally
		} // end handler

		IL_0052: ldstr "Loading asset nodes "
		IL_0057: ldloc.1
		IL_0058: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::get_Count()
		IL_005d: stloc.s 6
		IL_005f: ldloca.s 6
		IL_0061: call instance string [System.Runtime]System.Int32::ToString()
		IL_0066: call string [System.Runtime]System.String::Concat(string, string)
		IL_006b: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_0070: ldc.i4.0
			IL_0071: stloc.s 7
			IL_0073: br.s IL_00de
			// loop start (head: IL_00de)
				IL_0075: ldloc.1
				IL_0076: ldloc.s 7
				IL_0078: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::get_Item(int32)
				IL_007d: callvirt instance valuetype [System.Xml.ReaderWriter]System.Xml.XmlNodeType [System.Xml.ReaderWriter]System.Xml.XmlNode::get_NodeType()
				IL_0082: ldc.i4.1
				IL_0083: bne.un.s IL_00d8

				IL_0085: ldnull
				IL_0086: stloc.s 8
				IL_0088: ldstr "assetlookup.TryGetValue"
				IL_008d: call void Verse.DeepProfiler::Start(string)
				.try
				{
					IL_0092: ldarg.1
					IL_0093: ldloc.1
					IL_0094: ldloc.s 7
					IL_0096: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::get_Item(int32)
					IL_009b: ldloca.s 8
					IL_009d: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>::TryGetValue(!0, !1&)
					IL_00a2: pop
					IL_00a3: leave.s IL_00ab
				} // end .try
				finally
				{
					IL_00a5: call void Verse.DeepProfiler::End()
					IL_00aa: endfinally
				} // end handler

				IL_00ab: ldstr "XmlInheritance.TryRegister"
				IL_00b0: call void Verse.DeepProfiler::Start(string)
				.try
				{
					IL_00b5: ldloc.1
					IL_00b6: ldloc.s 7
					IL_00b8: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::get_Item(int32)
					IL_00bd: ldloc.s 8
					IL_00bf: brtrue.s IL_00c4

					IL_00c1: ldnull
					IL_00c2: br.s IL_00cb

					IL_00c4: ldloc.s 8
					IL_00c6: ldfld class Verse.ModContentPack Verse.LoadableXmlAsset::mod

					IL_00cb: call void Verse.XmlInheritance::TryRegister(class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.ModContentPack)
					IL_00d0: leave.s IL_00d8
				} // end .try
				finally
				{
					IL_00d2: call void Verse.DeepProfiler::End()
					IL_00d7: endfinally
				} // end handler

				IL_00d8: ldloc.s 7
				IL_00da: ldc.i4.1
				IL_00db: add
				IL_00dc: stloc.s 7

				IL_00de: ldloc.s 7
				IL_00e0: ldloc.1
				IL_00e1: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::get_Count()
				IL_00e6: blt.s IL_0075
			// end loop

			IL_00e8: leave.s IL_00f0
		} // end .try
		finally
		{
			IL_00ea: call void Verse.DeepProfiler::End()
			IL_00ef: endfinally
		} // end handler

		IL_00f0: ldstr "XmlInheritance.Resolve()"
		IL_00f5: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_00fa: call void Verse.XmlInheritance::Resolve()
			IL_00ff: leave.s IL_0107
		} // end .try
		finally
		{
			IL_0101: call void Verse.DeepProfiler::End()
			IL_0106: endfinally
		} // end handler

		IL_0107: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_010c: call !!0 [System.Linq]System.Linq.Enumerable::FirstOrDefault<class Verse.ModContentPack>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0111: pop
		IL_0112: ldarg.2
		IL_0113: brfalse.s IL_0148

		IL_0115: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_011a: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::GetEnumerator()
		IL_011f: stloc.s 9
		.try
		{
			IL_0121: br.s IL_012f
			// loop start (head: IL_012f)
				IL_0123: ldloca.s 9
				IL_0125: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::get_Current()
				IL_012a: callvirt instance void Verse.ModContentPack::ClearDefs()

				IL_012f: ldloca.s 9
				IL_0131: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::MoveNext()
				IL_0136: brtrue.s IL_0123
			// end loop

			IL_0138: leave.s IL_0148
		} // end .try
		finally
		{
			IL_013a: ldloca.s 9
			IL_013c: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>
			IL_0142: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0147: endfinally
		} // end handler

		IL_0148: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> Verse.LoadedModManager::patchedDefs
		IL_014d: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.Def>::Clear()
		IL_0152: ldloc.0
		IL_0153: newobj instance void class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>>::.ctor()
		IL_0158: stfld class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> Verse.LoadedModManager/'<>c__DisplayClass19_0'::toHotReloadCopy
		IL_015d: ldstr "legacy-xml-deserializer"
		IL_0162: call bool Verse.GenCommandLine::CommandLineArgPassed(string)
		IL_0167: ldc.i4.0
		IL_0168: ceq
		IL_016a: stloc.2
		IL_016b: ldstr "Loading defs for "
		IL_0170: ldloc.1
		IL_0171: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::get_Count()
		IL_0176: stloc.s 6
		IL_0178: ldloca.s 6
		IL_017a: call instance string [System.Runtime]System.Int32::ToString()
		IL_017f: ldstr " nodes"
		IL_0184: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0189: call void Verse.DeepProfiler::Start(string)
		.try
		{
			IL_018e: ldloc.1
			IL_018f: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::GetEnumerator()
			IL_0194: stloc.s 10
			.try
			{
				IL_0196: br IL_02be
				// loop start (head: IL_02be)
					IL_019b: ldloca.s 10
					IL_019d: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::get_Current()
					IL_01a2: stloc.s 11
					IL_01a4: ldloc.s 11
					IL_01a6: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlAttributeCollection [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Attributes()
					IL_01ab: dup
					IL_01ac: brtrue.s IL_01b2

					IL_01ae: pop
					IL_01af: ldnull
					IL_01b0: br.s IL_01cd

					IL_01b2: ldstr "MayRequire"
					IL_01b7: call instance class [System.Xml.ReaderWriter]System.Xml.XmlAttribute [System.Xml.ReaderWriter]System.Xml.XmlAttributeCollection::get_ItemOf(string)
					IL_01bc: dup
					IL_01bd: brtrue.s IL_01c3

					IL_01bf: pop
					IL_01c0: ldnull
					IL_01c1: br.s IL_01cd

					IL_01c3: callvirt instance string [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Value()
					IL_01c8: callvirt instance string [System.Runtime]System.String::ToLower()

					IL_01cd: stloc.s 12
					IL_01cf: ldloc.s 12
					IL_01d1: brfalse.s IL_01e7

					IL_01d3: ldloc.s 12
					IL_01d5: ldc.i4.s 44
					IL_01d7: ldc.i4.0
					IL_01d8: callvirt instance string[] [System.Runtime]System.String::Split(char, valuetype [System.Runtime]System.StringSplitOptions)
					IL_01dd: call bool Verse.ModLister::AllModsActiveNoSuffix(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>)
					IL_01e2: brfalse IL_02be

					IL_01e7: ldloc.s 11
					IL_01e9: callvirt instance class [System.Xml.ReaderWriter]System.Xml.XmlAttributeCollection [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Attributes()
					IL_01ee: dup
					IL_01ef: brtrue.s IL_01f5

					IL_01f1: pop
					IL_01f2: ldnull
					IL_01f3: br.s IL_0218

					IL_01f5: ldstr "MayRequireAnyOf"
					IL_01fa: call instance class [System.Xml.ReaderWriter]System.Xml.XmlAttribute [System.Xml.ReaderWriter]System.Xml.XmlAttributeCollection::get_ItemOf(string)
					IL_01ff: dup
					IL_0200: brtrue.s IL_0206

					IL_0202: pop
					IL_0203: ldnull
					IL_0204: br.s IL_0218

					IL_0206: callvirt instance string [System.Xml.ReaderWriter]System.Xml.XmlNode::get_Value()
					IL_020b: callvirt instance string [System.Runtime]System.String::ToLower()
					IL_0210: ldc.i4.s 44
					IL_0212: ldc.i4.0
					IL_0213: callvirt instance string[] [System.Runtime]System.String::Split(char, valuetype [System.Runtime]System.StringSplitOptions)

					IL_0218: stloc.s 13
					IL_021a: ldloc.s 13
					IL_021c: call bool Verse.GenList::NullOrEmpty<string>(class [System.Runtime]System.Collections.Generic.IList`1<!!0>)
					IL_0221: brtrue.s IL_022f

					IL_0223: ldloc.s 13
					IL_0225: call bool Verse.ModLister::AnyModActiveNoSuffix(class [System.Runtime]System.Collections.Generic.IEnumerable`1<string>)
					IL_022a: brfalse IL_02be

					IL_022f: ldarg.1
					IL_0230: ldloc.s 11
					IL_0232: ldnull
					IL_0233: call !!1 Verse.GenCollection::TryGetValue<class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset>(class [System.Runtime]System.Collections.Generic.IReadOnlyDictionary`2<!!0, !!1>, !!0, !!1)
					IL_0238: stloc.s 14
					IL_023a: ldloc.2
					IL_023b: brtrue.s IL_0248

					IL_023d: ldloc.s 11
					IL_023f: ldloc.s 14
					IL_0241: call class Verse.Def Verse.DirectXmlLoader::DefFromNode(class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset)
					IL_0246: br.s IL_0251

					IL_0248: ldloc.s 11
					IL_024a: ldloc.s 14
					IL_024c: call class Verse.Def Verse.DirectXmlToObjectNew::DefFromNodeNew(class [System.Xml.ReaderWriter]System.Xml.XmlNode, class Verse.LoadableXmlAsset)

					IL_0251: stloc.s 15
					IL_0253: ldloc.s 15
					IL_0255: brfalse.s IL_02be

					IL_0257: ldarg.2
					IL_0258: brfalse.s IL_028c

					IL_025a: ldloc.s 15
					IL_025c: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
					IL_0261: ldloc.s 15
					IL_0263: ldfld string Verse.Def::defName
					IL_0268: ldc.i4.1
					IL_0269: call class Verse.Def Verse.GenDefDatabase::GetDefSilentFail(class [System.Runtime]System.Type, string, bool)
					IL_026e: stloc.s 17
					IL_0270: ldloc.s 17
					IL_0272: brfalse.s IL_028c

					IL_0274: ldloc.0
					IL_0275: ldfld class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> Verse.LoadedModManager/'<>c__DisplayClass19_0'::toHotReloadCopy
					IL_027a: ldloc.s 15
					IL_027c: ldloc.s 17
					IL_027e: newobj instance void valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>::.ctor(!0, !1)
					IL_0283: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>>::Add(!0)
					IL_0288: ldloc.s 17
					IL_028a: stloc.s 15

					IL_028c: ldloc.s 14
					IL_028e: brtrue.s IL_0293

					IL_0290: ldnull
					IL_0291: br.s IL_029a

					IL_0293: ldloc.s 14
					IL_0295: ldfld class Verse.ModContentPack Verse.LoadableXmlAsset::mod

					IL_029a: stloc.s 16
					IL_029c: ldloc.s 16
					IL_029e: brfalse.s IL_02b2

					IL_02a0: ldloc.s 16
					IL_02a2: ldloc.s 15
					IL_02a4: ldloc.s 14
					IL_02a6: ldfld string Verse.LoadableXmlAsset::name
					IL_02ab: callvirt instance void Verse.ModContentPack::AddDef(class Verse.Def, string)
					IL_02b0: br.s IL_02be

					IL_02b2: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> Verse.LoadedModManager::patchedDefs
					IL_02b7: ldloc.s 15
					IL_02b9: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.Def>::Add(!0)

					IL_02be: ldloca.s 10
					IL_02c0: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Xml.ReaderWriter]System.Xml.XmlNode>::MoveNext()
					IL_02c5: brtrue IL_019b
				// end loop

				IL_02ca: leave.s IL_02e0
			} // end .try
			finally
			{
				IL_02cc: ldloca.s 10
				IL_02ce: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Xml.ReaderWriter]System.Xml.XmlNode>
				IL_02d4: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
				IL_02d9: endfinally
			} // end handler
		} // end .try
		finally
		{
			IL_02da: call void Verse.DeepProfiler::End()
			IL_02df: endfinally
		} // end handler

		IL_02e0: ldloc.0
		IL_02e1: ldfld class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>> Verse.LoadedModManager/'<>c__DisplayClass19_0'::toHotReloadCopy
		IL_02e6: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<valuetype [System.Runtime]System.ValueTuple`2<class Verse.Def, class Verse.Def>>::get_Count()
		IL_02eb: brfalse.s IL_02fe

		IL_02ed: ldloc.0
		IL_02ee: ldftn instance void Verse.LoadedModManager/'<>c__DisplayClass19_0'::'<ParseAndProcessXML>b__0'()
		IL_02f4: newobj instance void [System.Runtime]System.Action::.ctor(object, native int)
		IL_02f9: call void Verse.LongEventHandler::ExecuteWhenFinished(class [System.Runtime]System.Action)

		IL_02fe: ret
	} // end of method LoadedModManager::ParseAndProcessXML

	.method public hidebysig static 
		void ClearCachedPatches () cil managed noinlining 
	{
		// Method begins at RVA 0xbd7c4
		// Header size: 12
		// Code size: 141 (0x8d)
		.maxstack 3
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>,
			[1] class Verse.ModContentPack,
			[2] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.PatchOperation>,
			[3] class Verse.PatchOperation,
			[4] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_0005: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::GetEnumerator()
		IL_000a: stloc.0
		.try
		{
			IL_000b: br.s IL_0073
			// loop start (head: IL_0073)
				IL_000d: ldloca.s 0
				IL_000f: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::get_Current()
				IL_0014: stloc.1
				IL_0015: ldloc.1
				IL_0016: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation> Verse.ModContentPack::get_Patches()
				IL_001b: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.PatchOperation>::GetEnumerator()
				IL_0020: stloc.2
				.try
				{
					IL_0021: br.s IL_0059
					// loop start (head: IL_0059)
						IL_0023: ldloc.2
						IL_0024: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.PatchOperation>::get_Current()
						IL_0029: stloc.3
						.try
						{
							IL_002a: ldloc.3
							IL_002b: ldloc.1
							IL_002c: callvirt instance string Verse.ModContentPack::get_Name()
							IL_0031: callvirt instance void Verse.PatchOperation::Complete(string)
							IL_0036: leave.s IL_0059
						} // end .try
						catch [System.Runtime]System.Exception
						{
							IL_0038: stloc.s 4
							IL_003a: ldstr "Error in patch.Complete(): "
							IL_003f: ldloc.s 4
							IL_0041: dup
							IL_0042: brtrue.s IL_0048

							IL_0044: pop
							IL_0045: ldnull
							IL_0046: br.s IL_004d

							IL_0048: callvirt instance string [System.Runtime]System.Object::ToString()

							IL_004d: call string [System.Runtime]System.String::Concat(string, string)
							IL_0052: call void Verse.Log::Error(string)
							IL_0057: leave.s IL_0059
						} // end handler

						IL_0059: ldloc.2
						IL_005a: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
						IL_005f: brtrue.s IL_0023
					// end loop

					IL_0061: leave.s IL_006d
				} // end .try
				finally
				{
					IL_0063: ldloc.2
					IL_0064: brfalse.s IL_006c

					IL_0066: ldloc.2
					IL_0067: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

					IL_006c: endfinally
				} // end handler

				IL_006d: ldloc.1
				IL_006e: callvirt instance void Verse.ModContentPack::ClearPatchesCache()

				IL_0073: ldloca.s 0
				IL_0075: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::MoveNext()
				IL_007a: brtrue.s IL_000d
			// end loop

			IL_007c: leave.s IL_008c
		} // end .try
		finally
		{
			IL_007e: ldloca.s 0
			IL_0080: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>
			IL_0086: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_008b: endfinally
		} // end handler

		IL_008c: ret
	} // end of method LoadedModManager::ClearCachedPatches

	.method public hidebysig static 
		void ClearDestroy () cil managed noinlining 
	{
		// Method begins at RVA 0xbd888
		// Header size: 12
		// Code size: 101 (0x65)
		.maxstack 3
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>,
			[1] class Verse.ModContentPack,
			[2] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_0005: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::GetEnumerator()
		IL_000a: stloc.0
		.try
		{
			IL_000b: br.s IL_003c
			// loop start (head: IL_003c)
				IL_000d: ldloca.s 0
				IL_000f: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::get_Current()
				IL_0014: stloc.1
				.try
				{
					IL_0015: ldloc.1
					IL_0016: callvirt instance void Verse.ModContentPack::ClearDestroy()
					IL_001b: leave.s IL_003c
				} // end .try
				catch [System.Runtime]System.Exception
				{
					IL_001d: stloc.2
					IL_001e: ldstr "Error in mod.ClearDestroy(): "
					IL_0023: ldloc.2
					IL_0024: dup
					IL_0025: brtrue.s IL_002b

					IL_0027: pop
					IL_0028: ldnull
					IL_0029: br.s IL_0030

					IL_002b: callvirt instance string [System.Runtime]System.Object::ToString()

					IL_0030: call string [System.Runtime]System.String::Concat(string, string)
					IL_0035: call void Verse.Log::Error(string)
					IL_003a: leave.s IL_003c
				} // end handler

				IL_003c: ldloca.s 0
				IL_003e: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>::MoveNext()
				IL_0043: brtrue.s IL_000d
			// end loop

			IL_0045: leave.s IL_0055
		} // end .try
		finally
		{
			IL_0047: ldloca.s 0
			IL_0049: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class Verse.ModContentPack>
			IL_004f: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0054: endfinally
		} // end handler

		IL_0055: ldsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_005a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::Clear()
		IL_005f: call void Verse.GenTypes::ClearCache()
		IL_0064: ret
	} // end of method LoadedModManager::ClearDestroy

	.method public hidebysig static 
		!!T GetMod<(Verse.Mod) T> () cil managed noinlining 
	{
		// Method begins at RVA 0xbd918
		// Header size: 1
		// Code size: 26 (0x1a)
		.maxstack 8

		IL_0000: ldtoken !!T
		IL_0005: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000a: call class Verse.Mod Verse.LoadedModManager::GetMod(class [System.Runtime]System.Type)
		IL_000f: isinst !!T
		IL_0014: unbox.any !!T
		IL_0019: ret
	} // end of method LoadedModManager::GetMod

	.method public hidebysig static 
		class Verse.Mod GetMod (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0xbd934
		// Header size: 12
		// Code size: 84 (0x54)
		.maxstack 3
		.locals init (
			[0] class Verse.LoadedModManager/'<>c__DisplayClass23_0',
			[1] valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod>
		)

		IL_0000: newobj instance void Verse.LoadedModManager/'<>c__DisplayClass23_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldarg.0
		IL_0008: stfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass23_0'::'type'
		IL_000d: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> Verse.LoadedModManager::runningModClasses
		IL_0012: ldloc.0
		IL_0013: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass23_0'::'type'
		IL_0018: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod>::ContainsKey(!0)
		IL_001d: brfalse.s IL_0030

		IL_001f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> Verse.LoadedModManager::runningModClasses
		IL_0024: ldloc.0
		IL_0025: ldfld class [System.Runtime]System.Type Verse.LoadedModManager/'<>c__DisplayClass23_0'::'type'
		IL_002a: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod>::get_Item(!0)
		IL_002f: ret

		IL_0030: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> Verse.LoadedModManager::runningModClasses
		IL_0035: ldloc.0
		IL_0036: ldftn instance bool Verse.LoadedModManager/'<>c__DisplayClass23_0'::'<GetMod>b__0'(valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod>)
		IL_003c: newobj instance void class [System.Runtime]System.Func`2<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod>, bool>::.ctor(object, native int)
		IL_0041: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod>>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0046: call !!0 [System.Linq]System.Linq.Enumerable::FirstOrDefault<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod>>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_004b: stloc.1
		IL_004c: ldloca.s 1
		IL_004e: call instance !1 valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<class [System.Runtime]System.Type, class Verse.Mod>::get_Value()
		IL_0053: ret
	} // end of method LoadedModManager::GetMod

	.method public hidebysig static 
		string GetSettingsFilename (
			string modIdentifier,
			string modHandleName
		) cil managed noinlining 
	{
		// Method begins at RVA 0xbd994
		// Header size: 1
		// Code size: 28 (0x1c)
		.maxstack 8

		IL_0000: call string Verse.GenFilePaths::get_ConfigFolderPath()
		IL_0005: ldstr "Mod_{0}_{1}.xml"
		IL_000a: ldarg.0
		IL_000b: ldarg.1
		IL_000c: call string [System.Runtime]System.String::Format(string, object, object)
		IL_0011: call string Verse.GenText::SanitizeFilename(string)
		IL_0016: call string [System.Runtime]System.IO.Path::Combine(string, string)
		IL_001b: ret
	} // end of method LoadedModManager::GetSettingsFilename

	.method public hidebysig static 
		!!T ReadModSettings<.ctor (Verse.ModSettings) T> (
			string modIdentifier,
			string modHandleName
		) cil managed noinlining 
	{
		// Method begins at RVA 0xbd9b4
		// Header size: 12
		// Code size: 116 (0x74)
		.maxstack 3
		.locals init (
			[0] string,
			[1] !!T,
			[2] class [System.Runtime]System.Exception
		)

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call string Verse.LoadedModManager::GetSettingsFilename(string, string)
		IL_0007: stloc.0
		IL_0008: ldloca.s 1
		IL_000a: initobj !!T
		.try
		{
			IL_0010: ldloc.0
			IL_0011: call bool [System.Runtime]System.IO.File::Exists(string)
			IL_0016: brfalse.s IL_0041

			IL_0018: ldsfld class Verse.ScribeLoader Verse.Scribe::loader
			IL_001d: ldloc.0
			IL_001e: callvirt instance void Verse.ScribeLoader::InitLoading(string)
			.try
			{
				IL_0023: ldloca.s 1
				IL_0025: ldstr "ModSettings"
				IL_002a: call !!0[] [System.Runtime]System.Array::Empty<object>()
				IL_002f: call void Verse.Scribe_Deep::Look<!!T>(!!0&, string, object[])
				IL_0034: leave.s IL_0041
			} // end .try
			finally
			{
				IL_0036: ldsfld class Verse.ScribeLoader Verse.Scribe::loader
				IL_003b: callvirt instance void Verse.ScribeLoader::FinalizeLoading()
				IL_0040: endfinally
			} // end handler

			IL_0041: leave.s IL_0064
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0043: stloc.2
			IL_0044: ldstr "Caught exception while loading mod settings data for {0}. Generating fresh settings. The exception was: {1}"
			IL_0049: ldarg.0
			IL_004a: ldloc.2
			IL_004b: callvirt instance string [System.Runtime]System.Object::ToString()
			IL_0050: call string [System.Runtime]System.String::Format(string, object, object)
			IL_0055: call void Verse.Log::Warning(string)
			IL_005a: ldloca.s 1
			IL_005c: initobj !!T
			IL_0062: leave.s IL_0064
		} // end handler

		IL_0064: ldloc.1
		IL_0065: box !!T
		IL_006a: brtrue.s IL_0072

		IL_006c: call !!0 [System.Runtime]System.Activator::CreateInstance<!!T>()
		IL_0071: stloc.1

		IL_0072: ldloc.1
		IL_0073: ret
	} // end of method LoadedModManager::ReadModSettings

	.method public hidebysig static 
		void WriteModSettings (
			string modIdentifier,
			string modHandleName,
			class Verse.ModSettings settings
		) cil managed noinlining 
	{
		// Method begins at RVA 0xbda50
		// Header size: 12
		// Code size: 53 (0x35)
		.maxstack 3

		IL_0000: ldsfld class Verse.ScribeSaver Verse.Scribe::saver
		IL_0005: ldarg.0
		IL_0006: ldarg.1
		IL_0007: call string Verse.LoadedModManager::GetSettingsFilename(string, string)
		IL_000c: ldstr "SettingsBlock"
		IL_0011: callvirt instance void Verse.ScribeSaver::InitSaving(string, string)
		.try
		{
			IL_0016: ldarga.s settings
			IL_0018: ldstr "ModSettings"
			IL_001d: call !!0[] [System.Runtime]System.Array::Empty<object>()
			IL_0022: call void Verse.Scribe_Deep::Look<class Verse.ModSettings>(!!0&, string, object[])
			IL_0027: leave.s IL_0034
		} // end .try
		finally
		{
			IL_0029: ldsfld class Verse.ScribeSaver Verse.Scribe::saver
			IL_002e: callvirt instance void Verse.ScribeSaver::FinalizeSaving()
			IL_0033: endfinally
		} // end handler

		IL_0034: ret
	} // end of method LoadedModManager::WriteModSettings

	.method public hidebysig specialname rtspecialname static 
		void .cctor () cil managed noinlining 
	{
		// Method begins at RVA 0xbdaa4
		// Header size: 1
		// Code size: 31 (0x1f)
		.maxstack 8

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack>::.ctor()
		IL_0005: stsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::runningMods
		IL_000a: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod>::.ctor()
		IL_000f: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class Verse.Mod> Verse.LoadedModManager::runningModClasses
		IL_0014: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class Verse.Def>::.ctor()
		IL_0019: stsfld class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> Verse.LoadedModManager::patchedDefs
		IL_001e: ret
	} // end of method LoadedModManager::.cctor

	// Properties
	.property class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> RunningModsListForReading()
	{
		.get class [System.Collections]System.Collections.Generic.List`1<class Verse.ModContentPack> Verse.LoadedModManager::get_RunningModsListForReading()
	}
	.property class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModContentPack> RunningMods()
	{
		.get class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModContentPack> Verse.LoadedModManager::get_RunningMods()
	}
	.property class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> PatchedDefsForReading()
	{
		.get class [System.Collections]System.Collections.Generic.List`1<class Verse.Def> Verse.LoadedModManager::get_PatchedDefsForReading()
	}
	.property class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.Mod> ModHandles()
	{
		.get class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.Mod> Verse.LoadedModManager::get_ModHandles()
	}

} // end of class Verse.LoadedModManager
