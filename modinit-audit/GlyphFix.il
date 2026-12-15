// IL code: GlyphFix
.class private auto ansi '<Module>'
{
} // end of class <Module>

.class private auto ansi abstract sealed AgentTouchFix.Bootstrap
	extends [System.Runtime]System.Object
{
	.custom instance void ['Assembly-CSharp']Verse.StaticConstructorOnStartup::.ctor() = (
		01 00 00 00
	)
	// Fields
	.field private static literal string SwitchPath = "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconpath"

	// Methods
	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x2050
		// Header size: 12
		// Code size: 274 (0x112)
		.maxstack 5
		.locals init (
			[0] string,
			[1] class [System.Runtime]System.Exception,
			[2] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldc.i4.5
			IL_0001: newarr [System.Runtime]System.String
			IL_0006: dup
			IL_0007: ldc.i4.0
			IL_0008: ldstr "AgentTouchFix "
			IL_000d: stelem.ref
			IL_000e: dup
			IL_000f: ldc.i4.1
			IL_0010: ldtoken AgentTouchFix.Bootstrap
			IL_0015: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_001a: callvirt instance class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Type::get_Assembly()
			IL_001f: callvirt instance class [System.Runtime]System.Reflection.AssemblyName [System.Runtime]System.Reflection.Assembly::GetName()
			IL_0024: callvirt instance class [System.Runtime]System.Version [System.Runtime]System.Reflection.AssemblyName::get_Version()
			IL_0029: dup
			IL_002a: brtrue.s IL_0030

			IL_002c: pop
			IL_002d: ldnull
			IL_002e: br.s IL_0035

			IL_0030: callvirt instance string [System.Runtime]System.Object::ToString()

			IL_0035: stelem.ref
			IL_0036: dup
			IL_0037: ldc.i4.2
			IL_0038: ldstr " bootstrapping (harmony "
			IL_003d: stelem.ref
			IL_003e: dup
			IL_003f: ldc.i4.3
			IL_0040: ldtoken ['0Harmony']HarmonyLib.Harmony
			IL_0045: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_004a: callvirt instance class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Type::get_Assembly()
			IL_004f: callvirt instance class [System.Runtime]System.Reflection.AssemblyName [System.Runtime]System.Reflection.Assembly::GetName()
			IL_0054: callvirt instance class [System.Runtime]System.Version [System.Runtime]System.Reflection.AssemblyName::get_Version()
			IL_0059: dup
			IL_005a: brtrue.s IL_0060

			IL_005c: pop
			IL_005d: ldnull
			IL_005e: br.s IL_0065

			IL_0060: callvirt instance string [System.Runtime]System.Object::ToString()

			IL_0065: stelem.ref
			IL_0066: dup
			IL_0067: ldc.i4.4
			IL_0068: ldstr ")"
			IL_006d: stelem.ref
			IL_006e: call string [System.Runtime]System.String::Concat(string[])
			IL_0073: call void AgentTouchFix.Refl::Info(string)
			IL_0078: ldstr ""
			IL_007d: stloc.0
			.try
			{
				IL_007e: ldstr "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconpath"
				IL_0083: call bool [System.Runtime]System.IO.File::Exists(string)
				IL_0088: brfalse.s IL_00a3

				IL_008a: ldstr "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconpath"
				IL_008f: call string [System.Runtime]System.IO.File::ReadAllText(string)
				IL_0094: dup
				IL_0095: brtrue.s IL_009d

				IL_0097: pop
				IL_0098: ldstr ""

				IL_009d: callvirt instance string [System.Runtime]System.String::Trim()
				IL_00a2: stloc.0

				IL_00a3: leave.s IL_00bd
			} // end .try
			catch [System.Runtime]System.Exception
			{
				IL_00a5: stloc.1
				IL_00a6: ldstr "iconpath switch: "
				IL_00ab: ldloc.1
				IL_00ac: callvirt instance string [System.Runtime]System.Exception::get_Message()
				IL_00b1: call string [System.Runtime]System.String::Concat(string, string)
				IL_00b6: call void AgentTouchFix.Refl::Warn(string)
				IL_00bb: leave.s IL_00bd
			} // end handler

			IL_00bd: ldloc.0
			IL_00be: call void AgentTouchFix.IconFieldFix::Init(string)
			IL_00c3: call void AgentTouchFix.IconFieldFix::Install()
			IL_00c8: call void AgentTouchFix.UvFix::Init()
			IL_00cd: call void AgentTouchFix.ContentFallbackFix::Install()
			IL_00d2: call void AgentTouchFix.CollectionFix::Install()
			IL_00d7: call void AgentTouchFix.IconFallbackFix::Init()
			IL_00dc: call void AgentTouchFix.IconFallbackFix::Install()
			IL_00e1: call void AgentTouchFix.TestSpawn::Install()
			IL_00e6: ldstr "BUILD 2.6.3 iconfallback (uiIcon fallback + CutoutComplexUI material dropped at draw time + miss-only texture extension fallback + collection variant mask filter + def-level icon fallback when the instance texture is unusable + testspawn diagnostic: read-only, after a save loads it logs one `test: thing` line per player pawn (and its primary weapon), creating nothing + member lookup by shape: field-then-property, static-aware, both GetIconFor material overloads, static GenGrid.Standable"
			IL_00eb: call void AgentTouchFix.Refl::Info(string)
			IL_00f0: leave.s IL_0111
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_00f2: stloc.2
			IL_00f3: ldstr "bootstrap failed: "
			IL_00f8: ldloc.2
			IL_00f9: dup
			IL_00fa: brtrue.s IL_0100

			IL_00fc: pop
			IL_00fd: ldnull
			IL_00fe: br.s IL_0105

			IL_0100: callvirt instance string [System.Runtime]System.Object::ToString()

			IL_0105: call string [System.Runtime]System.String::Concat(string, string)
			IL_010a: call void AgentTouchFix.Refl::ErrOnce(string)
			IL_010f: leave.s IL_0111
		} // end handler

		IL_0111: ret
	} // end of method Bootstrap::.cctor

} // end of class AgentTouchFix.Bootstrap

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.CollectionFix
	extends [System.Runtime]System.Object
{
	// Fields
	.field private static literal int32 LogCap = int32(5)
	.field private static int32 _logged
	.field private static int32 _dropped
	.field private static int32 _warned
	.field private static class [System.Runtime]System.Reflection.FieldInfo _subGraphics
	.field private static class [System.Runtime]System.Reflection.FieldInfo _path

	// Methods
	.method assembly hidebysig static 
		void Install () cil managed 
	{
		// Method begins at RVA 0x218c
		// Header size: 12
		// Code size: 268 (0x10c)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.MethodInfo,
			[2] class [System.Runtime]System.Reflection.MethodInfo,
			[3] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldstr "Verse.Graphic_Collection"
			IL_0005: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_000a: stloc.0
			IL_000b: ldloc.0
			IL_000c: ldnull
			IL_000d: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0012: brfalse.s IL_0023

			IL_0014: ldstr "collection: Verse.Graphic_Collection not loaded, mask filter skipped"
			IL_0019: call void AgentTouchFix.Refl::Warn(string)
			IL_001e: leave IL_010b

			IL_0023: ldloc.0
			IL_0024: ldstr "Init"
			IL_0029: ldc.i4.1
			IL_002a: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.Refl::M(class [System.Runtime]System.Type, string, int32)
			IL_002f: stloc.1
			IL_0030: ldloc.1
			IL_0031: ldnull
			IL_0032: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_0037: brfalse.s IL_0048

			IL_0039: ldstr "collection: Graphic_Collection.Init(GraphicRequest) not found, mask filter skipped"
			IL_003e: call void AgentTouchFix.Refl::Warn(string)
			IL_0043: leave IL_010b

			IL_0048: ldloc.0
			IL_0049: ldstr "subGraphics"
			IL_004e: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::Field(class [System.Runtime]System.Type, string)
			IL_0053: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_subGraphics
			IL_0058: ldstr "Verse.Graphic"
			IL_005d: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_0062: dup
			IL_0063: brtrue.s IL_006c

			IL_0065: pop
			IL_0066: ldloc.0
			IL_0067: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()

			IL_006c: ldstr "path"
			IL_0071: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::Field(class [System.Runtime]System.Type, string)
			IL_0076: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_path
			IL_007b: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_subGraphics
			IL_0080: ldnull
			IL_0081: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0086: brtrue.s IL_0095

			IL_0088: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_path
			IL_008d: ldnull
			IL_008e: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0093: brfalse.s IL_00a1

			IL_0095: ldstr "collection: subGraphics/path not reachable by reflection, mask filter skipped"
			IL_009a: call void AgentTouchFix.Refl::Warn(string)
			IL_009f: leave.s IL_010b

			IL_00a1: ldtoken AgentTouchFix.CollectionFix
			IL_00a6: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_00ab: ldstr "AfterInit"
			IL_00b0: ldc.i4.s 40
			IL_00b2: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_00b7: stloc.2
			IL_00b8: ldloc.2
			IL_00b9: ldnull
			IL_00ba: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_00bf: brfalse.s IL_00cd

			IL_00c1: ldstr "collection: postfix method missing, mask filter skipped"
			IL_00c6: call void AgentTouchFix.Refl::Warn(string)
			IL_00cb: leave.s IL_010b

			IL_00cd: ldstr "sleepsheep.waylith.agenttouchfix.collection"
			IL_00d2: newobj instance void ['0Harmony']HarmonyLib.Harmony::.ctor(string)
			IL_00d7: ldloc.1
			IL_00d8: ldnull
			IL_00d9: ldloc.2
			IL_00da: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
			IL_00df: ldnull
			IL_00e0: ldnull
			IL_00e1: call instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
			IL_00e6: pop
			IL_00e7: ldstr "collection: mask filter armed (postfix on Verse.Graphic_Collection.Init)"
			IL_00ec: call void AgentTouchFix.Refl::Info(string)
			IL_00f1: leave.s IL_010b
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_00f3: stloc.3
			IL_00f4: ldstr "collection: install failed: "
			IL_00f9: ldloc.3
			IL_00fa: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_00ff: call string [System.Runtime]System.String::Concat(string, string)
			IL_0104: call void AgentTouchFix.Refl::Warn(string)
			IL_0109: leave.s IL_010b
		} // end handler

		IL_010b: ret
	} // end of method CollectionFix::Install

	.method private hidebysig static 
		void AfterInit (
			object __instance
		) cil managed 
	{
		// Method begins at RVA 0x22b4
		// Header size: 12
		// Code size: 454 (0x1c6)
		.maxstack 5
		.locals init (
			[0] class [System.Runtime]System.Array,
			[1] string[],
			[2] class [System.Collections]System.Collections.Generic.List`1<int32>,
			[3] class [System.Runtime]System.Array,
			[4] int32,
			[5] object,
			[6] int32,
			[7] int32,
			[8] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: brtrue.s IL_0008

			IL_0003: leave IL_01c5

			IL_0008: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_subGraphics
			IL_000d: ldarg.0
			IL_000e: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_0013: isinst [System.Runtime]System.Array
			IL_0018: stloc.0
			IL_0019: ldloc.0
			IL_001a: brfalse.s IL_0025

			IL_001c: ldloc.0
			IL_001d: callvirt instance int32 [System.Runtime]System.Array::get_Length()
			IL_0022: ldc.i4.2
			IL_0023: bge.s IL_002a

			IL_0025: leave IL_01c5

			IL_002a: ldloc.0
			IL_002b: callvirt instance int32 [System.Runtime]System.Array::get_Length()
			IL_0030: newarr [System.Runtime]System.String
			IL_0035: stloc.1
			IL_0036: ldc.i4.0
			IL_0037: stloc.s 4
			IL_0039: br.s IL_006c
			// loop start (head: IL_006c)
				IL_003b: ldloc.0
				IL_003c: ldloc.s 4
				IL_003e: callvirt instance object [System.Runtime]System.Array::GetValue(int32)
				IL_0043: stloc.s 5
				IL_0045: ldloc.1
				IL_0046: ldloc.s 4
				IL_0048: ldloc.s 5
				IL_004a: brfalse.s IL_0064

				IL_004c: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_path
				IL_0051: ldloc.s 5
				IL_0053: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
				IL_0058: castclass [System.Runtime]System.String
				IL_005d: call string AgentTouchFix.CollectionFix::Leaf(string)
				IL_0062: br.s IL_0065

				IL_0064: ldnull

				IL_0065: stelem.ref
				IL_0066: ldloc.s 4
				IL_0068: ldc.i4.1
				IL_0069: add
				IL_006a: stloc.s 4

				IL_006c: ldloc.s 4
				IL_006e: ldloc.0
				IL_006f: callvirt instance int32 [System.Runtime]System.Array::get_Length()
				IL_0074: blt.s IL_003b
			// end loop

			IL_0076: ldloc.1
			IL_0077: call class [System.Collections]System.Collections.Generic.List`1<int32> AgentTouchFix.CollectionVariants::Survivors(class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string>)
			IL_007c: stloc.2
			IL_007d: ldloc.2
			IL_007e: brtrue.s IL_00b2

			IL_0080: ldsflda int32 AgentTouchFix.CollectionFix::_logged
			IL_0085: call int32 [System.Threading]System.Threading.Interlocked::Increment(int32&)
			IL_008a: ldc.i4.5
			IL_008b: bgt.s IL_00ad

			IL_008d: ldstr "collection: variant shape unexpected, left untouched (n="
			IL_0092: ldloc.1
			IL_0093: ldlen
			IL_0094: conv.i4
			IL_0095: stloc.s 6
			IL_0097: ldloca.s 6
			IL_0099: call instance string [System.Runtime]System.Int32::ToString()
			IL_009e: ldstr ")"
			IL_00a3: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_00a8: call void AgentTouchFix.Refl::Info(string)

			IL_00ad: leave IL_01c5

			IL_00b2: ldloc.2
			IL_00b3: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
			IL_00b8: ldloc.1
			IL_00b9: ldlen
			IL_00ba: conv.i4
			IL_00bb: bne.un.s IL_00c2

			IL_00bd: leave IL_01c5

			IL_00c2: ldloc.0
			IL_00c3: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_00c8: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::GetElementType()
			IL_00cd: ldloc.2
			IL_00ce: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
			IL_00d3: call class [System.Runtime]System.Array [System.Runtime]System.Array::CreateInstance(class [System.Runtime]System.Type, int32)
			IL_00d8: stloc.3
			IL_00d9: ldc.i4.0
			IL_00da: stloc.s 7
			IL_00dc: br.s IL_00fa
			// loop start (head: IL_00fa)
				IL_00de: ldloc.3
				IL_00df: ldloc.0
				IL_00e0: ldloc.2
				IL_00e1: ldloc.s 7
				IL_00e3: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Item(int32)
				IL_00e8: callvirt instance object [System.Runtime]System.Array::GetValue(int32)
				IL_00ed: ldloc.s 7
				IL_00ef: callvirt instance void [System.Runtime]System.Array::SetValue(object, int32)
				IL_00f4: ldloc.s 7
				IL_00f6: ldc.i4.1
				IL_00f7: add
				IL_00f8: stloc.s 7

				IL_00fa: ldloc.s 7
				IL_00fc: ldloc.2
				IL_00fd: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
				IL_0102: blt.s IL_00de
			// end loop

			IL_0104: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_subGraphics
			IL_0109: ldarg.0
			IL_010a: ldloc.3
			IL_010b: callvirt instance void [System.Runtime]System.Reflection.FieldInfo::SetValue(object, object)
			IL_0110: ldsflda int32 AgentTouchFix.CollectionFix::_dropped
			IL_0115: call int32 [System.Threading]System.Threading.Interlocked::Increment(int32&)
			IL_011a: ldc.i4.5
			IL_011b: bgt.s IL_019c

			IL_011d: ldc.i4.8
			IL_011e: newarr [System.Runtime]System.String
			IL_0123: dup
			IL_0124: ldc.i4.0
			IL_0125: ldstr "collection: dropped "
			IL_012a: stelem.ref
			IL_012b: dup
			IL_012c: ldc.i4.1
			IL_012d: ldloc.1
			IL_012e: ldlen
			IL_012f: conv.i4
			IL_0130: ldloc.2
			IL_0131: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
			IL_0136: sub
			IL_0137: stloc.s 6
			IL_0139: ldloca.s 6
			IL_013b: call instance string [System.Runtime]System.Int32::ToString()
			IL_0140: stelem.ref
			IL_0141: dup
			IL_0142: ldc.i4.2
			IL_0143: ldstr " mask variant(s) at '"
			IL_0148: stelem.ref
			IL_0149: dup
			IL_014a: ldc.i4.3
			IL_014b: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.CollectionFix::_path
			IL_0150: ldarg.0
			IL_0151: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_0156: castclass [System.Runtime]System.String
			IL_015b: call string AgentTouchFix.CollectionFix::Leaf(string)
			IL_0160: stelem.ref
			IL_0161: dup
			IL_0162: ldc.i4.4
			IL_0163: ldstr "', "
			IL_0168: stelem.ref
			IL_0169: dup
			IL_016a: ldc.i4.5
			IL_016b: ldloc.1
			IL_016c: ldlen
			IL_016d: conv.i4
			IL_016e: stloc.s 6
			IL_0170: ldloca.s 6
			IL_0172: call instance string [System.Runtime]System.Int32::ToString()
			IL_0177: stelem.ref
			IL_0178: dup
			IL_0179: ldc.i4.6
			IL_017a: ldstr " -> "
			IL_017f: stelem.ref
			IL_0180: dup
			IL_0181: ldc.i4.7
			IL_0182: ldloc.2
			IL_0183: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
			IL_0188: stloc.s 6
			IL_018a: ldloca.s 6
			IL_018c: call instance string [System.Runtime]System.Int32::ToString()
			IL_0191: stelem.ref
			IL_0192: call string [System.Runtime]System.String::Concat(string[])
			IL_0197: call void AgentTouchFix.Refl::Info(string)

			IL_019c: leave.s IL_01c5
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_019e: stloc.s 8
			IL_01a0: ldsflda int32 AgentTouchFix.CollectionFix::_warned
			IL_01a5: ldc.i4.1
			IL_01a6: call int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&, int32)
			IL_01ab: brtrue.s IL_01c3

			IL_01ad: ldstr "collection: "
			IL_01b2: ldloc.s 8
			IL_01b4: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_01b9: call string [System.Runtime]System.String::Concat(string, string)
			IL_01be: call void AgentTouchFix.Refl::Warn(string)

			IL_01c3: leave.s IL_01c5
		} // end handler

		IL_01c5: ret
	} // end of method CollectionFix::AfterInit

	.method private hidebysig static 
		string Leaf (
			string path
		) cil managed 
	{
		// Method begins at RVA 0x24a4
		// Header size: 12
		// Code size: 49 (0x31)
		.maxstack 5
		.locals init (
			[0] int32
		)

		IL_0000: ldarg.0
		IL_0001: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0006: brfalse.s IL_000a

		IL_0008: ldnull
		IL_0009: ret

		IL_000a: ldarg.0
		IL_000b: ldc.i4.2
		IL_000c: newarr [System.Runtime]System.Char
		IL_0011: dup
		IL_0012: ldc.i4.0
		IL_0013: ldc.i4.s 47
		IL_0015: stelem.i2
		IL_0016: dup
		IL_0017: ldc.i4.1
		IL_0018: ldc.i4.s 92
		IL_001a: stelem.i2
		IL_001b: callvirt instance int32 [System.Runtime]System.String::LastIndexOfAny(char[])
		IL_0020: stloc.0
		IL_0021: ldloc.0
		IL_0022: ldc.i4.0
		IL_0023: blt.s IL_002f

		IL_0025: ldarg.0
		IL_0026: ldloc.0
		IL_0027: ldc.i4.1
		IL_0028: add
		IL_0029: callvirt instance string [System.Runtime]System.String::Substring(int32)
		IL_002e: ret

		IL_002f: ldarg.0
		IL_0030: ret
	} // end of method CollectionFix::Leaf

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.FieldInfo Field (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x24e4
		// Header size: 12
		// Code size: 42 (0x2a)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Reflection.FieldInfo
		)

		IL_0000: br.s IL_001f
		// loop start (head: IL_001f)
			IL_0002: ldarg.0
			IL_0003: ldarg.1
			IL_0004: ldc.i4.s 52
			IL_0006: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_000b: stloc.0
			IL_000c: ldloc.0
			IL_000d: ldnull
			IL_000e: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0013: brfalse.s IL_0017

			IL_0015: ldloc.0
			IL_0016: ret

			IL_0017: ldarg.0
			IL_0018: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_001d: starg.s t

			IL_001f: ldarg.0
			IL_0020: ldnull
			IL_0021: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0026: brtrue.s IL_0002
		// end loop

		IL_0028: ldnull
		IL_0029: ret
	} // end of method CollectionFix::Field

} // end of class AgentTouchFix.CollectionFix

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.CollectionVariants
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal string ShapeLog = "collection: variant shape unexpected, left untouched (n="

	// Methods
	.method assembly hidebysig static 
		class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string> Filter (
			class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string> names
		) cil managed 
	{
		// Method begins at RVA 0x251a
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string> AgentTouchFix.CollectionVariants::Filter(class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string>, class [System.Runtime]System.Action`1<string>)
		IL_0007: ret
	} // end of method CollectionVariants::Filter

	.method assembly hidebysig static 
		class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string> Filter (
			class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string> names,
			class [System.Runtime]System.Action`1<string> log
		) cil managed 
	{
		// Method begins at RVA 0x2524
		// Header size: 12
		// Code size: 117 (0x75)
		.maxstack 4
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<int32>,
			[1] class [System.Collections]System.Collections.Generic.List`1<string>,
			[2] int32,
			[3] int32
		)

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_000b

		IL_0003: ldarg.0
		IL_0004: callvirt instance int32 class [System.Runtime]System.Collections.Generic.IReadOnlyCollection`1<string>::get_Count()
		IL_0009: brtrue.s IL_0011

		IL_000b: call !!0[] [System.Runtime]System.Array::Empty<string>()
		IL_0010: ret

		IL_0011: ldarg.0
		IL_0012: call class [System.Collections]System.Collections.Generic.List`1<int32> AgentTouchFix.CollectionVariants::Survivors(class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string>)
		IL_0017: stloc.0
		IL_0018: ldloc.0
		IL_0019: brtrue.s IL_0043

		IL_001b: ldarg.1
		IL_001c: brfalse.s IL_0041

		IL_001e: ldarg.1
		IL_001f: ldstr "collection: variant shape unexpected, left untouched (n="
		IL_0024: ldarg.0
		IL_0025: callvirt instance int32 class [System.Runtime]System.Collections.Generic.IReadOnlyCollection`1<string>::get_Count()
		IL_002a: stloc.2
		IL_002b: ldloca.s 2
		IL_002d: call instance string [System.Runtime]System.Int32::ToString()
		IL_0032: ldstr ")"
		IL_0037: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_003c: callvirt instance void class [System.Runtime]System.Action`1<string>::Invoke(!0)

		IL_0041: ldarg.0
		IL_0042: ret

		IL_0043: ldloc.0
		IL_0044: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
		IL_0049: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor(int32)
		IL_004e: stloc.1
		IL_004f: ldc.i4.0
		IL_0050: stloc.3
		IL_0051: br.s IL_006a
		// loop start (head: IL_006a)
			IL_0053: ldloc.1
			IL_0054: ldarg.0
			IL_0055: ldloc.0
			IL_0056: ldloc.3
			IL_0057: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Item(int32)
			IL_005c: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string>::get_Item(int32)
			IL_0061: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
			IL_0066: ldloc.3
			IL_0067: ldc.i4.1
			IL_0068: add
			IL_0069: stloc.3

			IL_006a: ldloc.3
			IL_006b: ldloc.0
			IL_006c: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
			IL_0071: blt.s IL_0053
		// end loop

		IL_0073: ldloc.1
		IL_0074: ret
	} // end of method CollectionVariants::Filter

	.method assembly hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<int32> Survivors (
			class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string> names
		) cil managed 
	{
		// Method begins at RVA 0x25a8
		// Header size: 12
		// Code size: 320 (0x140)
		.maxstack 3
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<int32>>,
			[1] class [System.Collections]System.Collections.Generic.List`1<string>,
			[2] class [System.Collections]System.Collections.Generic.List`1<int32>,
			[3] int32,
			[4] string,
			[5] class [System.Collections]System.Collections.Generic.List`1<int32>,
			[6] int32,
			[7] class [System.Collections]System.Collections.Generic.List`1<int32>,
			[8] int32,
			[9] int32
		)

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_000b

		IL_0003: ldarg.0
		IL_0004: callvirt instance int32 class [System.Runtime]System.Collections.Generic.IReadOnlyCollection`1<string>::get_Count()
		IL_0009: brtrue.s IL_0011

		IL_000b: newobj instance void class [System.Collections]System.Collections.Generic.List`1<int32>::.ctor()
		IL_0010: ret

		IL_0011: call class [System.Runtime]System.StringComparer [System.Runtime]System.StringComparer::get_Ordinal()
		IL_0016: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<int32>>::.ctor(class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<!0>)
		IL_001b: stloc.0
		IL_001c: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
		IL_0021: stloc.1
		IL_0022: ldc.i4.0
		IL_0023: stloc.3
		IL_0024: br.s IL_006c
		// loop start (head: IL_006c)
			IL_0026: ldarg.0
			IL_0027: ldloc.3
			IL_0028: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string>::get_Item(int32)
			IL_002d: call string AgentTouchFix.MaskName::VariantKey(string)
			IL_0032: stloc.s 4
			IL_0034: ldloc.s 4
			IL_0036: brtrue.s IL_003a

			IL_0038: ldnull
			IL_0039: ret

			IL_003a: ldloc.0
			IL_003b: ldloc.s 4
			IL_003d: ldloca.s 5
			IL_003f: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<int32>>::TryGetValue(!0, !1&)
			IL_0044: brtrue.s IL_0060

			IL_0046: ldc.i4.2
			IL_0047: newobj instance void class [System.Collections]System.Collections.Generic.List`1<int32>::.ctor(int32)
			IL_004c: stloc.s 5
			IL_004e: ldloc.0
			IL_004f: ldloc.s 4
			IL_0051: ldloc.s 5
			IL_0053: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<int32>>::set_Item(!0, !1)
			IL_0058: ldloc.1
			IL_0059: ldloc.s 4
			IL_005b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

			IL_0060: ldloc.s 5
			IL_0062: ldloc.3
			IL_0063: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<int32>::Add(!0)
			IL_0068: ldloc.3
			IL_0069: ldc.i4.1
			IL_006a: add
			IL_006b: stloc.3

			IL_006c: ldloc.3
			IL_006d: ldarg.0
			IL_006e: callvirt instance int32 class [System.Runtime]System.Collections.Generic.IReadOnlyCollection`1<string>::get_Count()
			IL_0073: blt.s IL_0026
		// end loop

		IL_0075: ldarg.0
		IL_0076: callvirt instance int32 class [System.Runtime]System.Collections.Generic.IReadOnlyCollection`1<string>::get_Count()
		IL_007b: ldc.i4.2
		IL_007c: div
		IL_007d: newobj instance void class [System.Collections]System.Collections.Generic.List`1<int32>::.ctor(int32)
		IL_0082: stloc.2
		IL_0083: ldc.i4.0
		IL_0084: stloc.s 6
		IL_0086: br IL_0119
		// loop start (head: IL_0119)
			IL_008b: ldloc.0
			IL_008c: ldloc.1
			IL_008d: ldloc.s 6
			IL_008f: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
			IL_0094: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Collections]System.Collections.Generic.List`1<int32>>::get_Item(!0)
			IL_0099: stloc.s 7
			IL_009b: ldloc.s 7
			IL_009d: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
			IL_00a2: ldc.i4.2
			IL_00a3: beq.s IL_00a7

			IL_00a5: ldnull
			IL_00a6: ret

			IL_00a7: ldc.i4.m1
			IL_00a8: stloc.s 8
			IL_00aa: ldc.i4.0
			IL_00ab: stloc.s 9
			IL_00ad: br.s IL_00dd
			// loop start (head: IL_00dd)
				IL_00af: ldarg.0
				IL_00b0: ldloc.s 7
				IL_00b2: ldloc.s 9
				IL_00b4: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Item(int32)
				IL_00b9: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IReadOnlyList`1<string>::get_Item(int32)
				IL_00be: call bool AgentTouchFix.MaskName::IsVariantMask(string)
				IL_00c3: brfalse.s IL_00d7

				IL_00c5: ldloc.s 8
				IL_00c7: ldc.i4.0
				IL_00c8: blt.s IL_00cc

				IL_00ca: ldnull
				IL_00cb: ret

				IL_00cc: ldloc.s 7
				IL_00ce: ldloc.s 9
				IL_00d0: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Item(int32)
				IL_00d5: stloc.s 8

				IL_00d7: ldloc.s 9
				IL_00d9: ldc.i4.1
				IL_00da: add
				IL_00db: stloc.s 9

				IL_00dd: ldloc.s 9
				IL_00df: ldloc.s 7
				IL_00e1: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
				IL_00e6: blt.s IL_00af
			// end loop

			IL_00e8: ldloc.s 8
			IL_00ea: ldc.i4.0
			IL_00eb: bge.s IL_00ef

			IL_00ed: ldnull
			IL_00ee: ret

			IL_00ef: ldloc.2
			IL_00f0: ldloc.s 7
			IL_00f2: ldc.i4.0
			IL_00f3: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Item(int32)
			IL_00f8: ldloc.s 8
			IL_00fa: beq.s IL_0106

			IL_00fc: ldloc.s 7
			IL_00fe: ldc.i4.0
			IL_00ff: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Item(int32)
			IL_0104: br.s IL_010e

			IL_0106: ldloc.s 7
			IL_0108: ldc.i4.1
			IL_0109: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Item(int32)

			IL_010e: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<int32>::Add(!0)
			IL_0113: ldloc.s 6
			IL_0115: ldc.i4.1
			IL_0116: add
			IL_0117: stloc.s 6

			IL_0119: ldloc.s 6
			IL_011b: ldloc.1
			IL_011c: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
			IL_0121: blt IL_008b
		// end loop

		IL_0126: ldloc.2
		IL_0127: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<int32>::get_Count()
		IL_012c: ldc.i4.2
		IL_012d: mul
		IL_012e: ldarg.0
		IL_012f: callvirt instance int32 class [System.Runtime]System.Collections.Generic.IReadOnlyCollection`1<string>::get_Count()
		IL_0134: beq.s IL_0138

		IL_0136: ldnull
		IL_0137: ret

		IL_0138: ldloc.2
		IL_0139: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<int32>::Sort()
		IL_013e: ldloc.2
		IL_013f: ret
	} // end of method CollectionVariants::Survivors

} // end of class AgentTouchFix.CollectionVariants

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.ContentFallbackFix
	extends [System.Runtime]System.Object
{
	// Nested Types
	.class nested private auto ansi abstract sealed beforefieldinit '<>O'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public static class [System.Runtime]System.Func`2<string, object> '<0>__TryFinder'

	} // end of class <>O

	.class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass12_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public object 'instance'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x6c64
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method '<>c__DisplayClass12_0'::.ctor

		.method assembly hidebysig 
			instance object '<Fallback>b__0' (
				string p
			) cil managed 
		{
			// Method begins at RVA 0x6c6c
			// Header size: 1
			// Code size: 13 (0xd)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld object AgentTouchFix.ContentFallbackFix/'<>c__DisplayClass12_0'::'instance'
			IL_0006: ldarg.1
			IL_0007: call object AgentTouchFix.ContentFallbackFix::TryHolder(object, string)
			IL_000c: ret
		} // end of method '<>c__DisplayClass12_0'::'<Fallback>b__0'

	} // end of class <>c__DisplayClass12_0


	// Fields
	.field private static literal int32 LogCap = int32(5)
	.field private static int32 _logged
	.field private static int32 _hits
	.field private static int32 _warned
	.field private static class [System.Runtime]System.Reflection.MethodInfo _finderGet
	.field private static class [System.Runtime]System.Reflection.MethodInfo _holderGet
	.field private static bool _busy
	.custom instance void [System.Runtime]System.ThreadStaticAttribute::.ctor() = (
		01 00 00 00
	)

	// Methods
	.method assembly hidebysig static 
		void Install () cil managed 
	{
		// Method begins at RVA 0x26f4
		// Header size: 12
		// Code size: 328 (0x148)
		.maxstack 7
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		IL_0000: ldstr "UnityEngine.Texture2D"
		IL_0005: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_000a: dup
		IL_000b: brtrue.s IL_0018

		IL_000d: pop
		IL_000e: ldstr "Waylith.Rendering.Texture2D"
		IL_0013: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)

		IL_0018: stloc.0
		IL_0019: ldloc.0
		IL_001a: ldnull
		IL_001b: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0020: brfalse.s IL_002d

		IL_0022: ldstr "contentfix: no Texture2D type to close ContentFinder`1 with"
		IL_0027: call void AgentTouchFix.Refl::Warn(string)
		IL_002c: ret

		IL_002d: ldloc.0
		IL_002e: ldstr "Verse.ContentFinder`1"
		IL_0033: ldstr "Get"
		IL_0038: ldc.i4.2
		IL_0039: newarr [System.Runtime]System.Type
		IL_003e: dup
		IL_003f: ldc.i4.0
		IL_0040: ldtoken [System.Runtime]System.String
		IL_0045: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_004a: stelem.ref
		IL_004b: dup
		IL_004c: ldc.i4.1
		IL_004d: ldtoken [System.Runtime]System.Boolean
		IL_0052: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0057: stelem.ref
		IL_0058: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::Closed(class [System.Runtime]System.Type, string, string, class [System.Runtime]System.Type[])
		IL_005d: stsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_finderGet
		IL_0062: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_finderGet
		IL_0067: ldnull
		IL_0068: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_006d: brfalse.s IL_008b

		IL_006f: ldstr "contentfix: ContentFinder<"
		IL_0074: ldloc.0
		IL_0075: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_007a: ldstr ">.Get(string, bool) not found"
		IL_007f: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0084: call void AgentTouchFix.Refl::Warn(string)
		IL_0089: br.s IL_00af

		IL_008b: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_finderGet
		IL_0090: ldstr "OnFinderMiss"
		IL_0095: ldstr "contentfix: postfix on ContentFinder<"
		IL_009a: ldloc.0
		IL_009b: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_00a0: ldstr ">.Get(string, bool)"
		IL_00a5: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_00aa: call void AgentTouchFix.ContentFallbackFix::Patch(class [System.Runtime]System.Reflection.MethodInfo, string, string)

		IL_00af: ldloc.0
		IL_00b0: ldstr "Verse.ModContentHolder`1"
		IL_00b5: ldstr "Get"
		IL_00ba: ldc.i4.1
		IL_00bb: newarr [System.Runtime]System.Type
		IL_00c0: dup
		IL_00c1: ldc.i4.0
		IL_00c2: ldtoken [System.Runtime]System.String
		IL_00c7: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_00cc: stelem.ref
		IL_00cd: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::Closed(class [System.Runtime]System.Type, string, string, class [System.Runtime]System.Type[])
		IL_00d2: stsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_holderGet
		IL_00d7: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_holderGet
		IL_00dc: ldnull
		IL_00dd: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_00e2: brfalse.s IL_0100

		IL_00e4: ldstr "contentfix: ModContentHolder<"
		IL_00e9: ldloc.0
		IL_00ea: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_00ef: ldstr ">.Get(string) not found"
		IL_00f4: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_00f9: call void AgentTouchFix.Refl::Warn(string)
		IL_00fe: br.s IL_0124

		IL_0100: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_holderGet
		IL_0105: ldstr "OnHolderMiss"
		IL_010a: ldstr "contentfix: postfix on ModContentHolder<"
		IL_010f: ldloc.0
		IL_0110: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_0115: ldstr ">.Get(string)"
		IL_011a: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_011f: call void AgentTouchFix.ContentFallbackFix::Patch(class [System.Runtime]System.Reflection.MethodInfo, string, string)

		IL_0124: ldstr "contentfix: miss-only extension fallback armed ("
		IL_0129: ldstr " "
		IL_012e: ldsfld string[] AgentTouchFix.ExtensionFallback::Extensions
		IL_0133: call string [System.Runtime]System.String::Join(string, string[])
		IL_0138: ldstr ")"
		IL_013d: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0142: call void AgentTouchFix.Refl::Info(string)
		IL_0147: ret
	} // end of method ContentFallbackFix::Install

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.MethodInfo Closed (
			class [System.Runtime]System.Type tex,
			string generic,
			string 'method',
			class [System.Runtime]System.Type[] signature
		) cil managed 
	{
		// Method begins at RVA 0x2848
		// Header size: 12
		// Code size: 131 (0x83)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.MethodInfo,
			[2] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldarg.1
			IL_0001: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_0006: stloc.0
			IL_0007: ldloc.0
			IL_0008: ldnull
			IL_0009: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_000e: brfalse.s IL_0014

			IL_0010: ldnull
			IL_0011: stloc.1
			IL_0012: leave.s IL_0081

			IL_0014: ldloc.0
			IL_0015: ldc.i4.1
			IL_0016: newarr [System.Runtime]System.Type
			IL_001b: dup
			IL_001c: ldc.i4.0
			IL_001d: ldarg.0
			IL_001e: stelem.ref
			IL_001f: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::MakeGenericType(class [System.Runtime]System.Type[])
			IL_0024: ldarg.2
			IL_0025: ldc.i4.s 60
			IL_0027: ldnull
			IL_0028: ldarg.3
			IL_0029: ldnull
			IL_002a: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags, class [System.Runtime]System.Reflection.Binder, class [System.Runtime]System.Type[], valuetype [System.Runtime]System.Reflection.ParameterModifier[])
			IL_002f: stloc.1
			IL_0030: leave.s IL_0081
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0032: stloc.2
			IL_0033: ldc.i4.8
			IL_0034: newarr [System.Runtime]System.String
			IL_0039: dup
			IL_003a: ldc.i4.0
			IL_003b: ldstr "contentfix: "
			IL_0040: stelem.ref
			IL_0041: dup
			IL_0042: ldc.i4.1
			IL_0043: ldarg.1
			IL_0044: stelem.ref
			IL_0045: dup
			IL_0046: ldc.i4.2
			IL_0047: ldstr "["
			IL_004c: stelem.ref
			IL_004d: dup
			IL_004e: ldc.i4.3
			IL_004f: ldarg.0
			IL_0050: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0055: stelem.ref
			IL_0056: dup
			IL_0057: ldc.i4.4
			IL_0058: ldstr "]."
			IL_005d: stelem.ref
			IL_005e: dup
			IL_005f: ldc.i4.5
			IL_0060: ldarg.2
			IL_0061: stelem.ref
			IL_0062: dup
			IL_0063: ldc.i4.6
			IL_0064: ldstr ": "
			IL_0069: stelem.ref
			IL_006a: dup
			IL_006b: ldc.i4.7
			IL_006c: ldloc.2
			IL_006d: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0072: stelem.ref
			IL_0073: call string [System.Runtime]System.String::Concat(string[])
			IL_0078: call void AgentTouchFix.Refl::Warn(string)
			IL_007d: ldnull
			IL_007e: stloc.1
			IL_007f: leave.s IL_0081
		} // end handler

		IL_0081: ldloc.1
		IL_0082: ret
	} // end of method ContentFallbackFix::Closed

	.method private hidebysig static 
		void Patch (
			class [System.Runtime]System.Reflection.MethodInfo target,
			string postfixName,
			string what
		) cil managed 
	{
		// Method begins at RVA 0x28e8
		// Header size: 12
		// Code size: 89 (0x59)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Reflection.MethodInfo,
			[1] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldtoken AgentTouchFix.ContentFallbackFix
			IL_0005: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_000a: ldarg.1
			IL_000b: ldc.i4.s 40
			IL_000d: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0012: stloc.0
			IL_0013: ldstr "sleepsheep.waylith.agenttouchfix.contentfix"
			IL_0018: newobj instance void ['0Harmony']HarmonyLib.Harmony::.ctor(string)
			IL_001d: ldarg.0
			IL_001e: ldnull
			IL_001f: ldloc.0
			IL_0020: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
			IL_0025: ldnull
			IL_0026: ldnull
			IL_0027: call instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
			IL_002c: pop
			IL_002d: ldarg.2
			IL_002e: call void AgentTouchFix.Refl::Info(string)
			IL_0033: leave.s IL_0058
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0035: stloc.1
			IL_0036: ldstr "contentfix: patch failed on "
			IL_003b: ldarg.0
			IL_003c: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0041: ldstr ": "
			IL_0046: ldloc.1
			IL_0047: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_004c: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_0051: call void AgentTouchFix.Refl::Warn(string)
			IL_0056: leave.s IL_0058
		} // end handler

		IL_0058: ret
	} // end of method ContentFallbackFix::Patch

	.method private hidebysig static 
		void OnFinderMiss (
			string itemPath,
			object& __result
		) cil managed 
	{
		// Method begins at RVA 0x2960
		// Header size: 1
		// Code size: 21 (0x15)
		.maxstack 8

		IL_0000: ldarg.1
		IL_0001: ldind.ref
		IL_0002: brtrue.s IL_000b

		IL_0004: ldsfld bool AgentTouchFix.ContentFallbackFix::_busy
		IL_0009: brfalse.s IL_000c

		IL_000b: ret

		IL_000c: ldarg.0
		IL_000d: ldnull
		IL_000e: ldarg.1
		IL_000f: call void AgentTouchFix.ContentFallbackFix::Fallback(string, object, object&)
		IL_0014: ret
	} // end of method ContentFallbackFix::OnFinderMiss

	.method private hidebysig static 
		void OnHolderMiss (
			object __instance,
			string path,
			object& __result
		) cil managed 
	{
		// Method begins at RVA 0x2976
		// Header size: 1
		// Code size: 24 (0x18)
		.maxstack 8

		IL_0000: ldarg.2
		IL_0001: ldind.ref
		IL_0002: brtrue.s IL_000e

		IL_0004: ldsfld bool AgentTouchFix.ContentFallbackFix::_busy
		IL_0009: brtrue.s IL_000e

		IL_000b: ldarg.0
		IL_000c: brtrue.s IL_000f

		IL_000e: ret

		IL_000f: ldarg.1
		IL_0010: ldarg.0
		IL_0011: ldarg.2
		IL_0012: call void AgentTouchFix.ContentFallbackFix::Fallback(string, object, object&)
		IL_0017: ret
	} // end of method ContentFallbackFix::OnHolderMiss

	.method private hidebysig static 
		void Fallback (
			string path,
			object 'instance',
			object& result
		) cil managed 
	{
		// Method begins at RVA 0x2990
		// Header size: 12
		// Code size: 215 (0xd7)
		.maxstack 4
		.locals init (
			[0] class AgentTouchFix.ContentFallbackFix/'<>c__DisplayClass12_0',
			[1] class [System.Runtime]System.Func`2<string, object>,
			[2] string,
			[3] int32,
			[4] object,
			[5] class [System.Runtime]System.Exception
		)

		IL_0000: newobj instance void AgentTouchFix.ContentFallbackFix/'<>c__DisplayClass12_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldarg.1
		IL_0008: stfld object AgentTouchFix.ContentFallbackFix/'<>c__DisplayClass12_0'::'instance'
		.try
		{
			IL_000d: ldloc.0
			IL_000e: ldfld object AgentTouchFix.ContentFallbackFix/'<>c__DisplayClass12_0'::'instance'
			IL_0013: brfalse.s IL_0023

			IL_0015: ldloc.0
			IL_0016: ldftn instance object AgentTouchFix.ContentFallbackFix/'<>c__DisplayClass12_0'::'<Fallback>b__0'(string)
			IL_001c: newobj instance void class [System.Runtime]System.Func`2<string, object>::.ctor(object, native int)
			IL_0021: br.s IL_003e

			IL_0023: ldsfld class [System.Runtime]System.Func`2<string, object> AgentTouchFix.ContentFallbackFix/'<>O'::'<0>__TryFinder'
			IL_0028: dup
			IL_0029: brtrue.s IL_003e

			IL_002b: pop
			IL_002c: ldnull
			IL_002d: ldftn object AgentTouchFix.ContentFallbackFix::TryFinder(string)
			IL_0033: newobj instance void class [System.Runtime]System.Func`2<string, object>::.ctor(object, native int)
			IL_0038: dup
			IL_0039: stsfld class [System.Runtime]System.Func`2<string, object> AgentTouchFix.ContentFallbackFix/'<>O'::'<0>__TryFinder'

			IL_003e: stloc.1
			IL_003f: ldc.i4.1
			IL_0040: stsfld bool AgentTouchFix.ContentFallbackFix::_busy
			.try
			{
				IL_0045: ldarg.0
				IL_0046: ldloc.1
				IL_0047: ldloca.s 2
				IL_0049: ldloca.s 3
				IL_004b: call !!0 AgentTouchFix.ExtensionFallback::FirstHit<object>(string, class [System.Runtime]System.Func`2<string, !!0>, string&, int32&)
				IL_0050: stloc.s 4
				IL_0052: leave.s IL_005b
			} // end .try
			finally
			{
				IL_0054: ldc.i4.0
				IL_0055: stsfld bool AgentTouchFix.ContentFallbackFix::_busy
				IL_005a: endfinally
			} // end handler

			IL_005b: ldloc.s 4
			IL_005d: brtrue.s IL_0061

			IL_005f: leave.s IL_00d6

			IL_0061: ldarg.2
			IL_0062: ldloc.s 4
			IL_0064: stind.ref
			IL_0065: ldsflda int32 AgentTouchFix.ContentFallbackFix::_hits
			IL_006a: call int32 [System.Threading]System.Threading.Interlocked::Increment(int32&)
			IL_006f: pop
			IL_0070: ldsflda int32 AgentTouchFix.ContentFallbackFix::_logged
			IL_0075: call int32 [System.Threading]System.Threading.Interlocked::Increment(int32&)
			IL_007a: ldc.i4.5
			IL_007b: bgt.s IL_00ad

			IL_007d: ldc.i4.5
			IL_007e: newarr [System.Runtime]System.String
			IL_0083: dup
			IL_0084: ldc.i4.0
			IL_0085: ldstr "content: extension fallback '"
			IL_008a: stelem.ref
			IL_008b: dup
			IL_008c: ldc.i4.1
			IL_008d: ldarg.0
			IL_008e: stelem.ref
			IL_008f: dup
			IL_0090: ldc.i4.2
			IL_0091: ldstr "' -> '"
			IL_0096: stelem.ref
			IL_0097: dup
			IL_0098: ldc.i4.3
			IL_0099: ldloc.2
			IL_009a: stelem.ref
			IL_009b: dup
			IL_009c: ldc.i4.4
			IL_009d: ldstr "'"
			IL_00a2: stelem.ref
			IL_00a3: call string [System.Runtime]System.String::Concat(string[])
			IL_00a8: call void AgentTouchFix.Refl::Info(string)

			IL_00ad: leave.s IL_00d6
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_00af: stloc.s 5
			IL_00b1: ldsflda int32 AgentTouchFix.ContentFallbackFix::_warned
			IL_00b6: ldc.i4.1
			IL_00b7: call int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&, int32)
			IL_00bc: brtrue.s IL_00d4

			IL_00be: ldstr "contentfix: "
			IL_00c3: ldloc.s 5
			IL_00c5: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_00ca: call string [System.Runtime]System.String::Concat(string, string)
			IL_00cf: call void AgentTouchFix.Refl::Warn(string)

			IL_00d4: leave.s IL_00d6
		} // end handler

		IL_00d6: ret
	} // end of method ContentFallbackFix::Fallback

	.method private hidebysig static 
		object TryFinder (
			string path
		) cil managed 
	{
		// Method begins at RVA 0x2a90
		// Header size: 12
		// Code size: 56 (0x38)
		.maxstack 6
		.locals init (
			[0] object
		)

		.try
		{
			IL_0000: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_finderGet
			IL_0005: ldnull
			IL_0006: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_000b: brtrue.s IL_002d

			IL_000d: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_finderGet
			IL_0012: ldnull
			IL_0013: ldc.i4.2
			IL_0014: newarr [System.Runtime]System.Object
			IL_0019: dup
			IL_001a: ldc.i4.0
			IL_001b: ldarg.0
			IL_001c: stelem.ref
			IL_001d: dup
			IL_001e: ldc.i4.1
			IL_001f: ldc.i4.0
			IL_0020: box [System.Runtime]System.Boolean
			IL_0025: stelem.ref
			IL_0026: callvirt instance object [System.Runtime]System.Reflection.MethodBase::Invoke(object, object[])
			IL_002b: br.s IL_002e

			IL_002d: ldnull

			IL_002e: stloc.0
			IL_002f: leave.s IL_0036
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0031: pop
			IL_0032: ldnull
			IL_0033: stloc.0
			IL_0034: leave.s IL_0036
		} // end handler

		IL_0036: ldloc.0
		IL_0037: ret
	} // end of method ContentFallbackFix::TryFinder

	.method private hidebysig static 
		object TryHolder (
			object 'instance',
			string path
		) cil managed 
	{
		// Method begins at RVA 0x2ae4
		// Header size: 12
		// Code size: 47 (0x2f)
		.maxstack 6
		.locals init (
			[0] object
		)

		.try
		{
			IL_0000: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_holderGet
			IL_0005: ldnull
			IL_0006: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_000b: brtrue.s IL_0024

			IL_000d: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.ContentFallbackFix::_holderGet
			IL_0012: ldarg.0
			IL_0013: ldc.i4.1
			IL_0014: newarr [System.Runtime]System.Object
			IL_0019: dup
			IL_001a: ldc.i4.0
			IL_001b: ldarg.1
			IL_001c: stelem.ref
			IL_001d: callvirt instance object [System.Runtime]System.Reflection.MethodBase::Invoke(object, object[])
			IL_0022: br.s IL_0025

			IL_0024: ldnull

			IL_0025: stloc.0
			IL_0026: leave.s IL_002d
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0028: pop
			IL_0029: ldnull
			IL_002a: stloc.0
			IL_002b: leave.s IL_002d
		} // end handler

		IL_002d: ldloc.0
		IL_002e: ret
	} // end of method ContentFallbackFix::TryHolder

} // end of class AgentTouchFix.ContentFallbackFix

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.ExtensionFallback
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static initonly string[] Extensions
	.field private static initonly string[] Known

	// Methods
	.method assembly hidebysig static 
		string[] Candidates (
			string path
		) cil managed 
	{
		// Method begins at RVA 0x2b30
		// Header size: 12
		// Code size: 95 (0x5f)
		.maxstack 5
		.locals init (
			[0] string,
			[1] string[],
			[2] int32
		)

		IL_0000: ldarg.0
		IL_0001: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0006: brtrue.s IL_0010

		IL_0008: ldarg.0
		IL_0009: callvirt instance string [System.Runtime]System.String::Trim()
		IL_000e: br.s IL_0011

		IL_0010: ldnull

		IL_0011: stloc.0
		IL_0012: ldloc.0
		IL_0013: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0018: brfalse.s IL_0020

		IL_001a: call !!0[] [System.Runtime]System.Array::Empty<string>()
		IL_001f: ret

		IL_0020: ldloc.0
		IL_0021: call bool AgentTouchFix.ExtensionFallback::HasExtension(string)
		IL_0026: brfalse.s IL_002e

		IL_0028: call !!0[] [System.Runtime]System.Array::Empty<string>()
		IL_002d: ret

		IL_002e: ldsfld string[] AgentTouchFix.ExtensionFallback::Extensions
		IL_0033: ldlen
		IL_0034: conv.i4
		IL_0035: newarr [System.Runtime]System.String
		IL_003a: stloc.1
		IL_003b: ldc.i4.0
		IL_003c: stloc.2
		IL_003d: br.s IL_0053
		// loop start (head: IL_0053)
			IL_003f: ldloc.1
			IL_0040: ldloc.2
			IL_0041: ldloc.0
			IL_0042: ldsfld string[] AgentTouchFix.ExtensionFallback::Extensions
			IL_0047: ldloc.2
			IL_0048: ldelem.ref
			IL_0049: call string [System.Runtime]System.String::Concat(string, string)
			IL_004e: stelem.ref
			IL_004f: ldloc.2
			IL_0050: ldc.i4.1
			IL_0051: add
			IL_0052: stloc.2

			IL_0053: ldloc.2
			IL_0054: ldsfld string[] AgentTouchFix.ExtensionFallback::Extensions
			IL_0059: ldlen
			IL_005a: conv.i4
			IL_005b: blt.s IL_003f
		// end loop

		IL_005d: ldloc.1
		IL_005e: ret
	} // end of method ExtensionFallback::Candidates

	.method assembly hidebysig static 
		!!T FirstHit<class T> (
			string path,
			class [System.Runtime]System.Func`2<string, !!T> load,
			[out] string& hitPath,
			[out] int32& tried
		) cil managed 
	{
		// Method begins at RVA 0x2b9c
		// Header size: 12
		// Code size: 81 (0x51)
		.maxstack 3
		.locals init (
			[0] string[],
			[1] !!T,
			[2] int32,
			[3] !!T
		)

		IL_0000: ldarg.2
		IL_0001: ldnull
		IL_0002: stind.ref
		IL_0003: ldarg.3
		IL_0004: ldc.i4.0
		IL_0005: stind.i4
		IL_0006: ldarg.1
		IL_0007: brtrue.s IL_0013

		IL_0009: ldloca.s 1
		IL_000b: initobj !!T
		IL_0011: ldloc.1
		IL_0012: ret

		IL_0013: ldarg.0
		IL_0014: call string[] AgentTouchFix.ExtensionFallback::Candidates(string)
		IL_0019: stloc.0
		IL_001a: ldc.i4.0
		IL_001b: stloc.2
		IL_001c: br.s IL_0041
		// loop start (head: IL_0041)
			IL_001e: ldarg.3
			IL_001f: ldarg.3
			IL_0020: ldind.i4
			IL_0021: ldc.i4.1
			IL_0022: add
			IL_0023: stind.i4
			IL_0024: ldarg.1
			IL_0025: ldloc.0
			IL_0026: ldloc.2
			IL_0027: ldelem.ref
			IL_0028: callvirt instance !1 class [System.Runtime]System.Func`2<string, !!T>::Invoke(!0)
			IL_002d: stloc.3
			IL_002e: ldloc.3
			IL_002f: box !!T
			IL_0034: brfalse.s IL_003d

			IL_0036: ldarg.2
			IL_0037: ldloc.0
			IL_0038: ldloc.2
			IL_0039: ldelem.ref
			IL_003a: stind.ref
			IL_003b: ldloc.3
			IL_003c: ret

			IL_003d: ldloc.2
			IL_003e: ldc.i4.1
			IL_003f: add
			IL_0040: stloc.2

			IL_0041: ldloc.2
			IL_0042: ldloc.0
			IL_0043: ldlen
			IL_0044: conv.i4
			IL_0045: blt.s IL_001e
		// end loop

		IL_0047: ldloca.s 1
		IL_0049: initobj !!T
		IL_004f: ldloc.1
		IL_0050: ret
	} // end of method ExtensionFallback::FirstHit

	.method private hidebysig static 
		bool HasExtension (
			string path
		) cil managed 
	{
		// Method begins at RVA 0x2bfc
		// Header size: 12
		// Code size: 105 (0x69)
		.maxstack 5
		.locals init (
			[0] int32,
			[1] string,
			[2] string[],
			[3] int32,
			[4] string
		)

		IL_0000: ldarg.0
		IL_0001: ldc.i4.2
		IL_0002: newarr [System.Runtime]System.Char
		IL_0007: dup
		IL_0008: ldc.i4.0
		IL_0009: ldc.i4.s 47
		IL_000b: stelem.i2
		IL_000c: dup
		IL_000d: ldc.i4.1
		IL_000e: ldc.i4.s 92
		IL_0010: stelem.i2
		IL_0011: callvirt instance int32 [System.Runtime]System.String::LastIndexOfAny(char[])
		IL_0016: stloc.0
		IL_0017: ldloc.0
		IL_0018: ldc.i4.0
		IL_0019: blt.s IL_0026

		IL_001b: ldarg.0
		IL_001c: ldloc.0
		IL_001d: ldc.i4.1
		IL_001e: add
		IL_001f: callvirt instance string [System.Runtime]System.String::Substring(int32)
		IL_0024: br.s IL_0027

		IL_0026: ldarg.0

		IL_0027: stloc.1
		IL_0028: ldloc.1
		IL_0029: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_002e: brtrue.s IL_0032

		IL_0030: ldc.i4.0
		IL_0031: ret

		IL_0032: ldsfld string[] AgentTouchFix.ExtensionFallback::Known
		IL_0037: stloc.2
		IL_0038: ldc.i4.0
		IL_0039: stloc.3
		IL_003a: br.s IL_0061
		// loop start (head: IL_0061)
			IL_003c: ldloc.2
			IL_003d: ldloc.3
			IL_003e: ldelem.ref
			IL_003f: stloc.s 4
			IL_0041: ldloc.1
			IL_0042: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_0047: ldloc.s 4
			IL_0049: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_004e: ble.s IL_005d

			IL_0050: ldloc.1
			IL_0051: ldloc.s 4
			IL_0053: ldc.i4.5
			IL_0054: callvirt instance bool [System.Runtime]System.String::EndsWith(string, valuetype [System.Runtime]System.StringComparison)
			IL_0059: brfalse.s IL_005d

			IL_005b: ldc.i4.1
			IL_005c: ret

			IL_005d: ldloc.3
			IL_005e: ldc.i4.1
			IL_005f: add
			IL_0060: stloc.3

			IL_0061: ldloc.3
			IL_0062: ldloc.2
			IL_0063: ldlen
			IL_0064: conv.i4
			IL_0065: blt.s IL_003c
		// end loop

		IL_0067: ldc.i4.0
		IL_0068: ret
	} // end of method ExtensionFallback::HasExtension

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x2c74
		// Header size: 12
		// Code size: 95 (0x5f)
		.maxstack 4

		IL_0000: ldc.i4.4
		IL_0001: newarr [System.Runtime]System.String
		IL_0006: dup
		IL_0007: ldc.i4.0
		IL_0008: ldstr ".png"
		IL_000d: stelem.ref
		IL_000e: dup
		IL_000f: ldc.i4.1
		IL_0010: ldstr ".psd"
		IL_0015: stelem.ref
		IL_0016: dup
		IL_0017: ldc.i4.2
		IL_0018: ldstr ".jpg"
		IL_001d: stelem.ref
		IL_001e: dup
		IL_001f: ldc.i4.3
		IL_0020: ldstr ".dds"
		IL_0025: stelem.ref
		IL_0026: stsfld string[] AgentTouchFix.ExtensionFallback::Extensions
		IL_002b: ldc.i4.5
		IL_002c: newarr [System.Runtime]System.String
		IL_0031: dup
		IL_0032: ldc.i4.0
		IL_0033: ldstr ".png"
		IL_0038: stelem.ref
		IL_0039: dup
		IL_003a: ldc.i4.1
		IL_003b: ldstr ".psd"
		IL_0040: stelem.ref
		IL_0041: dup
		IL_0042: ldc.i4.2
		IL_0043: ldstr ".jpg"
		IL_0048: stelem.ref
		IL_0049: dup
		IL_004a: ldc.i4.3
		IL_004b: ldstr ".jpeg"
		IL_0050: stelem.ref
		IL_0051: dup
		IL_0052: ldc.i4.4
		IL_0053: ldstr ".dds"
		IL_0058: stelem.ref
		IL_0059: stsfld string[] AgentTouchFix.ExtensionFallback::Known
		IL_005e: ret
	} // end of method ExtensionFallback::.cctor

} // end of class AgentTouchFix.ExtensionFallback

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.IconFallbackDecision
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal string None = ""
	.field assembly static literal string UiIcon = "uiIcon"
	.field assembly static literal string Graphic = "graphic"

	// Methods
	.method assembly hidebysig static 
		bool Drawable (
			bool isNull,
			bool isBadTex
		) cil managed 
	{
		// Method begins at RVA 0x2cdf
		// Header size: 1
		// Code size: 10 (0xa)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0008

		IL_0003: ldarg.1
		IL_0004: ldc.i4.0
		IL_0005: ceq
		IL_0007: ret

		IL_0008: ldc.i4.0
		IL_0009: ret
	} // end of method IconFallbackDecision::Drawable

	.method assembly hidebysig static 
		string Choose (
			bool resultDrawable,
			bool uiIconDrawable,
			bool graphicDrawable
		) cil managed 
	{
		// Method begins at RVA 0x2cea
		// Header size: 1
		// Code size: 33 (0x21)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_0009

		IL_0003: ldstr ""
		IL_0008: ret

		IL_0009: ldarg.1
		IL_000a: brfalse.s IL_0012

		IL_000c: ldstr "uiIcon"
		IL_0011: ret

		IL_0012: ldarg.2
		IL_0013: brfalse.s IL_001b

		IL_0015: ldstr "graphic"
		IL_001a: ret

		IL_001b: ldstr ""
		IL_0020: ret
	} // end of method IconFallbackDecision::Choose

	.method assembly hidebysig static 
		bool Enabled (
			string switchText
		) cil managed 
	{
		// Method begins at RVA 0x2d0c
		// Header size: 12
		// Code size: 96 (0x60)
		.maxstack 2
		.locals init (
			[0] string
		)

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0005

		IL_0003: ldc.i4.1
		IL_0004: ret

		IL_0005: ldarg.0
		IL_0006: callvirt instance string [System.Runtime]System.String::Trim()
		IL_000b: callvirt instance string [System.Runtime]System.String::ToLowerInvariant()
		IL_0010: stloc.0
		IL_0011: ldloc.0
		IL_0012: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_0017: brtrue.s IL_001b

		IL_0019: ldc.i4.1
		IL_001a: ret

		IL_001b: ldloc.0
		IL_001c: ldstr "off"
		IL_0021: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0026: brtrue.s IL_005e

		IL_0028: ldloc.0
		IL_0029: ldstr "0"
		IL_002e: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0033: brtrue.s IL_005e

		IL_0035: ldloc.0
		IL_0036: ldstr "false"
		IL_003b: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0040: brtrue.s IL_005e

		IL_0042: ldloc.0
		IL_0043: ldstr "disable"
		IL_0048: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_004d: brtrue.s IL_005e

		IL_004f: ldloc.0
		IL_0050: ldstr "disabled"
		IL_0055: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_005a: ldc.i4.0
		IL_005b: ceq
		IL_005d: ret

		IL_005e: ldc.i4.0
		IL_005f: ret
	} // end of method IconFallbackDecision::Enabled

} // end of class AgentTouchFix.IconFallbackDecision

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.IconFallbackFix
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal string SwitchPath = "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback"
	.field private static literal int32 LogCap = int32(5)
	.field private static literal string HarmonyId = "sleepsheep.waylith.agenttouchfix.iconfallback"
	.field private static bool _off
	.field private static bool _resolved
	.field private static int32 _hits
	.field private static int32 _warned
	.field private static class [System.Runtime]System.Type _thingType
	.field private static class [System.Runtime]System.Type _thingDefType
	.field private static class [System.Runtime]System.Type _materialType
	.field private static class [System.Runtime]System.Type _colorType
	.field private static object _badTex
	.field private static object _white
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fUiIcon
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fGraphic
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fRot
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fDef
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fDefName
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pUiIcon
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pDefName
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pMainTexture
	.field private static class [System.Runtime]System.Reflection.MethodInfo _matAt
	.field private static bool _matAtTwoArgs

	// Methods
	.method assembly hidebysig static 
		void Init () cil managed 
	{
		// Method begins at RVA 0x2d78
		// Header size: 12
		// Code size: 113 (0x71)
		.maxstack 2
		.locals init (
			[0] string,
			[1] class [System.Runtime]System.Exception,
			[2] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldstr ""
			IL_0005: stloc.0
			.try
			{
				IL_0006: ldstr "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback"
				IL_000b: call bool [System.Runtime]System.IO.File::Exists(string)
				IL_0010: brfalse.s IL_001d

				IL_0012: ldstr "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback"
				IL_0017: call string [System.Runtime]System.IO.File::ReadAllText(string)
				IL_001c: stloc.0

				IL_001d: leave.s IL_0037
			} // end .try
			catch [System.Runtime]System.Exception
			{
				IL_001f: stloc.1
				IL_0020: ldstr "iconfallback: switch unreadable: "
				IL_0025: ldloc.1
				IL_0026: callvirt instance string [System.Runtime]System.Exception::get_Message()
				IL_002b: call string [System.Runtime]System.String::Concat(string, string)
				IL_0030: call void AgentTouchFix.Refl::Warn(string)
				IL_0035: leave.s IL_0037
			} // end handler

			IL_0037: ldloc.0
			IL_0038: call bool AgentTouchFix.IconFallbackDecision::Enabled(string)
			IL_003d: ldc.i4.0
			IL_003e: ceq
			IL_0040: stsfld bool AgentTouchFix.IconFallbackFix::_off
			IL_0045: ldsfld bool AgentTouchFix.IconFallbackFix::_off
			IL_004a: brfalse.s IL_0056

			IL_004c: ldstr "iconfallback: disabled by /data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback"
			IL_0051: call void AgentTouchFix.Refl::Info(string)

			IL_0056: leave.s IL_0070
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0058: stloc.2
			IL_0059: ldstr "init: "
			IL_005e: ldloc.2
			IL_005f: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0064: call string [System.Runtime]System.String::Concat(string, string)
			IL_0069: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_006e: leave.s IL_0070
		} // end handler

		IL_0070: ret
	} // end of method IconFallbackFix::Init

	.method private hidebysig static 
		void PostfixThing<TTex, TMat, TCol> (
			object thing,
			!!TTex& __result,
			!!TMat& material,
			!!TCol& color
		) cil managed 
	{
		// Method begins at RVA 0x2e14
		// Header size: 12
		// Code size: 128 (0x80)
		.maxstack 2
		.locals init (
			[0] object,
			[1] string,
			[2] object,
			[3] !!TTex
		)

		IL_0000: ldarg.1
		IL_0001: ldobj !!TTex
		IL_0006: call bool AgentTouchFix.IconFallbackFix::NeedsFallback<!!TTex>(!!0)
		IL_000b: brtrue.s IL_000e

		IL_000d: ret

		IL_000e: nop
		.try
		{
			IL_000f: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fDef
			IL_0014: ldnull
			IL_0015: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_001a: brtrue.s IL_0029

			IL_001c: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fDef
			IL_0021: ldarg.0
			IL_0022: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_0027: br.s IL_002a

			IL_0029: ldnull

			IL_002a: stloc.0
			IL_002b: ldloc.0
			IL_002c: ldloca.s 2
			IL_002e: call string AgentTouchFix.IconFallbackFix::Pick(object, object&)
			IL_0033: stloc.1
			IL_0034: ldloc.1
			IL_0035: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_003a: brtrue.s IL_003e

			IL_003c: leave.s IL_007f

			IL_003e: ldloc.2
			IL_003f: unbox.any !!TTex
			IL_0044: stloc.3
			IL_0045: ldarg.1
			IL_0046: ldloc.3
			IL_0047: stobj !!TTex
			IL_004c: ldarg.2
			IL_004d: initobj !!TMat
			IL_0053: ldsfld object AgentTouchFix.IconFallbackFix::_white
			IL_0058: brfalse.s IL_006a

			IL_005a: ldarg.3
			IL_005b: ldsfld object AgentTouchFix.IconFallbackFix::_white
			IL_0060: unbox.any !!TCol
			IL_0065: stobj !!TCol

			IL_006a: ldloc.0
			IL_006b: ldloc.1
			IL_006c: call void AgentTouchFix.IconFallbackFix::Report(object, string)
			IL_0071: leave.s IL_007f
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0073: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0078: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_007d: leave.s IL_007f
		} // end handler

		IL_007f: ret
	} // end of method IconFallbackFix::PostfixThing

	.method private hidebysig static 
		void PostfixDef<TTex, TMat> (
			object thingDef,
			!!TTex& __result,
			!!TMat& material
		) cil managed 
	{
		// Method begins at RVA 0x2eb0
		// Header size: 12
		// Code size: 77 (0x4d)
		.maxstack 2
		.locals init (
			[0] string,
			[1] object,
			[2] !!TTex
		)

		IL_0000: ldarg.1
		IL_0001: ldobj !!TTex
		IL_0006: call bool AgentTouchFix.IconFallbackFix::NeedsFallback<!!TTex>(!!0)
		IL_000b: brtrue.s IL_000e

		IL_000d: ret

		IL_000e: nop
		.try
		{
			IL_000f: ldarg.0
			IL_0010: ldloca.s 1
			IL_0012: call string AgentTouchFix.IconFallbackFix::Pick(object, object&)
			IL_0017: stloc.0
			IL_0018: ldloc.0
			IL_0019: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_001e: brtrue.s IL_0022

			IL_0020: leave.s IL_004c

			IL_0022: ldloc.1
			IL_0023: unbox.any !!TTex
			IL_0028: stloc.2
			IL_0029: ldarg.1
			IL_002a: ldloc.2
			IL_002b: stobj !!TTex
			IL_0030: ldarg.2
			IL_0031: initobj !!TMat
			IL_0037: ldarg.0
			IL_0038: ldloc.0
			IL_0039: call void AgentTouchFix.IconFallbackFix::Report(object, string)
			IL_003e: leave.s IL_004c
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0040: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0045: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_004a: leave.s IL_004c
		} // end handler

		IL_004c: ret
	} // end of method IconFallbackFix::PostfixDef

	.method private hidebysig static 
		bool NeedsFallback<T> (
			!!T result
		) cil managed 
	{
		// Method begins at RVA 0x2f1c
		// Header size: 12
		// Code size: 21 (0x15)
		.maxstack 2
		.locals init (
			[0] object
		)

		IL_0000: ldarg.0
		IL_0001: box !!T
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: brfalse.s IL_0013

		IL_000a: ldloc.0
		IL_000b: ldsfld object AgentTouchFix.IconFallbackFix::_badTex
		IL_0010: ceq
		IL_0012: ret

		IL_0013: ldc.i4.1
		IL_0014: ret
	} // end of method IconFallbackFix::NeedsFallback

	.method private hidebysig static 
		string Pick (
			object def,
			[out] object& tex
		) cil managed 
	{
		// Method begins at RVA 0x2f40
		// Header size: 12
		// Code size: 106 (0x6a)
		.maxstack 3
		.locals init (
			[0] object,
			[1] bool,
			[2] object,
			[3] bool,
			[4] string
		)

		IL_0000: ldarg.1
		IL_0001: ldnull
		IL_0002: stind.ref
		IL_0003: ldarg.0
		IL_0004: brtrue.s IL_000c

		IL_0006: ldstr ""
		IL_000b: ret

		IL_000c: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fUiIcon
		IL_0011: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::_pUiIcon
		IL_0016: ldarg.0
		IL_0017: call object AgentTouchFix.IconFallbackFix::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_001c: stloc.0
		IL_001d: ldloc.0
		IL_001e: call bool AgentTouchFix.IconFallbackFix::IsDrawable(object)
		IL_0023: stloc.1
		IL_0024: ldnull
		IL_0025: stloc.2
		IL_0026: ldc.i4.0
		IL_0027: stloc.3
		IL_0028: ldloc.1
		IL_0029: brtrue.s IL_0039

		IL_002b: ldarg.0
		IL_002c: call object AgentTouchFix.IconFallbackFix::GraphicTexture(object)
		IL_0031: stloc.2
		IL_0032: ldloc.2
		IL_0033: call bool AgentTouchFix.IconFallbackFix::IsDrawable(object)
		IL_0038: stloc.3

		IL_0039: ldc.i4.0
		IL_003a: ldloc.1
		IL_003b: ldloc.3
		IL_003c: call string AgentTouchFix.IconFallbackDecision::Choose(bool, bool, bool)
		IL_0041: stloc.s 4
		IL_0043: ldloc.s 4
		IL_0045: ldstr "uiIcon"
		IL_004a: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_004f: brfalse.s IL_0056

		IL_0051: ldarg.1
		IL_0052: ldloc.0
		IL_0053: stind.ref
		IL_0054: br.s IL_0067

		IL_0056: ldloc.s 4
		IL_0058: ldstr "graphic"
		IL_005d: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0062: brfalse.s IL_0067

		IL_0064: ldarg.1
		IL_0065: ldloc.2
		IL_0066: stind.ref

		IL_0067: ldloc.s 4
		IL_0069: ret
	} // end of method IconFallbackFix::Pick

	.method private hidebysig static 
		object GraphicTexture (
			object def
		) cil managed 
	{
		// Method begins at RVA 0x2fb8
		// Header size: 12
		// Code size: 153 (0x99)
		.maxstack 6
		.locals init (
			[0] object,
			[1] object,
			[2] object
		)

		IL_0000: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fGraphic
		IL_0005: ldnull
		IL_0006: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_000b: brtrue.s IL_0027

		IL_000d: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFallbackFix::_matAt
		IL_0012: ldnull
		IL_0013: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_0018: brtrue.s IL_0027

		IL_001a: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fRot
		IL_001f: ldnull
		IL_0020: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_0025: brfalse.s IL_0029

		IL_0027: ldnull
		IL_0028: ret

		IL_0029: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fGraphic
		IL_002e: ldarg.0
		IL_002f: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
		IL_0034: stloc.0
		IL_0035: ldloc.0
		IL_0036: brtrue.s IL_003a

		IL_0038: ldnull
		IL_0039: ret

		IL_003a: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fRot
		IL_003f: ldarg.0
		IL_0040: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
		IL_0045: stloc.1
		IL_0046: ldsfld bool AgentTouchFix.IconFallbackFix::_matAtTwoArgs
		IL_004b: brtrue.s IL_0064

		IL_004d: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFallbackFix::_matAt
		IL_0052: ldloc.0
		IL_0053: ldc.i4.1
		IL_0054: newarr [System.Runtime]System.Object
		IL_0059: dup
		IL_005a: ldc.i4.0
		IL_005b: ldloc.1
		IL_005c: stelem.ref
		IL_005d: callvirt instance object [System.Runtime]System.Reflection.MethodBase::Invoke(object, object[])
		IL_0062: br.s IL_0079

		IL_0064: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFallbackFix::_matAt
		IL_0069: ldloc.0
		IL_006a: ldc.i4.2
		IL_006b: newarr [System.Runtime]System.Object
		IL_0070: dup
		IL_0071: ldc.i4.0
		IL_0072: ldloc.1
		IL_0073: stelem.ref
		IL_0074: callvirt instance object [System.Runtime]System.Reflection.MethodBase::Invoke(object, object[])

		IL_0079: stloc.2
		IL_007a: ldloc.2
		IL_007b: brfalse.s IL_008a

		IL_007d: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::_pMainTexture
		IL_0082: ldnull
		IL_0083: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_0088: brfalse.s IL_008c

		IL_008a: ldnull
		IL_008b: ret

		IL_008c: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::_pMainTexture
		IL_0091: ldloc.2
		IL_0092: ldnull
		IL_0093: callvirt instance object [System.Runtime]System.Reflection.PropertyInfo::GetValue(object, object[])
		IL_0098: ret
	} // end of method IconFallbackFix::GraphicTexture

	.method private hidebysig static 
		bool IsDrawable (
			object tex
		) cil managed 
	{
		// Method begins at RVA 0x305d
		// Header size: 1
		// Code size: 28 (0x1c)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: ceq
		IL_0004: ldsfld object AgentTouchFix.IconFallbackFix::_badTex
		IL_0009: brfalse.s IL_0015

		IL_000b: ldarg.0
		IL_000c: ldsfld object AgentTouchFix.IconFallbackFix::_badTex
		IL_0011: ceq
		IL_0013: br.s IL_0016

		IL_0015: ldc.i4.0

		IL_0016: call bool AgentTouchFix.IconFallbackDecision::Drawable(bool, bool)
		IL_001b: ret
	} // end of method IconFallbackFix::IsDrawable

	.method private hidebysig static 
		object Read (
			class [System.Runtime]System.Reflection.FieldInfo 'field',
			class [System.Runtime]System.Reflection.PropertyInfo prop,
			object def
		) cil managed 
	{
		// Method begins at RVA 0x307c
		// Header size: 12
		// Code size: 69 (0x45)
		.maxstack 3
		.locals init (
			[0] object,
			[1] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: ldnull
			IL_0002: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0007: brfalse.s IL_0013

			IL_0009: ldarg.0
			IL_000a: ldarg.2
			IL_000b: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_0010: stloc.0
			IL_0011: leave.s IL_0043

			IL_0013: ldarg.1
			IL_0014: ldnull
			IL_0015: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_001a: brfalse.s IL_0027

			IL_001c: ldarg.1
			IL_001d: ldarg.2
			IL_001e: ldnull
			IL_001f: callvirt instance object [System.Runtime]System.Reflection.PropertyInfo::GetValue(object, object[])
			IL_0024: stloc.0
			IL_0025: leave.s IL_0043

			IL_0027: leave.s IL_0041
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0029: stloc.1
			IL_002a: ldstr "read: "
			IL_002f: ldloc.1
			IL_0030: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0035: call string [System.Runtime]System.String::Concat(string, string)
			IL_003a: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_003f: leave.s IL_0041
		} // end handler

		IL_0041: ldnull
		IL_0042: ret

		IL_0043: ldloc.0
		IL_0044: ret
	} // end of method IconFallbackFix::Read

	.method private hidebysig static 
		string DefName (
			object def
		) cil managed 
	{
		// Method begins at RVA 0x30e0
		// Header size: 1
		// Code size: 31 (0x1f)
		.maxstack 8

		IL_0000: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fDefName
		IL_0005: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::_pDefName
		IL_000a: ldarg.0
		IL_000b: call object AgentTouchFix.IconFallbackFix::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_0010: isinst [System.Runtime]System.String
		IL_0015: dup
		IL_0016: brtrue.s IL_001e

		IL_0018: pop
		IL_0019: ldstr "?"

		IL_001e: ret
	} // end of method IconFallbackFix::DefName

	.method private hidebysig static 
		void Report (
			object def,
			string source
		) cil managed 
	{
		// Method begins at RVA 0x3100
		// Header size: 1
		// Code size: 42 (0x2a)
		.maxstack 8

		IL_0000: ldsflda int32 AgentTouchFix.IconFallbackFix::_hits
		IL_0005: call int32 [System.Threading]System.Threading.Interlocked::Increment(int32&)
		IL_000a: ldc.i4.5
		IL_000b: ble.s IL_000e

		IL_000d: ret

		IL_000e: ldstr "icon fallback: "
		IL_0013: ldarg.0
		IL_0014: call string AgentTouchFix.IconFallbackFix::DefName(object)
		IL_0019: ldstr " via "
		IL_001e: ldarg.1
		IL_001f: call string [System.Runtime]System.String::Concat(string, string, string, string)
		IL_0024: call void AgentTouchFix.Refl::Info(string)
		IL_0029: ret
	} // end of method IconFallbackFix::Report

	.method private hidebysig static 
		void WarnOnce (
			string m
		) cil managed 
	{
		// Method begins at RVA 0x312b
		// Header size: 1
		// Code size: 30 (0x1e)
		.maxstack 8

		IL_0000: ldsflda int32 AgentTouchFix.IconFallbackFix::_warned
		IL_0005: ldc.i4.1
		IL_0006: call int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&, int32)
		IL_000b: brtrue.s IL_001d

		IL_000d: ldstr "iconfallback: "
		IL_0012: ldarg.0
		IL_0013: call string [System.Runtime]System.String::Concat(string, string)
		IL_0018: call void AgentTouchFix.Refl::Warn(string)

		IL_001d: ret
	} // end of method IconFallbackFix::WarnOnce

	.method private hidebysig static 
		void Resolve () cil managed 
	{
		// Method begins at RVA 0x314c
		// Header size: 12
		// Code size: 791 (0x317)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.MethodInfo[],
			[2] int32,
			[3] class [System.Runtime]System.Reflection.MethodInfo,
			[4] class [System.Runtime]System.Reflection.ParameterInfo[],
			[5] class [System.Runtime]System.Exception,
			[6] class [System.Runtime]System.Type,
			[7] class [System.Runtime]System.Reflection.FieldInfo,
			[8] class [System.Runtime]System.Exception,
			[9] class [System.Runtime]System.Type,
			[10] class [System.Runtime]System.Reflection.PropertyInfo,
			[11] class [System.Runtime]System.Type,
			[12] class [System.Runtime]System.Reflection.FieldInfo,
			[13] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld bool AgentTouchFix.IconFallbackFix::_resolved
		IL_0005: brfalse.s IL_0008

		IL_0007: ret

		IL_0008: ldc.i4.1
		IL_0009: stsfld bool AgentTouchFix.IconFallbackFix::_resolved
		IL_000e: ldstr "Verse.Thing"
		IL_0013: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0018: stsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingType
		IL_001d: ldstr "Verse.ThingDef"
		IL_0022: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0027: stsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_002c: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_0031: ldnull
		IL_0032: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0037: brfalse IL_00ce

		IL_003c: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_0041: ldstr "uiIcon"
		IL_0046: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::Field(class [System.Runtime]System.Type, string)
		IL_004b: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fUiIcon
		IL_0050: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fUiIcon
		IL_0055: ldnull
		IL_0056: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_005b: brfalse.s IL_0071

		IL_005d: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_0062: ldstr "uiIcon"
		IL_0067: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::Prop(class [System.Runtime]System.Type, string)
		IL_006c: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::_pUiIcon

		IL_0071: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_0076: ldstr "graphic"
		IL_007b: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::Field(class [System.Runtime]System.Type, string)
		IL_0080: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fGraphic
		IL_0085: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_008a: ldstr "defaultPlacingRot"
		IL_008f: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::Field(class [System.Runtime]System.Type, string)
		IL_0094: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fRot
		IL_0099: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_009e: ldstr "defName"
		IL_00a3: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::Field(class [System.Runtime]System.Type, string)
		IL_00a8: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fDefName
		IL_00ad: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fDefName
		IL_00b2: ldnull
		IL_00b3: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_00b8: brfalse.s IL_00ce

		IL_00ba: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
		IL_00bf: ldstr "defName"
		IL_00c4: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::Prop(class [System.Runtime]System.Type, string)
		IL_00c9: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::_pDefName

		IL_00ce: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingType
		IL_00d3: ldnull
		IL_00d4: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_00d9: brfalse.s IL_00ef

		IL_00db: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingType
		IL_00e0: ldstr "def"
		IL_00e5: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::Field(class [System.Runtime]System.Type, string)
		IL_00ea: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fDef

		IL_00ef: nop
		.try
		{
			IL_00f0: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fGraphic
			IL_00f5: ldnull
			IL_00f6: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_00fb: brtrue.s IL_0109

			IL_00fd: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.IconFallbackFix::_fGraphic
			IL_0102: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.FieldInfo::get_FieldType()
			IL_0107: br.s IL_010a

			IL_0109: ldnull

			IL_010a: stloc.0
			IL_010b: ldloc.0
			IL_010c: ldnull
			IL_010d: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0112: brfalse IL_01ae

			IL_0117: ldloc.0
			IL_0118: ldc.i4.s 20
			IL_011a: callvirt instance class [System.Runtime]System.Reflection.MethodInfo[] [System.Runtime]System.Type::GetMethods(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_011f: stloc.1
			IL_0120: ldc.i4.0
			IL_0121: stloc.2
			IL_0122: br.s IL_0187
			// loop start (head: IL_0187)
				IL_0124: ldloc.1
				IL_0125: ldloc.2
				IL_0126: ldelem.ref
				IL_0127: stloc.3
				IL_0128: ldloc.3
				IL_0129: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_012e: ldstr "MatAt"
				IL_0133: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_0138: brtrue.s IL_0183

				IL_013a: ldloc.3
				IL_013b: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
				IL_0140: stloc.s 4
				IL_0142: ldloc.s 4
				IL_0144: ldlen
				IL_0145: brfalse.s IL_0183

				IL_0147: ldloc.s 4
				IL_0149: ldc.i4.0
				IL_014a: ldelem.ref
				IL_014b: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
				IL_0150: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_0155: ldstr "Rot4"
				IL_015a: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_015f: brtrue.s IL_0183

				IL_0161: ldloc.3
				IL_0162: stsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFallbackFix::_matAt
				IL_0167: ldloc.s 4
				IL_0169: ldlen
				IL_016a: conv.i4
				IL_016b: ldc.i4.2
				IL_016c: clt
				IL_016e: ldc.i4.0
				IL_016f: ceq
				IL_0171: stsfld bool AgentTouchFix.IconFallbackFix::_matAtTwoArgs
				IL_0176: ldloc.3
				IL_0177: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MethodInfo::get_ReturnType()
				IL_017c: stsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_materialType
				IL_0181: br.s IL_018d

				IL_0183: ldloc.2
				IL_0184: ldc.i4.1
				IL_0185: add
				IL_0186: stloc.2

				IL_0187: ldloc.2
				IL_0188: ldloc.1
				IL_0189: ldlen
				IL_018a: conv.i4
				IL_018b: blt.s IL_0124
			// end loop

			IL_018d: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFallbackFix::_matAt
			IL_0192: ldnull
			IL_0193: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_0198: brfalse.s IL_01ae

			IL_019a: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_materialType
			IL_019f: ldstr "mainTexture"
			IL_01a4: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::Prop(class [System.Runtime]System.Type, string)
			IL_01a9: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.IconFallbackFix::_pMainTexture

			IL_01ae: leave.s IL_01ca
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_01b0: stloc.s 5
			IL_01b2: ldstr "graphic: "
			IL_01b7: ldloc.s 5
			IL_01b9: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_01be: call string [System.Runtime]System.String::Concat(string, string)
			IL_01c3: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_01c8: leave.s IL_01ca
		} // end handler

		IL_01ca: nop
		.try
		{
			IL_01cb: ldstr "Verse.BaseContent"
			IL_01d0: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_01d5: stloc.s 6
			IL_01d7: ldloc.s 6
			IL_01d9: ldnull
			IL_01da: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_01df: brfalse.s IL_021a

			IL_01e1: ldloc.s 6
			IL_01e3: ldstr "BadTex"
			IL_01e8: ldc.i4.s 24
			IL_01ea: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_01ef: dup
			IL_01f0: brtrue.s IL_0201

			IL_01f2: pop
			IL_01f3: ldloc.s 6
			IL_01f5: ldstr "BadTex"
			IL_01fa: ldc.i4.s 40
			IL_01fc: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)

			IL_0201: stloc.s 7
			IL_0203: ldloc.s 7
			IL_0205: ldnull
			IL_0206: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_020b: brfalse.s IL_021a

			IL_020d: ldloc.s 7
			IL_020f: ldnull
			IL_0210: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_0215: stsfld object AgentTouchFix.IconFallbackFix::_badTex

			IL_021a: leave.s IL_0236
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_021c: stloc.s 8
			IL_021e: ldstr "BadTex: "
			IL_0223: ldloc.s 8
			IL_0225: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_022a: call string [System.Runtime]System.String::Concat(string, string)
			IL_022f: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_0234: leave.s IL_0236
		} // end handler

		IL_0236: nop
		.try
		{
			IL_0237: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_colorType
			IL_023c: dup
			IL_023d: brtrue.s IL_024a

			IL_023f: pop
			IL_0240: ldstr "UnityEngine.Color"
			IL_0245: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)

			IL_024a: stloc.s 9
			IL_024c: ldloc.s 9
			IL_024e: ldnull
			IL_024f: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0254: brfalse IL_02e9

			IL_0259: ldloc.s 9
			IL_025b: stsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_colorType
			IL_0260: ldnull
			IL_0261: stloc.s 10
			IL_0263: ldloc.s 9
			IL_0265: stloc.s 11
			IL_0267: br.s IL_0282
			// loop start (head: IL_0282)
				IL_0269: ldloc.s 11
				IL_026b: ldstr "white"
				IL_0270: ldc.i4.s 56
				IL_0272: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo [System.Runtime]System.Type::GetProperty(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
				IL_0277: stloc.s 10
				IL_0279: ldloc.s 11
				IL_027b: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
				IL_0280: stloc.s 11

				IL_0282: ldloc.s 11
				IL_0284: ldnull
				IL_0285: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_028a: brfalse.s IL_0296

				IL_028c: ldloc.s 10
				IL_028e: ldnull
				IL_028f: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
				IL_0294: brtrue.s IL_0269
			// end loop

			IL_0296: ldloc.s 10
			IL_0298: ldnull
			IL_0299: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_029e: brfalse.s IL_02b0

			IL_02a0: ldloc.s 10
			IL_02a2: ldnull
			IL_02a3: ldnull
			IL_02a4: callvirt instance object [System.Runtime]System.Reflection.PropertyInfo::GetValue(object, object[])
			IL_02a9: stsfld object AgentTouchFix.IconFallbackFix::_white
			IL_02ae: br.s IL_02e9

			IL_02b0: ldloc.s 9
			IL_02b2: ldstr "white"
			IL_02b7: ldc.i4.s 24
			IL_02b9: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_02be: dup
			IL_02bf: brtrue.s IL_02d0

			IL_02c1: pop
			IL_02c2: ldloc.s 9
			IL_02c4: ldstr "white"
			IL_02c9: ldc.i4.s 40
			IL_02cb: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)

			IL_02d0: stloc.s 12
			IL_02d2: ldloc.s 12
			IL_02d4: ldnull
			IL_02d5: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_02da: brfalse.s IL_02e9

			IL_02dc: ldloc.s 12
			IL_02de: ldnull
			IL_02df: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_02e4: stsfld object AgentTouchFix.IconFallbackFix::_white

			IL_02e9: ldsfld object AgentTouchFix.IconFallbackFix::_white
			IL_02ee: brtrue.s IL_02fa

			IL_02f0: ldstr "Color.white not found"
			IL_02f5: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)

			IL_02fa: leave.s IL_0316
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_02fc: stloc.s 13
			IL_02fe: ldstr "Color.white: "
			IL_0303: ldloc.s 13
			IL_0305: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_030a: call string [System.Runtime]System.String::Concat(string, string)
			IL_030f: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_0314: leave.s IL_0316
		} // end handler

		IL_0316: ret
	} // end of method IconFallbackFix::Resolve

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.FieldInfo Field (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x3498
		// Header size: 12
		// Code size: 43 (0x2b)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.FieldInfo
		)

		IL_0000: ldarg.0
		IL_0001: stloc.0
		IL_0002: br.s IL_0020
		// loop start (head: IL_0020)
			IL_0004: ldloc.0
			IL_0005: ldarg.1
			IL_0006: ldc.i4.s 52
			IL_0008: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_000d: stloc.1
			IL_000e: ldloc.1
			IL_000f: ldnull
			IL_0010: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0015: brfalse.s IL_0019

			IL_0017: ldloc.1
			IL_0018: ret

			IL_0019: ldloc.0
			IL_001a: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_001f: stloc.0

			IL_0020: ldloc.0
			IL_0021: ldnull
			IL_0022: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0027: brtrue.s IL_0004
		// end loop

		IL_0029: ldnull
		IL_002a: ret
	} // end of method IconFallbackFix::Field

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.PropertyInfo Prop (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x34d0
		// Header size: 12
		// Code size: 52 (0x34)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.PropertyInfo
		)

		IL_0000: ldarg.0
		IL_0001: stloc.0
		IL_0002: br.s IL_0029
		// loop start (head: IL_0029)
			IL_0004: ldloc.0
			IL_0005: ldarg.1
			IL_0006: ldc.i4.s 52
			IL_0008: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo [System.Runtime]System.Type::GetProperty(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_000d: stloc.1
			IL_000e: ldloc.1
			IL_000f: ldnull
			IL_0010: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_0015: brfalse.s IL_0022

			IL_0017: ldloc.1
			IL_0018: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
			IL_001d: ldlen
			IL_001e: brtrue.s IL_0022

			IL_0020: ldloc.1
			IL_0021: ret

			IL_0022: ldloc.0
			IL_0023: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_0028: stloc.0

			IL_0029: ldloc.0
			IL_002a: ldnull
			IL_002b: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0030: brtrue.s IL_0004
		// end loop

		IL_0032: ldnull
		IL_0033: ret
	} // end of method IconFallbackFix::Prop

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.ParameterInfo ByRefParam (
			class [System.Runtime]System.Reflection.ParameterInfo[] ps,
			string typeName,
			string preferredName
		) cil managed 
	{
		// Method begins at RVA 0x3510
		// Header size: 12
		// Code size: 99 (0x63)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Reflection.ParameterInfo,
			[1] int32,
			[2] class [System.Runtime]System.Type,
			[3] class [System.Runtime]System.Type
		)

		IL_0000: ldnull
		IL_0001: stloc.0
		IL_0002: ldc.i4.0
		IL_0003: stloc.1
		IL_0004: br.s IL_005b
		// loop start (head: IL_005b)
			IL_0006: ldarg.0
			IL_0007: ldloc.1
			IL_0008: ldelem.ref
			IL_0009: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_000e: stloc.2
			IL_000f: ldloc.2
			IL_0010: callvirt instance bool [System.Runtime]System.Type::get_IsByRef()
			IL_0015: brfalse.s IL_0057

			IL_0017: ldnull
			IL_0018: stloc.3
			.try
			{
				IL_0019: ldloc.2
				IL_001a: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::GetElementType()
				IL_001f: stloc.3
				IL_0020: leave.s IL_0025
			} // end .try
			catch [System.Runtime]System.Object
			{
				IL_0022: pop
				IL_0023: leave.s IL_0025
			} // end handler

			IL_0025: ldloc.3
			IL_0026: ldnull
			IL_0027: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_002c: brtrue.s IL_0057

			IL_002e: ldloc.3
			IL_002f: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0034: ldarg.1
			IL_0035: call bool [System.Runtime]System.String::op_Inequality(string, string)
			IL_003a: brtrue.s IL_0057

			IL_003c: ldarg.0
			IL_003d: ldloc.1
			IL_003e: ldelem.ref
			IL_003f: callvirt instance string [System.Runtime]System.Reflection.ParameterInfo::get_Name()
			IL_0044: ldarg.2
			IL_0045: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_004a: brfalse.s IL_0050

			IL_004c: ldarg.0
			IL_004d: ldloc.1
			IL_004e: ldelem.ref
			IL_004f: ret

			IL_0050: ldloc.0
			IL_0051: brtrue.s IL_0057

			IL_0053: ldarg.0
			IL_0054: ldloc.1
			IL_0055: ldelem.ref
			IL_0056: stloc.0

			IL_0057: ldloc.1
			IL_0058: ldc.i4.1
			IL_0059: add
			IL_005a: stloc.1

			IL_005b: ldloc.1
			IL_005c: ldarg.0
			IL_005d: ldlen
			IL_005e: conv.i4
			IL_005f: blt.s IL_0006
		// end loop

		IL_0061: ldloc.0
		IL_0062: ret
	} // end of method IconFallbackFix::ByRefParam

	.method private hidebysig static 
		string Signature (
			class [System.Runtime]System.Reflection.MethodInfo m
		) cil managed 
	{
		// Method begins at RVA 0x3590
		// Header size: 12
		// Code size: 85 (0x55)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Reflection.ParameterInfo[],
			[1] string,
			[2] int32
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
		IL_0006: stloc.0
		IL_0007: ldarg.0
		IL_0008: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_000d: ldstr "("
		IL_0012: call string [System.Runtime]System.String::Concat(string, string)
		IL_0017: stloc.1
		IL_0018: ldc.i4.0
		IL_0019: stloc.2
		IL_001a: br.s IL_0043
		// loop start (head: IL_0043)
			IL_001c: ldloc.2
			IL_001d: brfalse.s IL_002b

			IL_001f: ldloc.1
			IL_0020: ldstr ", "
			IL_0025: call string [System.Runtime]System.String::Concat(string, string)
			IL_002a: stloc.1

			IL_002b: ldloc.1
			IL_002c: ldloc.0
			IL_002d: ldloc.2
			IL_002e: ldelem.ref
			IL_002f: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_0034: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0039: call string [System.Runtime]System.String::Concat(string, string)
			IL_003e: stloc.1
			IL_003f: ldloc.2
			IL_0040: ldc.i4.1
			IL_0041: add
			IL_0042: stloc.2

			IL_0043: ldloc.2
			IL_0044: ldloc.0
			IL_0045: ldlen
			IL_0046: conv.i4
			IL_0047: blt.s IL_001c
		// end loop

		IL_0049: ldloc.1
		IL_004a: ldstr ")"
		IL_004f: call string [System.Runtime]System.String::Concat(string, string)
		IL_0054: ret
	} // end of method IconFallbackFix::Signature

	.method assembly hidebysig static 
		void Install () cil managed 
	{
		// Method begins at RVA 0x35f4
		// Header size: 12
		// Code size: 698 (0x2ba)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.MethodInfo,
			[2] class [System.Runtime]System.Reflection.MethodInfo,
			[3] class ['0Harmony']HarmonyLib.Harmony,
			[4] int32,
			[5] int32,
			[6] class [System.Runtime]System.Reflection.MethodInfo[],
			[7] int32,
			[8] class [System.Runtime]System.Reflection.MethodInfo,
			[9] class [System.Runtime]System.Reflection.ParameterInfo[],
			[10] bool,
			[11] class [System.Runtime]System.Reflection.ParameterInfo,
			[12] class [System.Runtime]System.Reflection.ParameterInfo,
			[13] int32,
			[14] class [System.Runtime]System.Reflection.MethodInfo,
			[15] class [System.Runtime]System.Exception,
			[16] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldsfld bool AgentTouchFix.IconFallbackFix::_off
			IL_0005: brfalse.s IL_000c

			IL_0007: leave IL_02b9

			IL_000c: ldstr "Verse.Widgets"
			IL_0011: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_0016: stloc.0
			IL_0017: ldloc.0
			IL_0018: ldnull
			IL_0019: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_001e: brfalse.s IL_002f

			IL_0020: ldstr "iconfallback: Verse.Widgets not found"
			IL_0025: call void AgentTouchFix.Refl::Warn(string)
			IL_002a: leave IL_02b9

			IL_002f: call void AgentTouchFix.IconFallbackFix::Resolve()
			IL_0034: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
			IL_0039: ldnull
			IL_003a: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_003f: brfalse.s IL_0050

			IL_0041: ldstr "iconfallback: Verse.ThingDef not found"
			IL_0046: call void AgentTouchFix.Refl::Warn(string)
			IL_004b: leave IL_02b9

			IL_0050: ldtoken AgentTouchFix.IconFallbackFix
			IL_0055: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_005a: ldstr "PostfixThing"
			IL_005f: ldc.i4.s 40
			IL_0061: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0066: stloc.1
			IL_0067: ldtoken AgentTouchFix.IconFallbackFix
			IL_006c: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0071: ldstr "PostfixDef"
			IL_0076: ldc.i4.s 40
			IL_0078: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_007d: stloc.2
			IL_007e: ldstr "sleepsheep.waylith.agenttouchfix.iconfallback"
			IL_0083: newobj instance void ['0Harmony']HarmonyLib.Harmony::.ctor(string)
			IL_0088: stloc.3
			IL_0089: ldc.i4.0
			IL_008a: stloc.s 4
			IL_008c: ldc.i4.0
			IL_008d: stloc.s 5
			IL_008f: ldloc.0
			IL_0090: ldc.i4.s 24
			IL_0092: callvirt instance class [System.Runtime]System.Reflection.MethodInfo[] [System.Runtime]System.Type::GetMethods(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0097: stloc.s 6
			IL_0099: ldc.i4.0
			IL_009a: stloc.s 7
			IL_009c: br IL_023a
			// loop start (head: IL_023a)
				IL_00a1: ldloc.s 6
				IL_00a3: ldloc.s 7
				IL_00a5: ldelem.ref
				IL_00a6: stloc.s 8
				IL_00a8: ldloc.s 8
				IL_00aa: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_00af: ldstr "GetIconFor"
				IL_00b4: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_00b9: brtrue IL_0234

				IL_00be: ldloc.s 5
				IL_00c0: ldc.i4.1
				IL_00c1: add
				IL_00c2: stloc.s 5
				IL_00c4: ldloc.s 8
				IL_00c6: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
				IL_00cb: stloc.s 9
				IL_00cd: ldloc.s 9
				IL_00cf: ldlen
				IL_00d0: brfalse IL_0234

				IL_00d5: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingType
				IL_00da: ldnull
				IL_00db: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_00e0: brfalse.s IL_00f7

				IL_00e2: ldloc.s 9
				IL_00e4: ldc.i4.0
				IL_00e5: ldelem.ref
				IL_00e6: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
				IL_00eb: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingType
				IL_00f0: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_00f5: br.s IL_00f8

				IL_00f7: ldc.i4.0

				IL_00f8: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
				IL_00fd: ldnull
				IL_00fe: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_0103: brfalse.s IL_011a

				IL_0105: ldloc.s 9
				IL_0107: ldc.i4.0
				IL_0108: ldelem.ref
				IL_0109: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
				IL_010e: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFallbackFix::_thingDefType
				IL_0113: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_0118: br.s IL_011b

				IL_011a: ldc.i4.0

				IL_011b: stloc.s 10
				IL_011d: ldloc.s 9
				IL_011f: ldstr "Material"
				IL_0124: ldstr "material"
				IL_0129: call class [System.Runtime]System.Reflection.ParameterInfo AgentTouchFix.IconFallbackFix::ByRefParam(class [System.Runtime]System.Reflection.ParameterInfo[], string, string)
				IL_012e: stloc.s 11
				IL_0130: ldloc.s 9
				IL_0132: ldstr "Color"
				IL_0137: ldstr "color"
				IL_013c: call class [System.Runtime]System.Reflection.ParameterInfo AgentTouchFix.IconFallbackFix::ByRefParam(class [System.Runtime]System.Reflection.ParameterInfo[], string, string)
				IL_0141: stloc.s 12
				IL_0143: ldloc.s 10
				IL_0145: ldloc.s 11
				IL_0147: ldnull
				IL_0148: cgt.un
				IL_014a: ldloc.s 12
				IL_014c: ldnull
				IL_014d: cgt.un
				IL_014f: call int32 AgentTouchFix.MemberChoice::GetIconFor(bool, bool, bool, bool)
				IL_0154: stloc.s 13
				IL_0156: ldloc.s 13
				IL_0158: brtrue.s IL_017a

				IL_015a: ldstr "iconfallback: skipped "
				IL_015f: ldloc.s 8
				IL_0161: call string AgentTouchFix.IconFallbackFix::Signature(class [System.Runtime]System.Reflection.MethodInfo)
				IL_0166: ldstr " (not an icon-material entry point)"
				IL_016b: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_0170: call void AgentTouchFix.Refl::Info(string)
				IL_0175: br IL_0234

				IL_017a: nop
				.try
				{
					IL_017b: ldloc.s 13
					IL_017d: ldc.i4.1
					IL_017e: beq.s IL_01a7

					IL_0180: ldloc.2
					IL_0181: ldc.i4.2
					IL_0182: newarr [System.Runtime]System.Type
					IL_0187: dup
					IL_0188: ldc.i4.0
					IL_0189: ldloc.s 8
					IL_018b: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MethodInfo::get_ReturnType()
					IL_0190: stelem.ref
					IL_0191: dup
					IL_0192: ldc.i4.1
					IL_0193: ldloc.s 11
					IL_0195: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
					IL_019a: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::GetElementType()
					IL_019f: stelem.ref
					IL_01a0: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.MethodInfo::MakeGenericMethod(class [System.Runtime]System.Type[])
					IL_01a5: br.s IL_01db

					IL_01a7: ldloc.1
					IL_01a8: ldc.i4.3
					IL_01a9: newarr [System.Runtime]System.Type
					IL_01ae: dup
					IL_01af: ldc.i4.0
					IL_01b0: ldloc.s 8
					IL_01b2: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MethodInfo::get_ReturnType()
					IL_01b7: stelem.ref
					IL_01b8: dup
					IL_01b9: ldc.i4.1
					IL_01ba: ldloc.s 11
					IL_01bc: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
					IL_01c1: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::GetElementType()
					IL_01c6: stelem.ref
					IL_01c7: dup
					IL_01c8: ldc.i4.2
					IL_01c9: ldloc.s 12
					IL_01cb: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
					IL_01d0: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::GetElementType()
					IL_01d5: stelem.ref
					IL_01d6: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.MethodInfo::MakeGenericMethod(class [System.Runtime]System.Type[])

					IL_01db: stloc.s 14
					IL_01dd: ldloc.3
					IL_01de: ldloc.s 8
					IL_01e0: ldnull
					IL_01e1: ldloc.s 14
					IL_01e3: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
					IL_01e8: ldnull
					IL_01e9: ldnull
					IL_01ea: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
					IL_01ef: pop
					IL_01f0: ldloc.s 4
					IL_01f2: ldc.i4.1
					IL_01f3: add
					IL_01f4: stloc.s 4
					IL_01f6: ldstr "iconfallback: patched "
					IL_01fb: ldloc.s 8
					IL_01fd: call string AgentTouchFix.IconFallbackFix::Signature(class [System.Runtime]System.Reflection.MethodInfo)
					IL_0202: call string [System.Runtime]System.String::Concat(string, string)
					IL_0207: call void AgentTouchFix.Refl::Info(string)
					IL_020c: leave.s IL_0234
				} // end .try
				catch [System.Runtime]System.Exception
				{
					IL_020e: stloc.s 15
					IL_0210: ldstr "iconfallback: "
					IL_0215: ldloc.s 8
					IL_0217: call string AgentTouchFix.IconFallbackFix::Signature(class [System.Runtime]System.Reflection.MethodInfo)
					IL_021c: ldstr " not patched: "
					IL_0221: ldloc.s 15
					IL_0223: callvirt instance string [System.Runtime]System.Exception::get_Message()
					IL_0228: call string [System.Runtime]System.String::Concat(string, string, string, string)
					IL_022d: call void AgentTouchFix.Refl::Warn(string)
					IL_0232: leave.s IL_0234
				} // end handler

				IL_0234: ldloc.s 7
				IL_0236: ldc.i4.1
				IL_0237: add
				IL_0238: stloc.s 7

				IL_023a: ldloc.s 7
				IL_023c: ldloc.s 6
				IL_023e: ldlen
				IL_023f: conv.i4
				IL_0240: blt IL_00a1
			// end loop

			IL_0245: ldstr "iconfallback: patched "
			IL_024a: ldloca.s 4
			IL_024c: call instance string [System.Runtime]System.Int32::ToString()
			IL_0251: ldstr " GetIconFor overload(s)"
			IL_0256: ldloc.s 4
			IL_0258: ldc.i4.2
			IL_0259: beq.s IL_0273

			IL_025b: ldstr " (expected 2 of "
			IL_0260: ldloca.s 5
			IL_0262: call instance string [System.Runtime]System.Int32::ToString()
			IL_0267: ldstr ")"
			IL_026c: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0271: br.s IL_0278

			IL_0273: ldstr ""

			IL_0278: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_027d: call void AgentTouchFix.Refl::Info(string)
			IL_0282: ldloc.s 4
			IL_0284: ldc.i4.2
			IL_0285: beq.s IL_029d

			IL_0287: ldstr "iconfallback: expected 2 GetIconFor overloads, patched "
			IL_028c: ldloca.s 4
			IL_028e: call instance string [System.Runtime]System.Int32::ToString()
			IL_0293: call string [System.Runtime]System.String::Concat(string, string)
			IL_0298: call void AgentTouchFix.Refl::Warn(string)

			IL_029d: leave.s IL_02b9
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_029f: stloc.s 16
			IL_02a1: ldstr "install: "
			IL_02a6: ldloc.s 16
			IL_02a8: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_02ad: call string [System.Runtime]System.String::Concat(string, string)
			IL_02b2: call void AgentTouchFix.IconFallbackFix::WarnOnce(string)
			IL_02b7: leave.s IL_02b9
		} // end handler

		IL_02b9: ret
	} // end of method IconFallbackFix::Install

} // end of class AgentTouchFix.IconFallbackFix

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.IconFieldFix
	extends [System.Runtime]System.Object
{
	// Nested Types
	.class nested private auto ansi sealed beforefieldinit ReferenceEqualityComparer
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<object>
	{
		// Fields
		.field assembly static initonly class AgentTouchFix.IconFieldFix/ReferenceEqualityComparer Instance

		// Methods
		.method private final hidebysig newslot virtual 
			instance bool 'System.Collections.Generic.IEqualityComparer<System.Object>.Equals' (
				object a,
				object b
			) cil managed 
		{
			.override method instance bool class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<object>::Equals(!0, !0)
			// Method begins at RVA 0x6c7a
			// Header size: 1
			// Code size: 5 (0x5)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldarg.2
			IL_0002: ceq
			IL_0004: ret
		} // end of method ReferenceEqualityComparer::'System.Collections.Generic.IEqualityComparer<System.Object>.Equals'

		.method private final hidebysig newslot virtual 
			instance int32 'System.Collections.Generic.IEqualityComparer<System.Object>.GetHashCode' (
				object o
			) cil managed 
		{
			.override method instance int32 class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<object>::GetHashCode(!0)
			// Method begins at RVA 0x6c80
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: call int32 [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::GetHashCode(object)
			IL_0006: ret
		} // end of method ReferenceEqualityComparer::'System.Collections.Generic.IEqualityComparer<System.Object>.GetHashCode'

		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x6c88
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method ReferenceEqualityComparer::.ctor

		.method private hidebysig specialname rtspecialname static 
			void .cctor () cil managed 
		{
			// Method begins at RVA 0x6c90
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void AgentTouchFix.IconFieldFix/ReferenceEqualityComparer::.ctor()
			IL_0005: stsfld class AgentTouchFix.IconFieldFix/ReferenceEqualityComparer AgentTouchFix.IconFieldFix/ReferenceEqualityComparer::Instance
			IL_000a: ret
		} // end of method ReferenceEqualityComparer::.cctor

	} // end of class ReferenceEqualityComparer


	// Fields
	.field private static literal int32 DoneCap = int32(4096)
	.field private static literal int32 NameCap = int32(512)
	.field private static int32 _filled
	.field private static int32 _cleared
	.field private static int32 _warned
	.field private static class AgentTouchFix.Member _mIcon
	.field private static class AgentTouchFix.Member _mMat
	.field private static class AgentTouchFix.Member _mGraphic
	.field private static class AgentTouchFix.Member _mGraphicData
	.field private static class AgentTouchFix.Member _mTexPath
	.field private static class AgentTouchFix.Member _mPath
	.field private static class AgentTouchFix.Member _mDefName
	.field private static class [System.Runtime]System.Type _defType
	.field private static class [System.Runtime]System.Type _badTexType
	.field private static object _badTex
	.field private static class [System.Runtime]System.Reflection.MethodInfo _finder
	.field private static string _mode
	.field private static initonly class [System.Collections]System.Collections.Generic.HashSet`1<object> _done
	.field private static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<object, string> _names
	.field private static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Runtime]System.Reflection.PropertyInfo> _nameProp
	.field private static int32 _nextProbe
	.field private static bool _probeOff
	.field private static bool _probeSeen
	.field private static object _sentinel
	.field private static class [System.Runtime]System.Reflection.MethodInfo _defDbGet

	// Methods
	.method assembly hidebysig static 
		void Init (
			string mode
		) cil managed 
	{
		// Method begins at RVA 0x38f0
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0006: brtrue.s IL_0015

		IL_0008: ldarg.0
		IL_0009: callvirt instance string [System.Runtime]System.String::Trim()
		IL_000e: callvirt instance string [System.Runtime]System.String::ToLowerInvariant()
		IL_0013: br.s IL_001a

		IL_0015: ldstr "plain"

		IL_001a: stsfld string AgentTouchFix.IconFieldFix::_mode
		IL_001f: ret
	} // end of method IconFieldFix::Init

	.method assembly hidebysig static 
		void Prefix (
			object[] __args
		) cil managed 
	{
		.custom instance void ['0Harmony']HarmonyLib.HarmonyPriority::.ctor(int32) = (
			01 00 c8 00 00 00 00 00
		)
		// Method begins at RVA 0x3914
		// Header size: 12
		// Code size: 356 (0x164)
		.maxstack 4
		.locals init (
			[0] object,
			[1] object,
			[2] object,
			[3] bool,
			[4] object,
			[5] object,
			[6] string
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: brfalse.s IL_0009

			IL_0003: ldarg.0
			IL_0004: ldlen
			IL_0005: conv.i4
			IL_0006: ldc.i4.2
			IL_0007: bge.s IL_000e

			IL_0009: leave IL_0163

			IL_000e: ldarg.0
			IL_000f: ldc.i4.1
			IL_0010: ldelem.ref
			IL_0011: stloc.0
			IL_0012: ldloc.0
			IL_0013: brtrue.s IL_001a

			IL_0015: leave IL_0163

			IL_001a: call int32 [System.Runtime]System.Environment::get_TickCount()
			IL_001f: ldsfld int32 AgentTouchFix.IconFieldFix::_nextProbe
			IL_0024: sub
			IL_0025: ldc.i4.0
			IL_0026: blt.s IL_002d

			IL_0028: call void AgentTouchFix.IconFieldFix::Probe()

			IL_002d: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<object> AgentTouchFix.IconFieldFix::_done
			IL_0032: ldloc.0
			IL_0033: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<object>::Contains(!0)
			IL_0038: brfalse.s IL_003f

			IL_003a: leave IL_0163

			IL_003f: ldloc.0
			IL_0040: stloc.1
			IL_0041: ldloc.0
			IL_0042: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_0047: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_004c: ldstr "ThingDef"
			IL_0051: call bool [System.Runtime]System.String::op_Inequality(string, string)
			IL_0056: brfalse.s IL_008d

			IL_0058: ldloc.0
			IL_0059: ldstr "def"
			IL_005e: call object AgentTouchFix.IconFieldFix::Prop(object, string)
			IL_0063: stloc.s 4
			IL_0065: ldloc.s 4
			IL_0067: brfalse.s IL_0071

			IL_0069: ldloc.s 4
			IL_006b: ldloc.0
			IL_006c: beq.s IL_0071

			IL_006e: ldloc.s 4
			IL_0070: stloc.1

			IL_0071: ldloc.1
			IL_0072: ldloc.0
			IL_0073: beq.s IL_008d

			IL_0075: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<object> AgentTouchFix.IconFieldFix::_done
			IL_007a: ldloc.1
			IL_007b: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<object>::Contains(!0)
			IL_0080: brfalse.s IL_008d

			IL_0082: ldloc.0
			IL_0083: call void AgentTouchFix.IconFieldFix::Remember(object)
			IL_0088: leave IL_0163

			IL_008d: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_defType
			IL_0092: ldloc.1
			IL_0093: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_0098: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_009d: brfalse.s IL_00aa

			IL_009f: ldloc.1
			IL_00a0: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_00a5: call void AgentTouchFix.IconFieldFix::Resolve(class [System.Runtime]System.Type)

			IL_00aa: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
			IL_00af: brtrue.s IL_00b6

			IL_00b1: leave IL_0163

			IL_00b6: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
			IL_00bb: ldloc.1
			IL_00bc: callvirt instance object AgentTouchFix.Member::Get(object)
			IL_00c1: stloc.2
			IL_00c2: ldloc.2
			IL_00c3: brfalse.s IL_00d0

			IL_00c5: ldloc.2
			IL_00c6: call bool AgentTouchFix.IconFieldFix::IsBad(object)
			IL_00cb: ldc.i4.0
			IL_00cc: ceq
			IL_00ce: br.s IL_00d1

			IL_00d0: ldc.i4.0

			IL_00d1: stloc.3
			IL_00d2: ldloc.3
			IL_00d3: brtrue.s IL_00dc

			IL_00d5: ldloc.1
			IL_00d6: call bool AgentTouchFix.IconFieldFix::Fill(object)
			IL_00db: stloc.3

			IL_00dc: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mMat
			IL_00e1: brfalse.s IL_0142

			IL_00e3: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mMat
			IL_00e8: ldloc.1
			IL_00e9: callvirt instance object AgentTouchFix.Member::Get(object)
			IL_00ee: stloc.s 5
			IL_00f0: ldloc.s 5
			IL_00f2: brfalse.s IL_0142

			IL_00f4: ldloc.s 5
			IL_00f6: call string AgentTouchFix.IconFieldFix::NameOf(object)
			IL_00fb: stloc.s 6
			IL_00fd: ldloc.s 6
			IL_00ff: ldsfld string AgentTouchFix.IconFieldFix::_mode
			IL_0104: call bool AgentTouchFix.IconPath::UsePlain(string, string)
			IL_0109: brfalse.s IL_0142

			IL_010b: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mMat
			IL_0110: ldloc.1
			IL_0111: ldnull
			IL_0112: callvirt instance bool AgentTouchFix.Member::Set(object, object)
			IL_0117: brfalse.s IL_0142

			IL_0119: ldsflda int32 AgentTouchFix.IconFieldFix::_cleared
			IL_011e: call int32 [System.Threading]System.Threading.Interlocked::Increment(int32&)
			IL_0123: ldc.i4.5
			IL_0124: bgt.s IL_0142

			IL_0126: ldstr "drawfix: dropped icon material '"
			IL_012b: ldloc.s 6
			IL_012d: ldstr "' on "
			IL_0132: ldloc.1
			IL_0133: call string AgentTouchFix.IconFieldFix::DefName(object)
			IL_0138: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_013d: call void AgentTouchFix.Refl::Info(string)

			IL_0142: ldloc.3
			IL_0143: brfalse.s IL_0155

			IL_0145: ldloc.1
			IL_0146: call void AgentTouchFix.IconFieldFix::Remember(object)
			IL_014b: ldloc.1
			IL_014c: ldloc.0
			IL_014d: beq.s IL_0155

			IL_014f: ldloc.0
			IL_0150: call void AgentTouchFix.IconFieldFix::Remember(object)

			IL_0155: leave.s IL_0163
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0157: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_015c: call void AgentTouchFix.IconFieldFix::WarnOnce(string)
			IL_0161: leave.s IL_0163
		} // end handler

		IL_0163: ret
	} // end of method IconFieldFix::Prefix

	.method private hidebysig static 
		void Remember (
			object def
		) cil managed 
	{
		// Method begins at RVA 0x3aa0
		// Header size: 1
		// Code size: 40 (0x28)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<object> AgentTouchFix.IconFieldFix::_done
		IL_0005: callvirt instance int32 class [System.Collections]System.Collections.Generic.HashSet`1<object>::get_Count()
		IL_000a: ldc.i4 4096
		IL_000f: blt.s IL_001b

		IL_0011: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<object> AgentTouchFix.IconFieldFix::_done
		IL_0016: callvirt instance void class [System.Collections]System.Collections.Generic.HashSet`1<object>::Clear()

		IL_001b: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<object> AgentTouchFix.IconFieldFix::_done
		IL_0020: ldarg.0
		IL_0021: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<object>::Add(!0)
		IL_0026: pop
		IL_0027: ret
	} // end of method IconFieldFix::Remember

	.method private hidebysig static 
		bool Fill (
			object def
		) cil managed 
	{
		// Method begins at RVA 0x3acc
		// Header size: 12
		// Code size: 285 (0x11d)
		.maxstack 4
		.locals init (
			[0] object,
			[1] string,
			[2] object,
			[3] int32,
			[4] object
		)

		IL_0000: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphic
		IL_0005: brfalse.s IL_0014

		IL_0007: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphic
		IL_000c: ldarg.0
		IL_000d: callvirt instance object AgentTouchFix.Member::Get(object)
		IL_0012: br.s IL_0015

		IL_0014: ldnull

		IL_0015: stloc.0
		IL_0016: ldnull
		IL_0017: stloc.1
		IL_0018: ldloc.0
		IL_0019: brfalse.s IL_0033

		IL_001b: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mPath
		IL_0020: brfalse.s IL_0033

		IL_0022: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mPath
		IL_0027: ldloc.0
		IL_0028: callvirt instance object AgentTouchFix.Member::Get(object)
		IL_002d: isinst [System.Runtime]System.String
		IL_0032: stloc.1

		IL_0033: ldloc.1
		IL_0034: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0039: brfalse.s IL_006c

		IL_003b: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphicData
		IL_0040: brfalse.s IL_006c

		IL_0042: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mTexPath
		IL_0047: brfalse.s IL_006c

		IL_0049: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphicData
		IL_004e: ldarg.0
		IL_004f: callvirt instance object AgentTouchFix.Member::Get(object)
		IL_0054: stloc.s 4
		IL_0056: ldloc.s 4
		IL_0058: brfalse.s IL_006c

		IL_005a: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mTexPath
		IL_005f: ldloc.s 4
		IL_0061: callvirt instance object AgentTouchFix.Member::Get(object)
		IL_0066: isinst [System.Runtime]System.String
		IL_006b: stloc.1

		IL_006c: ldloc.1
		IL_006d: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0072: brfalse.s IL_0076

		IL_0074: ldc.i4.0
		IL_0075: ret

		IL_0076: ldloc.1
		IL_0077: call object AgentTouchFix.IconFieldFix::Load(string)
		IL_007c: stloc.2
		IL_007d: ldloc.2
		IL_007e: brtrue.s IL_0091

		IL_0080: ldloc.1
		IL_0081: ldstr "_south"
		IL_0086: call string [System.Runtime]System.String::Concat(string, string)
		IL_008b: call object AgentTouchFix.IconFieldFix::Load(string)
		IL_0090: stloc.2

		IL_0091: ldloc.2
		IL_0092: brtrue.s IL_0096

		IL_0094: ldc.i4.0
		IL_0095: ret

		IL_0096: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_009b: ldarg.0
		IL_009c: ldloc.2
		IL_009d: callvirt instance bool AgentTouchFix.Member::Set(object, object)
		IL_00a2: brtrue.s IL_00ce

		IL_00a4: ldstr "uiIcon is not writable ("
		IL_00a9: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_00ae: callvirt instance string AgentTouchFix.Member::get_Kind()
		IL_00b3: ldstr " without a setter) on "
		IL_00b8: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_defType
		IL_00bd: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_00c2: call string [System.Runtime]System.String::Concat(string, string, string, string)
		IL_00c7: call void AgentTouchFix.IconFieldFix::WarnOnce(string)
		IL_00cc: ldc.i4.0
		IL_00cd: ret

		IL_00ce: ldsflda int32 AgentTouchFix.IconFieldFix::_filled
		IL_00d3: call int32 [System.Threading]System.Threading.Interlocked::Increment(int32&)
		IL_00d8: stloc.3
		IL_00d9: ldloc.3
		IL_00da: ldc.i4.5
		IL_00db: bgt.s IL_00fa

		IL_00dd: ldstr "drawfix: uiIcon <- "
		IL_00e2: ldloc.1
		IL_00e3: ldstr " on "
		IL_00e8: ldarg.0
		IL_00e9: call string AgentTouchFix.IconFieldFix::DefName(object)
		IL_00ee: call string [System.Runtime]System.String::Concat(string, string, string, string)
		IL_00f3: call void AgentTouchFix.Refl::Info(string)
		IL_00f8: br.s IL_011b

		IL_00fa: ldloc.3
		IL_00fb: ldc.i4.s 100
		IL_00fd: rem
		IL_00fe: brtrue.s IL_011b

		IL_0100: ldstr "drawfix: filled "
		IL_0105: ldloca.s 3
		IL_0107: call instance string [System.Runtime]System.Int32::ToString()
		IL_010c: ldstr " icons at draw time"
		IL_0111: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0116: call void AgentTouchFix.Refl::Info(string)

		IL_011b: ldc.i4.1
		IL_011c: ret
	} // end of method IconFieldFix::Fill

	.method private hidebysig static 
		object Load (
			string path
		) cil managed 
	{
		// Method begins at RVA 0x3bf8
		// Header size: 12
		// Code size: 56 (0x38)
		.maxstack 6
		.locals init (
			[0] object
		)

		.try
		{
			IL_0000: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFieldFix::_finder
			IL_0005: ldnull
			IL_0006: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_000b: brtrue.s IL_002d

			IL_000d: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFieldFix::_finder
			IL_0012: ldnull
			IL_0013: ldc.i4.2
			IL_0014: newarr [System.Runtime]System.Object
			IL_0019: dup
			IL_001a: ldc.i4.0
			IL_001b: ldarg.0
			IL_001c: stelem.ref
			IL_001d: dup
			IL_001e: ldc.i4.1
			IL_001f: ldc.i4.0
			IL_0020: box [System.Runtime]System.Boolean
			IL_0025: stelem.ref
			IL_0026: callvirt instance object [System.Runtime]System.Reflection.MethodBase::Invoke(object, object[])
			IL_002b: br.s IL_002e

			IL_002d: ldnull

			IL_002e: stloc.0
			IL_002f: leave.s IL_0036
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0031: pop
			IL_0032: ldnull
			IL_0033: stloc.0
			IL_0034: leave.s IL_0036
		} // end handler

		IL_0036: ldloc.0
		IL_0037: ret
	} // end of method IconFieldFix::Load

	.method private hidebysig static 
		bool IsBad (
			object tex
		) cil managed 
	{
		// Method begins at RVA 0x3c4c
		// Header size: 1
		// Code size: 18 (0x12)
		.maxstack 8

		IL_0000: ldsfld object AgentTouchFix.IconFieldFix::_badTex
		IL_0005: brtrue.s IL_0009

		IL_0007: ldc.i4.0
		IL_0008: ret

		IL_0009: ldarg.0
		IL_000a: ldsfld object AgentTouchFix.IconFieldFix::_badTex
		IL_000f: ceq
		IL_0011: ret
	} // end of method IconFieldFix::IsBad

	.method private hidebysig static 
		string DefName (
			object def
		) cil managed 
	{
		// Method begins at RVA 0x3c5f
		// Header size: 1
		// Code size: 39 (0x27)
		.maxstack 8

		IL_0000: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mDefName
		IL_0005: brfalse.s IL_0021

		IL_0007: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mDefName
		IL_000c: ldarg.0
		IL_000d: callvirt instance object AgentTouchFix.Member::Get(object)
		IL_0012: isinst [System.Runtime]System.String
		IL_0017: dup
		IL_0018: brtrue.s IL_0026

		IL_001a: pop
		IL_001b: ldstr "?"
		IL_0020: ret

		IL_0021: ldstr "?"

		IL_0026: ret
	} // end of method IconFieldFix::DefName

	.method private hidebysig static 
		string NameOf (
			object mat
		) cil managed 
	{
		// Method begins at RVA 0x3c88
		// Header size: 12
		// Code size: 65 (0x41)
		.maxstack 3
		.locals init (
			[0] string
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<object, string> AgentTouchFix.IconFieldFix::_names
		IL_0005: ldarg.0
		IL_0006: ldloca.s 0
		IL_0008: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<object, string>::TryGetValue(!0, !1&)
		IL_000d: brfalse.s IL_0011

		IL_000f: ldloc.0
		IL_0010: ret

		IL_0011: ldarg.0
		IL_0012: call string AgentTouchFix.IconFieldFix::ReadName(object)
		IL_0017: stloc.0
		IL_0018: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<object, string> AgentTouchFix.IconFieldFix::_names
		IL_001d: callvirt instance int32 class [System.Collections]System.Collections.Generic.Dictionary`2<object, string>::get_Count()
		IL_0022: ldc.i4 512
		IL_0027: blt.s IL_0033

		IL_0029: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<object, string> AgentTouchFix.IconFieldFix::_names
		IL_002e: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<object, string>::Clear()

		IL_0033: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<object, string> AgentTouchFix.IconFieldFix::_names
		IL_0038: ldarg.0
		IL_0039: ldloc.0
		IL_003a: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<object, string>::set_Item(!0, !1)
		IL_003f: ldloc.0
		IL_0040: ret
	} // end of method IconFieldFix::NameOf

	.method private hidebysig static 
		string ReadName (
			object mat
		) cil managed 
	{
		// Method begins at RVA 0x3cd8
		// Header size: 12
		// Code size: 134 (0x86)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.PropertyInfo,
			[2] class [System.Runtime]System.Reflection.PropertyInfo[],
			[3] int32,
			[4] class [System.Runtime]System.Reflection.PropertyInfo,
			[5] string
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_0006: stloc.0
			IL_0007: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Runtime]System.Reflection.PropertyInfo> AgentTouchFix.IconFieldFix::_nameProp
			IL_000c: ldloc.0
			IL_000d: ldloca.s 1
			IL_000f: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Runtime]System.Reflection.PropertyInfo>::TryGetValue(!0, !1&)
			IL_0014: brtrue.s IL_0060

			IL_0016: ldloc.0
			IL_0017: ldc.i4.s 20
			IL_0019: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo[] [System.Runtime]System.Type::GetProperties(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_001e: stloc.2
			IL_001f: ldc.i4.0
			IL_0020: stloc.3
			IL_0021: br.s IL_004e
			// loop start (head: IL_004e)
				IL_0023: ldloc.2
				IL_0024: ldloc.3
				IL_0025: ldelem.ref
				IL_0026: stloc.s 4
				IL_0028: ldloc.s 4
				IL_002a: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_002f: ldstr "name"
				IL_0034: call bool [System.Runtime]System.String::op_Equality(string, string)
				IL_0039: brfalse.s IL_004a

				IL_003b: ldloc.s 4
				IL_003d: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
				IL_0042: ldlen
				IL_0043: brtrue.s IL_004a

				IL_0045: ldloc.s 4
				IL_0047: stloc.1
				IL_0048: br.s IL_0054

				IL_004a: ldloc.3
				IL_004b: ldc.i4.1
				IL_004c: add
				IL_004d: stloc.3

				IL_004e: ldloc.3
				IL_004f: ldloc.2
				IL_0050: ldlen
				IL_0051: conv.i4
				IL_0052: blt.s IL_0023
			// end loop

			IL_0054: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Runtime]System.Reflection.PropertyInfo> AgentTouchFix.IconFieldFix::_nameProp
			IL_0059: ldloc.0
			IL_005a: ldloc.1
			IL_005b: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Runtime]System.Reflection.PropertyInfo>::set_Item(!0, !1)

			IL_0060: ldloc.1
			IL_0061: ldnull
			IL_0062: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_0067: brtrue.s IL_0078

			IL_0069: ldloc.1
			IL_006a: ldarg.0
			IL_006b: ldnull
			IL_006c: callvirt instance object [System.Runtime]System.Reflection.PropertyInfo::GetValue(object, object[])
			IL_0071: isinst [System.Runtime]System.String
			IL_0076: br.s IL_0079

			IL_0078: ldnull

			IL_0079: stloc.s 5
			IL_007b: leave.s IL_0083
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_007d: pop
			IL_007e: ldnull
			IL_007f: stloc.s 5
			IL_0081: leave.s IL_0083
		} // end handler

		IL_0083: ldloc.s 5
		IL_0085: ret
	} // end of method IconFieldFix::ReadName

	.method private hidebysig static 
		void Resolve (
			class [System.Runtime]System.Type defType
		) cil managed 
	{
		// Method begins at RVA 0x3d7c
		// Header size: 12
		// Code size: 654 (0x28e)
		.maxstack 8
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Type,
			[2] class [System.Runtime]System.Reflection.FieldInfo,
			[3] class [System.Runtime]System.Type,
			[4] class [System.Runtime]System.Type,
			[5] class [System.Runtime]System.Exception
		)

		IL_0000: ldarg.0
		IL_0001: stsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_defType
		IL_0006: ldarg.0
		IL_0007: ldstr "uiIcon"
		IL_000c: ldc.i4.1
		IL_000d: ldc.i4.1
		IL_000e: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
		IL_0013: stsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_0018: ldarg.0
		IL_0019: ldstr "uiIconMaterial"
		IL_001e: ldc.i4.1
		IL_001f: ldc.i4.1
		IL_0020: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
		IL_0025: stsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mMat
		IL_002a: ldarg.0
		IL_002b: ldstr "graphic"
		IL_0030: ldc.i4.0
		IL_0031: ldc.i4.1
		IL_0032: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
		IL_0037: stsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphic
		IL_003c: ldarg.0
		IL_003d: ldstr "graphicData"
		IL_0042: ldc.i4.0
		IL_0043: ldc.i4.1
		IL_0044: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
		IL_0049: stsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphicData
		IL_004e: ldarg.0
		IL_004f: ldstr "defName"
		IL_0054: ldc.i4.0
		IL_0055: ldc.i4.1
		IL_0056: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
		IL_005b: stsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mDefName
		IL_0060: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_0065: brtrue.s IL_0083

		IL_0067: ldstr "drawfix: uiIcon neither a writable field nor a writable property on "
		IL_006c: ldarg.0
		IL_006d: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_0072: ldstr " - draw-time repair disabled"
		IL_0077: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_007c: call void AgentTouchFix.Refl::Warn(string)
		IL_0081: br.s IL_00f3

		IL_0083: ldc.i4.6
		IL_0084: newarr [System.Runtime]System.String
		IL_0089: dup
		IL_008a: ldc.i4.0
		IL_008b: ldstr "drawfix: uiIcon resolved as "
		IL_0090: stelem.ref
		IL_0091: dup
		IL_0092: ldc.i4.1
		IL_0093: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_0098: callvirt instance string AgentTouchFix.Member::get_Kind()
		IL_009d: stelem.ref
		IL_009e: dup
		IL_009f: ldc.i4.2
		IL_00a0: ldstr " on "
		IL_00a5: stelem.ref
		IL_00a6: dup
		IL_00a7: ldc.i4.3
		IL_00a8: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_00ad: callvirt instance string AgentTouchFix.Member::get_DeclaringTypeName()
		IL_00b2: stelem.ref
		IL_00b3: dup
		IL_00b4: ldc.i4.4
		IL_00b5: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_00ba: callvirt instance bool AgentTouchFix.Member::get_IsStatic()
		IL_00bf: brtrue.s IL_00c8

		IL_00c1: ldstr ""
		IL_00c6: br.s IL_00cd

		IL_00c8: ldstr " (static)"

		IL_00cd: stelem.ref
		IL_00ce: dup
		IL_00cf: ldc.i4.5
		IL_00d0: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mIcon
		IL_00d5: callvirt instance bool AgentTouchFix.Member::get_CanWrite()
		IL_00da: brtrue.s IL_00e3

		IL_00dc: ldstr " (read-only)"
		IL_00e1: br.s IL_00e8

		IL_00e3: ldstr " (writable)"

		IL_00e8: stelem.ref
		IL_00e9: call string [System.Runtime]System.String::Concat(string[])
		IL_00ee: call void AgentTouchFix.Refl::Info(string)

		IL_00f3: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mMat
		IL_00f8: brtrue.s IL_0116

		IL_00fa: ldstr "drawfix: uiIconMaterial not writable on "
		IL_00ff: ldarg.0
		IL_0100: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_0105: ldstr " - material drop disabled"
		IL_010a: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_010f: call void AgentTouchFix.Refl::Info(string)
		IL_0114: br.s IL_013e

		IL_0116: ldstr "drawfix: uiIconMaterial resolved as "
		IL_011b: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mMat
		IL_0120: callvirt instance string AgentTouchFix.Member::get_Kind()
		IL_0125: ldstr " on "
		IL_012a: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mMat
		IL_012f: callvirt instance string AgentTouchFix.Member::get_DeclaringTypeName()
		IL_0134: call string [System.Runtime]System.String::Concat(string, string, string, string)
		IL_0139: call void AgentTouchFix.Refl::Info(string)

		IL_013e: nop
		.try
		{
			IL_013f: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphicData
			IL_0144: brfalse.s IL_0152

			IL_0146: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphicData
			IL_014b: callvirt instance class [System.Runtime]System.Type AgentTouchFix.Member::get_ValueType()
			IL_0150: br.s IL_0153

			IL_0152: ldnull

			IL_0153: stloc.0
			IL_0154: ldloc.0
			IL_0155: ldnull
			IL_0156: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_015b: brfalse.s IL_016f

			IL_015d: ldloc.0
			IL_015e: ldstr "texPath"
			IL_0163: ldc.i4.0
			IL_0164: ldc.i4.1
			IL_0165: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
			IL_016a: stsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mTexPath

			IL_016f: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphic
			IL_0174: brfalse.s IL_0182

			IL_0176: ldsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mGraphic
			IL_017b: callvirt instance class [System.Runtime]System.Type AgentTouchFix.Member::get_ValueType()
			IL_0180: br.s IL_0183

			IL_0182: ldnull

			IL_0183: stloc.1
			IL_0184: ldloc.1
			IL_0185: ldnull
			IL_0186: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_018b: brfalse.s IL_019f

			IL_018d: ldloc.1
			IL_018e: ldstr "path"
			IL_0193: ldc.i4.0
			IL_0194: ldc.i4.1
			IL_0195: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
			IL_019a: stsfld class AgentTouchFix.Member AgentTouchFix.IconFieldFix::_mPath

			IL_019f: leave.s IL_01a4
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_01a1: pop
			IL_01a2: leave.s IL_01a4
		} // end handler

		IL_01a4: nop
		.try
		{
			IL_01a5: ldstr "Verse.BaseContent"
			IL_01aa: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_01af: stsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_badTexType
			IL_01b4: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_badTexType
			IL_01b9: ldnull
			IL_01ba: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_01bf: brfalse.s IL_01fd

			IL_01c1: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_badTexType
			IL_01c6: ldstr "BadTex"
			IL_01cb: ldc.i4.s 24
			IL_01cd: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_01d2: dup
			IL_01d3: brtrue.s IL_01e7

			IL_01d5: pop
			IL_01d6: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_badTexType
			IL_01db: ldstr "BadTex"
			IL_01e0: ldc.i4.s 40
			IL_01e2: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)

			IL_01e7: stloc.2
			IL_01e8: ldloc.2
			IL_01e9: ldnull
			IL_01ea: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_01ef: brfalse.s IL_01fd

			IL_01f1: ldloc.2
			IL_01f2: ldnull
			IL_01f3: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_01f8: stsfld object AgentTouchFix.IconFieldFix::_badTex

			IL_01fd: leave.s IL_0202
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_01ff: pop
			IL_0200: leave.s IL_0202
		} // end handler

		IL_0202: nop
		.try
		{
			IL_0203: ldstr "Verse.ContentFinder`1, Assembly-CSharp"
			IL_0208: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetType(string)
			IL_020d: stloc.3
			IL_020e: ldstr "Waylith.Rendering.Texture2D"
			IL_0213: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_0218: stloc.s 4
			IL_021a: ldloc.3
			IL_021b: ldnull
			IL_021c: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0221: brfalse.s IL_0271

			IL_0223: ldloc.s 4
			IL_0225: ldnull
			IL_0226: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_022b: brfalse.s IL_0271

			IL_022d: ldloc.3
			IL_022e: ldc.i4.1
			IL_022f: newarr [System.Runtime]System.Type
			IL_0234: dup
			IL_0235: ldc.i4.0
			IL_0236: ldloc.s 4
			IL_0238: stelem.ref
			IL_0239: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::MakeGenericType(class [System.Runtime]System.Type[])
			IL_023e: ldstr "Get"
			IL_0243: ldc.i4.s 24
			IL_0245: ldnull
			IL_0246: ldc.i4.2
			IL_0247: newarr [System.Runtime]System.Type
			IL_024c: dup
			IL_024d: ldc.i4.0
			IL_024e: ldtoken [System.Runtime]System.String
			IL_0253: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0258: stelem.ref
			IL_0259: dup
			IL_025a: ldc.i4.1
			IL_025b: ldtoken [System.Runtime]System.Boolean
			IL_0260: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0265: stelem.ref
			IL_0266: ldnull
			IL_0267: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags, class [System.Runtime]System.Reflection.Binder, class [System.Runtime]System.Type[], valuetype [System.Runtime]System.Reflection.ParameterModifier[])
			IL_026c: stsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFieldFix::_finder

			IL_0271: leave.s IL_028d
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0273: stloc.s 5
			IL_0275: ldstr "ContentFinder: "
			IL_027a: ldloc.s 5
			IL_027c: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0281: call string [System.Runtime]System.String::Concat(string, string)
			IL_0286: call void AgentTouchFix.IconFieldFix::WarnOnce(string)
			IL_028b: leave.s IL_028d
		} // end handler

		IL_028d: ret
	} // end of method IconFieldFix::Resolve

	.method private hidebysig static 
		object Prop (
			object o,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4040
		// Header size: 12
		// Code size: 70 (0x46)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.PropertyInfo,
			[2] object
		)

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0005

		IL_0003: ldnull
		IL_0004: ret

		IL_0005: nop
		.try
		{
			IL_0006: ldarg.0
			IL_0007: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_000c: stloc.0
			IL_000d: br.s IL_0034
			// loop start (head: IL_0034)
				IL_000f: ldloc.0
				IL_0010: ldarg.1
				IL_0011: ldc.i4.s 52
				IL_0013: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo [System.Runtime]System.Type::GetProperty(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
				IL_0018: stloc.1
				IL_0019: ldloc.1
				IL_001a: ldnull
				IL_001b: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
				IL_0020: brfalse.s IL_002d

				IL_0022: ldloc.1
				IL_0023: ldarg.0
				IL_0024: ldnull
				IL_0025: callvirt instance object [System.Runtime]System.Reflection.PropertyInfo::GetValue(object, object[])
				IL_002a: stloc.2
				IL_002b: leave.s IL_0044

				IL_002d: ldloc.0
				IL_002e: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
				IL_0033: stloc.0

				IL_0034: ldloc.0
				IL_0035: ldnull
				IL_0036: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_003b: brtrue.s IL_000f
			// end loop

			IL_003d: leave.s IL_0042
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_003f: pop
			IL_0040: leave.s IL_0042
		} // end handler

		IL_0042: ldnull
		IL_0043: ret

		IL_0044: ldloc.2
		IL_0045: ret
	} // end of method IconFieldFix::Prop

	.method private hidebysig static 
		void WarnOnce (
			string m
		) cil managed 
	{
		// Method begins at RVA 0x40a4
		// Header size: 1
		// Code size: 30 (0x1e)
		.maxstack 8

		IL_0000: ldsflda int32 AgentTouchFix.IconFieldFix::_warned
		IL_0005: ldc.i4.1
		IL_0006: call int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&, int32)
		IL_000b: brtrue.s IL_001d

		IL_000d: ldstr "drawfix: "
		IL_0012: ldarg.0
		IL_0013: call string [System.Runtime]System.String::Concat(string, string)
		IL_0018: call void AgentTouchFix.Refl::Warn(string)

		IL_001d: ret
	} // end of method IconFieldFix::WarnOnce

	.method private hidebysig static 
		void ClearCaches (
			string why
		) cil managed 
	{
		// Method begins at RVA 0x40c3
		// Header size: 1
		// Code size: 42 (0x2a)
		.maxstack 8

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<object> AgentTouchFix.IconFieldFix::_done
		IL_0005: callvirt instance void class [System.Collections]System.Collections.Generic.HashSet`1<object>::Clear()
		IL_000a: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<object, string> AgentTouchFix.IconFieldFix::_names
		IL_000f: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<object, string>::Clear()
		IL_0014: ldstr "drawfix: cache cleared ("
		IL_0019: ldarg.0
		IL_001a: ldstr ")"
		IL_001f: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0024: call void AgentTouchFix.Refl::Info(string)
		IL_0029: ret
	} // end of method IconFieldFix::ClearCaches

	.method private hidebysig static 
		void OnPlayDataReload () cil managed 
	{
		// Method begins at RVA 0x40f0
		// Header size: 12
		// Code size: 25 (0x19)
		.maxstack 1

		.try
		{
			IL_0000: ldstr "play data reload"
			IL_0005: call void AgentTouchFix.IconFieldFix::ClearCaches(string)
			IL_000a: leave.s IL_0018
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_000c: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0011: call void AgentTouchFix.IconFieldFix::WarnOnce(string)
			IL_0016: leave.s IL_0018
		} // end handler

		IL_0018: ret
	} // end of method IconFieldFix::OnPlayDataReload

	.method private hidebysig static 
		void Probe () cil managed 
	{
		// Method begins at RVA 0x4128
		// Header size: 12
		// Code size: 106 (0x6a)
		.maxstack 2
		.locals init (
			[0] object,
			[1] class [System.Runtime]System.Exception
		)

		IL_0000: call int32 [System.Runtime]System.Environment::get_TickCount()
		IL_0005: ldc.i4 250
		IL_000a: add
		IL_000b: stsfld int32 AgentTouchFix.IconFieldFix::_nextProbe
		IL_0010: ldsfld bool AgentTouchFix.IconFieldFix::_probeOff
		IL_0015: brfalse.s IL_0018

		IL_0017: ret

		IL_0018: nop
		.try
		{
			IL_0019: call object AgentTouchFix.IconFieldFix::Sentinel()
			IL_001e: stloc.0
			IL_001f: ldloc.0
			IL_0020: brtrue.s IL_0024

			IL_0022: leave.s IL_0069

			IL_0024: ldloc.0
			IL_0025: ldsfld object AgentTouchFix.IconFieldFix::_sentinel
			IL_002a: beq.s IL_0049

			IL_002c: ldsfld bool AgentTouchFix.IconFieldFix::_probeSeen
			IL_0031: brfalse.s IL_003d

			IL_0033: ldstr "sentinel changed"
			IL_0038: call void AgentTouchFix.IconFieldFix::ClearCaches(string)

			IL_003d: ldloc.0
			IL_003e: stsfld object AgentTouchFix.IconFieldFix::_sentinel
			IL_0043: ldc.i4.1
			IL_0044: stsfld bool AgentTouchFix.IconFieldFix::_probeSeen

			IL_0049: leave.s IL_0069
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_004b: stloc.1
			IL_004c: ldc.i4.1
			IL_004d: stsfld bool AgentTouchFix.IconFieldFix::_probeOff
			IL_0052: ldstr "probe disabled: "
			IL_0057: ldloc.1
			IL_0058: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_005d: call string [System.Runtime]System.String::Concat(string, string)
			IL_0062: call void AgentTouchFix.IconFieldFix::WarnOnce(string)
			IL_0067: leave.s IL_0069
		} // end handler

		IL_0069: ret
	} // end of method IconFieldFix::Probe

	.method private hidebysig static 
		object Sentinel () cil managed 
	{
		// Method begins at RVA 0x41b0
		// Header size: 1
		// Code size: 41 (0x29)
		.maxstack 8

		IL_0000: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFieldFix::_defDbGet
		IL_0005: ldnull
		IL_0006: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_000b: brfalse.s IL_000f

		IL_000d: ldnull
		IL_000e: ret

		IL_000f: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFieldFix::_defDbGet
		IL_0014: ldnull
		IL_0015: ldc.i4.1
		IL_0016: newarr [System.Runtime]System.Object
		IL_001b: dup
		IL_001c: ldc.i4.0
		IL_001d: ldstr "Steel"
		IL_0022: stelem.ref
		IL_0023: callvirt instance object [System.Runtime]System.Reflection.MethodBase::Invoke(object, object[])
		IL_0028: ret
	} // end of method IconFieldFix::Sentinel

	.method private hidebysig static 
		void InstallInvalidation () cil managed 
	{
		// Method begins at RVA 0x41dc
		// Header size: 12
		// Code size: 441 (0x1b9)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.MethodInfo,
			[2] int32,
			[3] class [System.Runtime]System.Reflection.MethodInfo[],
			[4] int32,
			[5] class [System.Runtime]System.Reflection.MethodInfo,
			[6] class [System.Runtime]System.Exception,
			[7] class [System.Runtime]System.Type,
			[8] class [System.Runtime]System.Type[],
			[9] class [System.Runtime]System.Type,
			[10] class [System.Runtime]System.Exception
		)

		IL_0000: ldstr "Verse.PlayDataLoader"
		IL_0005: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_000a: stloc.0
		IL_000b: ldtoken AgentTouchFix.IconFieldFix
		IL_0010: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0015: ldstr "OnPlayDataReload"
		IL_001a: ldc.i4.s 40
		IL_001c: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
		IL_0021: stloc.1
		IL_0022: ldc.i4.0
		IL_0023: stloc.2
		IL_0024: ldloc.0
		IL_0025: ldnull
		IL_0026: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_002b: brfalse IL_00cf

		IL_0030: ldloc.0
		IL_0031: ldc.i4.s 56
		IL_0033: callvirt instance class [System.Runtime]System.Reflection.MethodInfo[] [System.Runtime]System.Type::GetMethods(valuetype [System.Runtime]System.Reflection.BindingFlags)
		IL_0038: stloc.3
		IL_0039: ldc.i4.0
		IL_003a: stloc.s 4
		IL_003c: br IL_00c5
		// loop start (head: IL_00c5)
			IL_0041: ldloc.3
			IL_0042: ldloc.s 4
			IL_0044: ldelem.ref
			IL_0045: stloc.s 5
			IL_0047: ldloc.s 5
			IL_0049: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_004e: ldstr "ClearAllPlayData"
			IL_0053: call bool [System.Runtime]System.String::op_Inequality(string, string)
			IL_0058: brfalse.s IL_006d

			IL_005a: ldloc.s 5
			IL_005c: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0061: ldstr "HotReloadDefs"
			IL_0066: call bool [System.Runtime]System.String::op_Inequality(string, string)
			IL_006b: brtrue.s IL_00bf

			IL_006d: ldloc.s 5
			IL_006f: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
			IL_0074: ldlen
			IL_0075: brtrue.s IL_00bf

			IL_0077: nop
			.try
			{
				IL_0078: ldstr "sleepsheep.waylith.agenttouchfix.drawfix.reload"
				IL_007d: newobj instance void ['0Harmony']HarmonyLib.Harmony::.ctor(string)
				IL_0082: ldloc.s 5
				IL_0084: ldnull
				IL_0085: ldloc.1
				IL_0086: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
				IL_008b: ldnull
				IL_008c: ldnull
				IL_008d: call instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
				IL_0092: pop
				IL_0093: ldloc.2
				IL_0094: ldc.i4.1
				IL_0095: add
				IL_0096: stloc.2
				IL_0097: leave.s IL_00bf
			} // end .try
			catch [System.Runtime]System.Exception
			{
				IL_0099: stloc.s 6
				IL_009b: ldstr "drawfix: hook "
				IL_00a0: ldloc.s 5
				IL_00a2: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_00a7: ldstr " failed: "
				IL_00ac: ldloc.s 6
				IL_00ae: callvirt instance string [System.Runtime]System.Exception::get_Message()
				IL_00b3: call string [System.Runtime]System.String::Concat(string, string, string, string)
				IL_00b8: call void AgentTouchFix.Refl::Warn(string)
				IL_00bd: leave.s IL_00bf
			} // end handler

			IL_00bf: ldloc.s 4
			IL_00c1: ldc.i4.1
			IL_00c2: add
			IL_00c3: stloc.s 4

			IL_00c5: ldloc.s 4
			IL_00c7: ldloc.3
			IL_00c8: ldlen
			IL_00c9: conv.i4
			IL_00ca: blt IL_0041
		// end loop

		IL_00cf: ldstr "drawfix: invalidation hooks on "
		IL_00d4: ldloca.s 2
		IL_00d6: call instance string [System.Runtime]System.Int32::ToString()
		IL_00db: ldstr " PlayDataLoader method(s)"
		IL_00e0: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_00e5: call void AgentTouchFix.Refl::Info(string)
		.try
		{
			IL_00ea: ldnull
			IL_00eb: stloc.s 7
			IL_00ed: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_defType
			IL_00f2: callvirt instance class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Type::get_Assembly()
			IL_00f7: callvirt instance class [System.Runtime]System.Type[] [System.Runtime]System.Reflection.Assembly::GetTypes()
			IL_00fc: stloc.s 8
			IL_00fe: ldc.i4.0
			IL_00ff: stloc.s 4
			IL_0101: br.s IL_013c
			// loop start (head: IL_013c)
				IL_0103: ldloc.s 8
				IL_0105: ldloc.s 4
				IL_0107: ldelem.ref
				IL_0108: stloc.s 9
				IL_010a: ldloc.s 9
				IL_010c: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_0111: ldstr "DefDatabase`1"
				IL_0116: call bool [System.Runtime]System.String::op_Equality(string, string)
				IL_011b: brfalse.s IL_0136

				IL_011d: ldloc.s 9
				IL_011f: callvirt instance string [System.Runtime]System.Type::get_Namespace()
				IL_0124: ldstr "Verse"
				IL_0129: call bool [System.Runtime]System.String::op_Equality(string, string)
				IL_012e: brfalse.s IL_0136

				IL_0130: ldloc.s 9
				IL_0132: stloc.s 7
				IL_0134: br.s IL_0144

				IL_0136: ldloc.s 4
				IL_0138: ldc.i4.1
				IL_0139: add
				IL_013a: stloc.s 4

				IL_013c: ldloc.s 4
				IL_013e: ldloc.s 8
				IL_0140: ldlen
				IL_0141: conv.i4
				IL_0142: blt.s IL_0103
			// end loop

			IL_0144: ldloc.s 7
			IL_0146: ldnull
			IL_0147: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_014c: brfalse.s IL_0174

			IL_014e: ldloc.s 7
			IL_0150: ldc.i4.1
			IL_0151: newarr [System.Runtime]System.Type
			IL_0156: dup
			IL_0157: ldc.i4.0
			IL_0158: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_defType
			IL_015d: stelem.ref
			IL_015e: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::MakeGenericType(class [System.Runtime]System.Type[])
			IL_0163: ldstr "GetNamedSilentFail"
			IL_0168: ldc.i4.s 56
			IL_016a: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_016f: stsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFieldFix::_defDbGet

			IL_0174: ldstr "drawfix: sentinel "
			IL_0179: ldsfld class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.IconFieldFix::_defDbGet
			IL_017e: ldnull
			IL_017f: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_0184: brtrue.s IL_018d

			IL_0186: ldstr "ready"
			IL_018b: br.s IL_0192

			IL_018d: ldstr "unavailable"

			IL_0192: call string [System.Runtime]System.String::Concat(string, string)
			IL_0197: call void AgentTouchFix.Refl::Info(string)
			IL_019c: leave.s IL_01b8
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_019e: stloc.s 10
			IL_01a0: ldstr "drawfix: sentinel setup failed: "
			IL_01a5: ldloc.s 10
			IL_01a7: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_01ac: call string [System.Runtime]System.String::Concat(string, string)
			IL_01b1: call void AgentTouchFix.Refl::Warn(string)
			IL_01b6: leave.s IL_01b8
		} // end handler

		IL_01b8: ret
	} // end of method IconFieldFix::InstallInvalidation

	.method assembly hidebysig static 
		void Install () cil managed 
	{
		// Method begins at RVA 0x43c0
		// Header size: 12
		// Code size: 414 (0x19e)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.MethodInfo>,
			[2] class [System.Runtime]System.Reflection.MethodInfo[],
			[3] int32,
			[4] class [System.Runtime]System.Reflection.MethodInfo,
			[5] class [System.Runtime]System.Reflection.ParameterInfo[],
			[6] class [System.Runtime]System.Reflection.MethodInfo,
			[7] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Reflection.MethodInfo>,
			[8] class [System.Runtime]System.Reflection.MethodInfo,
			[9] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_defType
		IL_0005: ldnull
		IL_0006: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_000b: brfalse.s IL_001c

		IL_000d: ldstr "Verse.ThingDef"
		IL_0012: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0017: stsfld class [System.Runtime]System.Type AgentTouchFix.IconFieldFix::_defType

		IL_001c: ldstr "Verse.Widgets"
		IL_0021: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0026: stloc.0
		IL_0027: ldloc.0
		IL_0028: ldnull
		IL_0029: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_002e: brfalse.s IL_003b

		IL_0030: ldstr "drawfix: Verse.Widgets not found"
		IL_0035: call void AgentTouchFix.Refl::Warn(string)
		IL_003a: ret

		IL_003b: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.MethodInfo>::.ctor()
		IL_0040: stloc.1
		IL_0041: ldloc.0
		IL_0042: ldc.i4.s 24
		IL_0044: callvirt instance class [System.Runtime]System.Reflection.MethodInfo[] [System.Runtime]System.Type::GetMethods(valuetype [System.Runtime]System.Reflection.BindingFlags)
		IL_0049: stloc.2
		IL_004a: ldc.i4.0
		IL_004b: stloc.3
		IL_004c: br IL_00d3
		// loop start (head: IL_00d3)
			IL_0051: ldloc.2
			IL_0052: ldloc.3
			IL_0053: ldelem.ref
			IL_0054: stloc.s 4
			IL_0056: ldloc.s 4
			IL_0058: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_005d: ldstr "ThingIcon"
			IL_0062: call bool [System.Runtime]System.String::op_Inequality(string, string)
			IL_0067: brtrue.s IL_00cf

			IL_0069: ldloc.s 4
			IL_006b: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
			IL_0070: stloc.s 5
			IL_0072: ldloc.s 5
			IL_0074: ldlen
			IL_0075: conv.i4
			IL_0076: ldc.i4.2
			IL_0077: blt.s IL_00cf

			IL_0079: ldloc.s 5
			IL_007b: ldc.i4.0
			IL_007c: ldelem.ref
			IL_007d: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_0082: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0087: ldstr "Rect"
			IL_008c: call bool [System.Runtime]System.String::op_Inequality(string, string)
			IL_0091: brtrue.s IL_00cf

			IL_0093: ldloc.s 5
			IL_0095: ldc.i4.1
			IL_0096: ldelem.ref
			IL_0097: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_009c: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_00a1: ldstr "ThingDef"
			IL_00a6: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_00ab: brtrue.s IL_00c7

			IL_00ad: ldloc.s 5
			IL_00af: ldc.i4.1
			IL_00b0: ldelem.ref
			IL_00b1: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_00b6: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_00bb: ldstr "Thing"
			IL_00c0: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_00c5: brfalse.s IL_00cf

			IL_00c7: ldloc.1
			IL_00c8: ldloc.s 4
			IL_00ca: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.MethodInfo>::Add(!0)

			IL_00cf: ldloc.3
			IL_00d0: ldc.i4.1
			IL_00d1: add
			IL_00d2: stloc.3

			IL_00d3: ldloc.3
			IL_00d4: ldloc.2
			IL_00d5: ldlen
			IL_00d6: conv.i4
			IL_00d7: blt IL_0051
		// end loop

		IL_00dc: ldloc.1
		IL_00dd: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.MethodInfo>::get_Count()
		IL_00e2: brtrue.s IL_00ef

		IL_00e4: ldstr "drawfix: no ThingIcon(Rect, Thing|ThingDef, ...) overloads found"
		IL_00e9: call void AgentTouchFix.Refl::Warn(string)
		IL_00ee: ret

		IL_00ef: nop
		.try
		{
			IL_00f0: ldtoken AgentTouchFix.IconFieldFix
			IL_00f5: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_00fa: ldstr "Prefix"
			IL_00ff: ldc.i4.s 56
			IL_0101: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0106: stloc.s 6
			IL_0108: ldloc.1
			IL_0109: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.MethodInfo>::GetEnumerator()
			IL_010e: stloc.s 7
			.try
			{
				IL_0110: br.s IL_0137
				// loop start (head: IL_0137)
					IL_0112: ldloca.s 7
					IL_0114: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Reflection.MethodInfo>::get_Current()
					IL_0119: stloc.s 8
					IL_011b: ldstr "sleepsheep.waylith.agenttouchfix.drawfix"
					IL_0120: newobj instance void ['0Harmony']HarmonyLib.Harmony::.ctor(string)
					IL_0125: ldloc.s 8
					IL_0127: ldloc.s 6
					IL_0129: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
					IL_012e: ldnull
					IL_012f: ldnull
					IL_0130: ldnull
					IL_0131: call instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
					IL_0136: pop

					IL_0137: ldloca.s 7
					IL_0139: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Reflection.MethodInfo>::MoveNext()
					IL_013e: brtrue.s IL_0112
				// end loop

				IL_0140: leave.s IL_0150
			} // end .try
			finally
			{
				IL_0142: ldloca.s 7
				IL_0144: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Reflection.MethodInfo>
				IL_014a: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
				IL_014f: endfinally
			} // end handler

			IL_0150: ldstr "drawfix: patched "
			IL_0155: ldloc.1
			IL_0156: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.MethodInfo>::get_Count()
			IL_015b: stloc.3
			IL_015c: ldloca.s 3
			IL_015e: call instance string [System.Runtime]System.Int32::ToString()
			IL_0163: ldstr " ThingIcon overload(s)"
			IL_0168: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_016d: call void AgentTouchFix.Refl::Info(string)
			IL_0172: ldstr "drawfix: prefix on Verse.Widgets.ThingIcon (uiIcon repaired, icon material dropped)"
			IL_0177: call void AgentTouchFix.Refl::Info(string)
			IL_017c: leave.s IL_0198
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_017e: stloc.s 9
			IL_0180: ldstr "drawfix: patch failed: "
			IL_0185: ldloc.s 9
			IL_0187: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_018c: call string [System.Runtime]System.String::Concat(string, string)
			IL_0191: call void AgentTouchFix.Refl::Warn(string)
			IL_0196: leave.s IL_0198
		} // end handler

		IL_0198: call void AgentTouchFix.IconFieldFix::InstallInvalidation()
		IL_019d: ret
	} // end of method IconFieldFix::Install

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x4588
		// Header size: 1
		// Code size: 51 (0x33)
		.maxstack 8

		IL_0000: ldstr "plain"
		IL_0005: stsfld string AgentTouchFix.IconFieldFix::_mode
		IL_000a: ldsfld class AgentTouchFix.IconFieldFix/ReferenceEqualityComparer AgentTouchFix.IconFieldFix/ReferenceEqualityComparer::Instance
		IL_000f: newobj instance void class [System.Collections]System.Collections.Generic.HashSet`1<object>::.ctor(class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<!0>)
		IL_0014: stsfld class [System.Collections]System.Collections.Generic.HashSet`1<object> AgentTouchFix.IconFieldFix::_done
		IL_0019: ldsfld class AgentTouchFix.IconFieldFix/ReferenceEqualityComparer AgentTouchFix.IconFieldFix/ReferenceEqualityComparer::Instance
		IL_001e: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<object, string>::.ctor(class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<!0>)
		IL_0023: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<object, string> AgentTouchFix.IconFieldFix::_names
		IL_0028: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Runtime]System.Reflection.PropertyInfo>::.ctor()
		IL_002d: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Runtime]System.Reflection.PropertyInfo> AgentTouchFix.IconFieldFix::_nameProp
		IL_0032: ret
	} // end of method IconFieldFix::.cctor

} // end of class AgentTouchFix.IconFieldFix

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.IconPath
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal string Plain = "plain"
	.field assembly static literal string Material = "material"

	// Methods
	.method assembly hidebysig static 
		bool UsePlain (
			string materialName,
			string mode
		) cil managed 
	{
		// Method begins at RVA 0x45bc
		// Header size: 1
		// Code size: 51 (0x33)
		.maxstack 8

		IL_0000: ldarg.1
		IL_0001: brfalse.s IL_001c

		IL_0003: ldarg.1
		IL_0004: callvirt instance string [System.Runtime]System.String::Trim()
		IL_0009: callvirt instance string [System.Runtime]System.String::ToLowerInvariant()
		IL_000e: ldstr "material"
		IL_0013: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0018: brfalse.s IL_001c

		IL_001a: ldc.i4.0
		IL_001b: ret

		IL_001c: ldarg.0
		IL_001d: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0022: brfalse.s IL_0026

		IL_0024: ldc.i4.0
		IL_0025: ret

		IL_0026: ldarg.0
		IL_0027: ldstr "CutoutComplexUI"
		IL_002c: ldc.i4.4
		IL_002d: callvirt instance bool [System.Runtime]System.String::StartsWith(string, valuetype [System.Runtime]System.StringComparison)
		IL_0032: ret
	} // end of method IconPath::UsePlain

} // end of class AgentTouchFix.IconPath

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.MaskName
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal string Suffix = "_m"
	.field private static initonly string[] DirectionSuffixes
	.field private static initonly string[] Extensions

	// Methods
	.method assembly hidebysig static 
		bool IsMask (
			string name
		) cil managed 
	{
		// Method begins at RVA 0x45f0
		// Header size: 12
		// Code size: 90 (0x5a)
		.maxstack 3
		.locals init (
			[0] string,
			[1] char
		)

		IL_0000: ldarg.0
		IL_0001: call string AgentTouchFix.MaskName::Strip(string)
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: brtrue.s IL_000c

		IL_000a: ldc.i4.0
		IL_000b: ret

		IL_000c: ldloc.0
		IL_000d: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_0012: ldstr "_m"
		IL_0017: call instance int32 [System.Runtime]System.String::get_Length()
		IL_001c: bgt.s IL_0020

		IL_001e: ldc.i4.0
		IL_001f: ret

		IL_0020: ldloc.0
		IL_0021: ldstr "_m"
		IL_0026: ldc.i4.4
		IL_0027: callvirt instance bool [System.Runtime]System.String::EndsWith(string, valuetype [System.Runtime]System.StringComparison)
		IL_002c: brtrue.s IL_0030

		IL_002e: ldc.i4.0
		IL_002f: ret

		IL_0030: ldloc.0
		IL_0031: ldloc.0
		IL_0032: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_0037: ldstr "_m"
		IL_003c: call instance int32 [System.Runtime]System.String::get_Length()
		IL_0041: sub
		IL_0042: ldc.i4.1
		IL_0043: sub
		IL_0044: callvirt instance char [System.Runtime]System.String::get_Chars(int32)
		IL_0049: stloc.1
		IL_004a: ldloc.1
		IL_004b: ldc.i4.s 109
		IL_004d: beq.s IL_0058

		IL_004f: ldloc.1
		IL_0050: ldc.i4.s 77
		IL_0052: ceq
		IL_0054: ldc.i4.0
		IL_0055: ceq
		IL_0057: ret

		IL_0058: ldc.i4.0
		IL_0059: ret
	} // end of method MaskName::IsMask

	.method private hidebysig static 
		string Strip (
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4658
		// Header size: 12
		// Code size: 115 (0x73)
		.maxstack 4
		.locals init (
			[0] string,
			[1] bool,
			[2] string[],
			[3] int32,
			[4] string
		)

		IL_0000: ldarg.0
		IL_0001: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_0006: brfalse.s IL_000a

		IL_0008: ldnull
		IL_0009: ret

		IL_000a: ldarg.0
		IL_000b: callvirt instance string [System.Runtime]System.String::Trim()
		IL_0010: stloc.0
		IL_0011: ldloc.0
		IL_0012: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_0017: brtrue.s IL_001b

		IL_0019: ldnull
		IL_001a: ret

		IL_001b: ldc.i4.1
		IL_001c: stloc.1
		IL_001d: br.s IL_006e
		// loop start (head: IL_006e)
			IL_001f: ldc.i4.0
			IL_0020: stloc.1
			IL_0021: ldsfld string[] AgentTouchFix.MaskName::Extensions
			IL_0026: stloc.2
			IL_0027: ldc.i4.0
			IL_0028: stloc.3
			IL_0029: br.s IL_0068
			// loop start (head: IL_0068)
				IL_002b: ldloc.2
				IL_002c: ldloc.3
				IL_002d: ldelem.ref
				IL_002e: stloc.s 4
				IL_0030: ldloc.0
				IL_0031: callvirt instance int32 [System.Runtime]System.String::get_Length()
				IL_0036: ldloc.s 4
				IL_0038: callvirt instance int32 [System.Runtime]System.String::get_Length()
				IL_003d: ble.s IL_0064

				IL_003f: ldloc.0
				IL_0040: ldloc.s 4
				IL_0042: ldc.i4.5
				IL_0043: callvirt instance bool [System.Runtime]System.String::EndsWith(string, valuetype [System.Runtime]System.StringComparison)
				IL_0048: brfalse.s IL_0064

				IL_004a: ldloc.0
				IL_004b: ldc.i4.0
				IL_004c: ldloc.0
				IL_004d: callvirt instance int32 [System.Runtime]System.String::get_Length()
				IL_0052: ldloc.s 4
				IL_0054: callvirt instance int32 [System.Runtime]System.String::get_Length()
				IL_0059: sub
				IL_005a: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)
				IL_005f: stloc.0
				IL_0060: ldc.i4.1
				IL_0061: stloc.1
				IL_0062: br.s IL_006e

				IL_0064: ldloc.3
				IL_0065: ldc.i4.1
				IL_0066: add
				IL_0067: stloc.3

				IL_0068: ldloc.3
				IL_0069: ldloc.2
				IL_006a: ldlen
				IL_006b: conv.i4
				IL_006c: blt.s IL_002b
			// end loop

			IL_006e: ldloc.1
			IL_006f: brtrue.s IL_001f
		// end loop

		IL_0071: ldloc.0
		IL_0072: ret
	} // end of method MaskName::Strip

	.method assembly hidebysig static 
		bool IsDirectionMask (
			string name
		) cil managed 
	{
		// Method begins at RVA 0x46d8
		// Header size: 12
		// Code size: 64 (0x40)
		.maxstack 3
		.locals init (
			[0] string,
			[1] string[],
			[2] int32,
			[3] string
		)

		IL_0000: ldarg.0
		IL_0001: call string AgentTouchFix.MaskName::Strip(string)
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: brtrue.s IL_000c

		IL_000a: ldc.i4.0
		IL_000b: ret

		IL_000c: ldsfld string[] AgentTouchFix.MaskName::DirectionSuffixes
		IL_0011: stloc.1
		IL_0012: ldc.i4.0
		IL_0013: stloc.2
		IL_0014: br.s IL_0038
		// loop start (head: IL_0038)
			IL_0016: ldloc.1
			IL_0017: ldloc.2
			IL_0018: ldelem.ref
			IL_0019: stloc.3
			IL_001a: ldloc.0
			IL_001b: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_0020: ldloc.3
			IL_0021: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_0026: ble.s IL_0034

			IL_0028: ldloc.0
			IL_0029: ldloc.3
			IL_002a: ldc.i4.4
			IL_002b: callvirt instance bool [System.Runtime]System.String::EndsWith(string, valuetype [System.Runtime]System.StringComparison)
			IL_0030: brfalse.s IL_0034

			IL_0032: ldc.i4.1
			IL_0033: ret

			IL_0034: ldloc.2
			IL_0035: ldc.i4.1
			IL_0036: add
			IL_0037: stloc.2

			IL_0038: ldloc.2
			IL_0039: ldloc.1
			IL_003a: ldlen
			IL_003b: conv.i4
			IL_003c: blt.s IL_0016
		// end loop

		IL_003e: ldc.i4.0
		IL_003f: ret
	} // end of method MaskName::IsDirectionMask

	.method assembly hidebysig static 
		bool IsVariantMask (
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4724
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call bool AgentTouchFix.MaskName::IsMask(string)
		IL_0006: brtrue.s IL_000f

		IL_0008: ldarg.0
		IL_0009: call bool AgentTouchFix.MaskName::IsDirectionMask(string)
		IL_000e: ret

		IL_000f: ldc.i4.1
		IL_0010: ret
	} // end of method MaskName::IsVariantMask

	.method assembly hidebysig static 
		string VariantKey (
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4738
		// Header size: 12
		// Code size: 71 (0x47)
		.maxstack 4
		.locals init (
			[0] string
		)

		IL_0000: ldarg.0
		IL_0001: call string AgentTouchFix.MaskName::Strip(string)
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: brtrue.s IL_000c

		IL_000a: ldnull
		IL_000b: ret

		IL_000c: ldloc.0
		IL_000d: call bool AgentTouchFix.MaskName::IsMask(string)
		IL_0012: brfalse.s IL_002d

		IL_0014: ldloc.0
		IL_0015: ldc.i4.0
		IL_0016: ldloc.0
		IL_0017: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_001c: ldstr "_m"
		IL_0021: call instance int32 [System.Runtime]System.String::get_Length()
		IL_0026: sub
		IL_0027: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)
		IL_002c: ret

		IL_002d: ldloc.0
		IL_002e: call bool AgentTouchFix.MaskName::IsDirectionMask(string)
		IL_0033: brfalse.s IL_0045

		IL_0035: ldloc.0
		IL_0036: ldc.i4.0
		IL_0037: ldloc.0
		IL_0038: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_003d: ldc.i4.1
		IL_003e: sub
		IL_003f: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)
		IL_0044: ret

		IL_0045: ldloc.0
		IL_0046: ret
	} // end of method MaskName::VariantKey

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x478c
		// Header size: 12
		// Code size: 95 (0x5f)
		.maxstack 4

		IL_0000: ldc.i4.4
		IL_0001: newarr [System.Runtime]System.String
		IL_0006: dup
		IL_0007: ldc.i4.0
		IL_0008: ldstr "_northm"
		IL_000d: stelem.ref
		IL_000e: dup
		IL_000f: ldc.i4.1
		IL_0010: ldstr "_eastm"
		IL_0015: stelem.ref
		IL_0016: dup
		IL_0017: ldc.i4.2
		IL_0018: ldstr "_southm"
		IL_001d: stelem.ref
		IL_001e: dup
		IL_001f: ldc.i4.3
		IL_0020: ldstr "_westm"
		IL_0025: stelem.ref
		IL_0026: stsfld string[] AgentTouchFix.MaskName::DirectionSuffixes
		IL_002b: ldc.i4.5
		IL_002c: newarr [System.Runtime]System.String
		IL_0031: dup
		IL_0032: ldc.i4.0
		IL_0033: ldstr ".png"
		IL_0038: stelem.ref
		IL_0039: dup
		IL_003a: ldc.i4.1
		IL_003b: ldstr ".jpg"
		IL_0040: stelem.ref
		IL_0041: dup
		IL_0042: ldc.i4.2
		IL_0043: ldstr ".jpeg"
		IL_0048: stelem.ref
		IL_0049: dup
		IL_004a: ldc.i4.3
		IL_004b: ldstr ".psd"
		IL_0050: stelem.ref
		IL_0051: dup
		IL_0052: ldc.i4.4
		IL_0053: ldstr ".dds"
		IL_0058: stelem.ref
		IL_0059: stsfld string[] AgentTouchFix.MaskName::Extensions
		IL_005e: ret
	} // end of method MaskName::.cctor

} // end of class AgentTouchFix.MaskName

.class private auto ansi sealed beforefieldinit AgentTouchFix.Member
	extends [System.Runtime]System.Object
{
	// Fields
	.field private static literal valuetype [System.Runtime]System.Reflection.BindingFlags Any = int32(124)
	.field private initonly class [System.Runtime]System.Reflection.FieldInfo _field
	.field private initonly class [System.Runtime]System.Reflection.PropertyInfo _prop
	.field private initonly class [System.Runtime]System.Type '<ValueType>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)
	.field private initonly bool '<IsStatic>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)
	.field private initonly bool '<CanWrite>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)
	.field private initonly string '<DeclaringTypeName>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)

	// Methods
	.method private hidebysig specialname rtspecialname 
		instance void .ctor (
			class [System.Runtime]System.Reflection.FieldInfo 'field',
			class [System.Runtime]System.Reflection.PropertyInfo prop
		) cil managed 
	{
		// Method begins at RVA 0x47f8
		// Header size: 12
		// Code size: 222 (0xde)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] bool,
			[2] bool,
			[3] class [System.Runtime]System.Reflection.MethodInfo,
			[4] class [System.Runtime]System.Reflection.MethodInfo
		)

		IL_0000: ldarg.0
		IL_0001: call instance void [System.Runtime]System.Object::.ctor()
		IL_0006: ldarg.0
		IL_0007: ldarg.1
		IL_0008: stfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::_field
		IL_000d: ldarg.0
		IL_000e: ldarg.2
		IL_000f: stfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
		IL_0014: ldnull
		IL_0015: stloc.0
		IL_0016: ldc.i4.0
		IL_0017: stloc.1
		IL_0018: ldc.i4.0
		IL_0019: stloc.2
		IL_001a: ldarg.1
		IL_001b: ldnull
		IL_001c: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_0021: brfalse.s IL_0048

		IL_0023: ldarg.1
		IL_0024: call class [System.Runtime]System.Type AgentTouchFix.Member::SafeFieldType(class [System.Runtime]System.Reflection.FieldInfo)
		IL_0029: stloc.0
		IL_002a: ldarg.1
		IL_002b: callvirt instance bool [System.Runtime]System.Reflection.FieldInfo::get_IsStatic()
		IL_0030: stloc.1
		IL_0031: ldarg.1
		IL_0032: callvirt instance bool [System.Runtime]System.Reflection.FieldInfo::get_IsInitOnly()
		IL_0037: brtrue.s IL_0044

		IL_0039: ldarg.1
		IL_003a: callvirt instance bool [System.Runtime]System.Reflection.FieldInfo::get_IsLiteral()
		IL_003f: ldc.i4.0
		IL_0040: ceq
		IL_0042: br.s IL_0045

		IL_0044: ldc.i4.0

		IL_0045: stloc.2
		IL_0046: br.s IL_0091

		IL_0048: ldarg.2
		IL_0049: ldnull
		IL_004a: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_004f: brfalse.s IL_0091

		IL_0051: ldarg.2
		IL_0052: call class [System.Runtime]System.Type AgentTouchFix.Member::SafePropertyType(class [System.Runtime]System.Reflection.PropertyInfo)
		IL_0057: stloc.0
		IL_0058: ldarg.2
		IL_0059: ldc.i4.1
		IL_005a: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.PropertyInfo::GetGetMethod(bool)
		IL_005f: stloc.3
		IL_0060: ldarg.2
		IL_0061: ldc.i4.1
		IL_0062: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.PropertyInfo::GetSetMethod(bool)
		IL_0067: stloc.s 4
		IL_0069: ldloc.3
		IL_006a: dup
		IL_006b: brtrue.s IL_0070

		IL_006d: pop
		IL_006e: ldloc.s 4

		IL_0070: ldnull
		IL_0071: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_0076: brfalse.s IL_0086

		IL_0078: ldloc.3
		IL_0079: dup
		IL_007a: brtrue.s IL_007f

		IL_007c: pop
		IL_007d: ldloc.s 4

		IL_007f: callvirt instance bool [System.Runtime]System.Reflection.MethodBase::get_IsStatic()
		IL_0084: br.s IL_0087

		IL_0086: ldc.i4.0

		IL_0087: stloc.1
		IL_0088: ldloc.s 4
		IL_008a: ldnull
		IL_008b: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_0090: stloc.2

		IL_0091: ldarg.0
		IL_0092: ldloc.0
		IL_0093: stfld class [System.Runtime]System.Type AgentTouchFix.Member::'<ValueType>k__BackingField'
		IL_0098: ldarg.0
		IL_0099: ldloc.1
		IL_009a: stfld bool AgentTouchFix.Member::'<IsStatic>k__BackingField'
		IL_009f: ldarg.0
		IL_00a0: ldloc.2
		IL_00a1: stfld bool AgentTouchFix.Member::'<CanWrite>k__BackingField'
		IL_00a6: ldarg.0
		IL_00a7: ldarg.1
		IL_00a8: ldnull
		IL_00a9: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_00ae: brtrue.s IL_00cd

		IL_00b0: ldarg.2
		IL_00b1: ldnull
		IL_00b2: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_00b7: brtrue.s IL_00c0

		IL_00b9: ldstr "?"
		IL_00be: br.s IL_00d8

		IL_00c0: ldarg.2
		IL_00c1: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MemberInfo::get_DeclaringType()
		IL_00c6: call string AgentTouchFix.Member::NameOf(class [System.Runtime]System.Type)
		IL_00cb: br.s IL_00d8

		IL_00cd: ldarg.1
		IL_00ce: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MemberInfo::get_DeclaringType()
		IL_00d3: call string AgentTouchFix.Member::NameOf(class [System.Runtime]System.Type)

		IL_00d8: stfld string AgentTouchFix.Member::'<DeclaringTypeName>k__BackingField'
		IL_00dd: ret
	} // end of method Member::.ctor

	.method assembly hidebysig static 
		class AgentTouchFix.Member Resolve (
			class [System.Runtime]System.Type 'type',
			string name,
			bool needWrite,
			bool preferField
		) cil managed 
	{
		// Method begins at RVA 0x48e4
		// Header size: 12
		// Code size: 181 (0xb5)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Reflection.FieldInfo,
			[1] class [System.Runtime]System.Reflection.PropertyInfo,
			[2] int32,
			[3] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0007: brtrue.s IL_0011

		IL_0009: ldarg.1
		IL_000a: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
		IL_000f: brfalse.s IL_0013

		IL_0011: ldnull
		IL_0012: ret

		IL_0013: ldnull
		IL_0014: stloc.0
		IL_0015: ldnull
		IL_0016: stloc.1
		.try
		{
			IL_0017: ldarg.0
			IL_0018: stloc.3
			IL_0019: br.s IL_0056
			// loop start (head: IL_0056)
				IL_001b: ldloc.0
				IL_001c: ldnull
				IL_001d: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
				IL_0022: brfalse.s IL_002c

				IL_0024: ldloc.3
				IL_0025: ldarg.1
				IL_0026: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::FirstField(class [System.Runtime]System.Type, string)
				IL_002b: stloc.0

				IL_002c: ldloc.1
				IL_002d: ldnull
				IL_002e: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
				IL_0033: brfalse.s IL_003d

				IL_0035: ldloc.3
				IL_0036: ldarg.1
				IL_0037: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::FirstProperty(class [System.Runtime]System.Type, string)
				IL_003c: stloc.1

				IL_003d: ldloc.0
				IL_003e: ldnull
				IL_003f: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
				IL_0044: brfalse.s IL_004f

				IL_0046: ldloc.1
				IL_0047: ldnull
				IL_0048: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
				IL_004d: brtrue.s IL_005f

				IL_004f: ldloc.3
				IL_0050: call class [System.Runtime]System.Type AgentTouchFix.Member::SafeBase(class [System.Runtime]System.Type)
				IL_0055: stloc.3

				IL_0056: ldloc.3
				IL_0057: ldnull
				IL_0058: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_005d: brtrue.s IL_001b
			// end loop

			IL_005f: leave.s IL_0064
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0061: pop
			IL_0062: leave.s IL_0064
		} // end handler

		IL_0064: ldloc.0
		IL_0065: ldnull
		IL_0066: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_006b: brfalse.s IL_0075

		IL_006d: ldarg.0
		IL_006e: ldarg.1
		IL_006f: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::FieldBySweep(class [System.Runtime]System.Type, string)
		IL_0074: stloc.0

		IL_0075: ldloc.1
		IL_0076: ldnull
		IL_0077: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_007c: brfalse.s IL_0086

		IL_007e: ldarg.0
		IL_007f: ldarg.1
		IL_0080: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::PropertyBySweep(class [System.Runtime]System.Type, string)
		IL_0085: stloc.1

		IL_0086: ldloc.0
		IL_0087: ldarg.2
		IL_0088: call bool AgentTouchFix.Member::FieldUsable(class [System.Runtime]System.Reflection.FieldInfo, bool)
		IL_008d: ldloc.1
		IL_008e: ldarg.2
		IL_008f: call bool AgentTouchFix.Member::PropertyUsable(class [System.Runtime]System.Reflection.PropertyInfo, bool)
		IL_0094: ldarg.3
		IL_0095: call int32 AgentTouchFix.MemberChoice::Choose(bool, bool, bool)
		IL_009a: stloc.2
		IL_009b: ldloc.2
		IL_009c: ldc.i4.1
		IL_009d: bne.un.s IL_00a7

		IL_009f: ldloc.0
		IL_00a0: ldnull
		IL_00a1: newobj instance void AgentTouchFix.Member::.ctor(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_00a6: ret

		IL_00a7: ldloc.2
		IL_00a8: ldc.i4.2
		IL_00a9: bne.un.s IL_00b3

		IL_00ab: ldnull
		IL_00ac: ldloc.1
		IL_00ad: newobj instance void AgentTouchFix.Member::.ctor(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_00b2: ret

		IL_00b3: ldnull
		IL_00b4: ret
	} // end of method Member::Resolve

	.method assembly hidebysig specialname 
		instance class [System.Runtime]System.Type get_ValueType () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x49b8
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Runtime]System.Type AgentTouchFix.Member::'<ValueType>k__BackingField'
		IL_0006: ret
	} // end of method Member::get_ValueType

	.method assembly hidebysig specialname 
		instance bool get_IsStatic () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x49c0
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld bool AgentTouchFix.Member::'<IsStatic>k__BackingField'
		IL_0006: ret
	} // end of method Member::get_IsStatic

	.method assembly hidebysig specialname 
		instance bool get_CanWrite () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x49c8
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld bool AgentTouchFix.Member::'<CanWrite>k__BackingField'
		IL_0006: ret
	} // end of method Member::get_CanWrite

	.method assembly hidebysig specialname 
		instance string get_Kind () cil managed 
	{
		// Method begins at RVA 0x49d0
		// Header size: 1
		// Code size: 46 (0x2e)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::_field
		IL_0006: ldnull
		IL_0007: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_000c: brtrue.s IL_0028

		IL_000e: ldarg.0
		IL_000f: ldfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
		IL_0014: ldnull
		IL_0015: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_001a: brtrue.s IL_0022

		IL_001c: ldstr "none"
		IL_0021: ret

		IL_0022: ldstr "property"
		IL_0027: ret

		IL_0028: ldstr "field"
		IL_002d: ret
	} // end of method Member::get_Kind

	.method assembly hidebysig specialname 
		instance string get_DeclaringTypeName () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x49ff
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld string AgentTouchFix.Member::'<DeclaringTypeName>k__BackingField'
		IL_0006: ret
	} // end of method Member::get_DeclaringTypeName

	.method assembly hidebysig 
		instance object Get (
			object 'instance'
		) cil managed 
	{
		// Method begins at RVA 0x4a08
		// Header size: 12
		// Code size: 101 (0x65)
		.maxstack 3
		.locals init (
			[0] object,
			[1] object
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: call instance bool AgentTouchFix.Member::get_IsStatic()
			IL_0006: brtrue.s IL_000b

			IL_0008: ldarg.1
			IL_0009: br.s IL_000c

			IL_000b: ldnull

			IL_000c: stloc.0
			IL_000d: ldarg.0
			IL_000e: ldfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::_field
			IL_0013: ldnull
			IL_0014: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0019: brfalse.s IL_002a

			IL_001b: ldarg.0
			IL_001c: ldfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::_field
			IL_0021: ldloc.0
			IL_0022: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_0027: stloc.1
			IL_0028: leave.s IL_0063

			IL_002a: ldarg.0
			IL_002b: ldfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
			IL_0030: ldnull
			IL_0031: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_0036: brfalse.s IL_005c

			IL_0038: ldarg.0
			IL_0039: ldfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
			IL_003e: ldc.i4.1
			IL_003f: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.PropertyInfo::GetGetMethod(bool)
			IL_0044: ldnull
			IL_0045: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_004a: brfalse.s IL_005c

			IL_004c: ldarg.0
			IL_004d: ldfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
			IL_0052: ldloc.0
			IL_0053: ldnull
			IL_0054: callvirt instance object [System.Runtime]System.Reflection.PropertyInfo::GetValue(object, object[])
			IL_0059: stloc.1
			IL_005a: leave.s IL_0063

			IL_005c: leave.s IL_0061
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_005e: pop
			IL_005f: leave.s IL_0061
		} // end handler

		IL_0061: ldnull
		IL_0062: ret

		IL_0063: ldloc.1
		IL_0064: ret
	} // end of method Member::Get

	.method assembly hidebysig 
		instance bool Set (
			object 'instance',
			object 'value'
		) cil managed 
	{
		// Method begins at RVA 0x4a8c
		// Header size: 12
		// Code size: 119 (0x77)
		.maxstack 4
		.locals init (
			[0] object,
			[1] bool
		)

		IL_0000: ldarg.0
		IL_0001: call instance bool AgentTouchFix.Member::get_CanWrite()
		IL_0006: brtrue.s IL_000a

		IL_0008: ldc.i4.0
		IL_0009: ret

		IL_000a: nop
		.try
		{
			IL_000b: ldarg.0
			IL_000c: call instance bool AgentTouchFix.Member::get_IsStatic()
			IL_0011: brtrue.s IL_0016

			IL_0013: ldarg.1
			IL_0014: br.s IL_0017

			IL_0016: ldnull

			IL_0017: stloc.0
			IL_0018: ldarg.0
			IL_0019: ldfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::_field
			IL_001e: ldnull
			IL_001f: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0024: brfalse.s IL_0037

			IL_0026: ldarg.0
			IL_0027: ldfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.Member::_field
			IL_002c: ldloc.0
			IL_002d: ldarg.2
			IL_002e: callvirt instance void [System.Runtime]System.Reflection.FieldInfo::SetValue(object, object)
			IL_0033: ldc.i4.1
			IL_0034: stloc.1
			IL_0035: leave.s IL_0075

			IL_0037: ldarg.0
			IL_0038: ldfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
			IL_003d: ldnull
			IL_003e: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_0043: brtrue.s IL_0053

			IL_0045: ldarg.0
			IL_0046: ldfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
			IL_004b: ldc.i4.1
			IL_004c: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.PropertyInfo::GetSetMethod(bool)
			IL_0051: br.s IL_0054

			IL_0053: ldnull

			IL_0054: ldnull
			IL_0055: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_005a: brfalse.s IL_006e

			IL_005c: ldarg.0
			IL_005d: ldfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.Member::_prop
			IL_0062: ldloc.0
			IL_0063: ldarg.2
			IL_0064: ldnull
			IL_0065: callvirt instance void [System.Runtime]System.Reflection.PropertyInfo::SetValue(object, object, object[])
			IL_006a: ldc.i4.1
			IL_006b: stloc.1
			IL_006c: leave.s IL_0075

			IL_006e: leave.s IL_0073
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0070: pop
			IL_0071: leave.s IL_0073
		} // end handler

		IL_0073: ldc.i4.0
		IL_0074: ret

		IL_0075: ldloc.1
		IL_0076: ret
	} // end of method Member::Set

	.method private hidebysig static 
		bool FieldUsable (
			class [System.Runtime]System.Reflection.FieldInfo f,
			bool needWrite
		) cil managed 
	{
		// Method begins at RVA 0x4b20
		// Header size: 1
		// Code size: 36 (0x24)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_0007: brfalse.s IL_000b

		IL_0009: ldc.i4.0
		IL_000a: ret

		IL_000b: ldarg.1
		IL_000c: brtrue.s IL_0010

		IL_000e: ldc.i4.1
		IL_000f: ret

		IL_0010: ldarg.0
		IL_0011: callvirt instance bool [System.Runtime]System.Reflection.FieldInfo::get_IsInitOnly()
		IL_0016: brtrue.s IL_0022

		IL_0018: ldarg.0
		IL_0019: callvirt instance bool [System.Runtime]System.Reflection.FieldInfo::get_IsLiteral()
		IL_001e: ldc.i4.0
		IL_001f: ceq
		IL_0021: ret

		IL_0022: ldc.i4.0
		IL_0023: ret
	} // end of method Member::FieldUsable

	.method private hidebysig static 
		bool PropertyUsable (
			class [System.Runtime]System.Reflection.PropertyInfo p,
			bool needWrite
		) cil managed 
	{
		// Method begins at RVA 0x4b45
		// Header size: 1
		// Code size: 56 (0x38)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_0007: brtrue.s IL_0018

		IL_0009: ldarg.0
		IL_000a: ldc.i4.1
		IL_000b: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.PropertyInfo::GetGetMethod(bool)
		IL_0010: ldnull
		IL_0011: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_0016: brfalse.s IL_001a

		IL_0018: ldc.i4.0
		IL_0019: ret

		IL_001a: ldarg.0
		IL_001b: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
		IL_0020: ldlen
		IL_0021: brfalse.s IL_0025

		IL_0023: ldc.i4.0
		IL_0024: ret

		IL_0025: ldarg.1
		IL_0026: brtrue.s IL_002a

		IL_0028: ldc.i4.1
		IL_0029: ret

		IL_002a: ldarg.0
		IL_002b: ldc.i4.1
		IL_002c: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.PropertyInfo::GetSetMethod(bool)
		IL_0031: ldnull
		IL_0032: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_0037: ret
	} // end of method Member::PropertyUsable

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.FieldInfo FirstField (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4b80
		// Header size: 12
		// Code size: 55 (0x37)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Reflection.FieldInfo,
			[1] class [System.Runtime]System.Reflection.FieldInfo
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: ldc.i4.s 124
			IL_0004: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0009: stloc.0
			IL_000a: ldloc.0
			IL_000b: ldnull
			IL_000c: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0011: brfalse.s IL_0017

			IL_0013: ldloc.0
			IL_0014: stloc.1
			IL_0015: leave.s IL_0035

			IL_0017: ldarg.0
			IL_0018: ldarg.1
			IL_0019: ldc.i4.s 40
			IL_001b: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0020: dup
			IL_0021: brtrue.s IL_002d

			IL_0023: pop
			IL_0024: ldarg.0
			IL_0025: ldarg.1
			IL_0026: ldc.i4.s 36
			IL_0028: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)

			IL_002d: stloc.1
			IL_002e: leave.s IL_0035
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0030: pop
			IL_0031: ldnull
			IL_0032: stloc.1
			IL_0033: leave.s IL_0035
		} // end handler

		IL_0035: ldloc.1
		IL_0036: ret
	} // end of method Member::FirstField

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.PropertyInfo FirstProperty (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4bd4
		// Header size: 12
		// Code size: 86 (0x56)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Reflection.PropertyInfo,
			[1] class [System.Runtime]System.Reflection.PropertyInfo
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: ldc.i4.s 124
			IL_0004: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo [System.Runtime]System.Type::GetProperty(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0009: stloc.0
			IL_000a: ldloc.0
			IL_000b: ldnull
			IL_000c: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_0011: brfalse.s IL_0020

			IL_0013: ldloc.0
			IL_0014: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
			IL_0019: ldlen
			IL_001a: brtrue.s IL_0020

			IL_001c: ldloc.0
			IL_001d: stloc.1
			IL_001e: leave.s IL_0054

			IL_0020: ldarg.0
			IL_0021: ldarg.1
			IL_0022: ldc.i4.s 40
			IL_0024: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo [System.Runtime]System.Type::GetProperty(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0029: dup
			IL_002a: brtrue.s IL_0036

			IL_002c: pop
			IL_002d: ldarg.0
			IL_002e: ldarg.1
			IL_002f: ldc.i4.s 36
			IL_0031: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo [System.Runtime]System.Type::GetProperty(string, valuetype [System.Runtime]System.Reflection.BindingFlags)

			IL_0036: stloc.0
			IL_0037: ldloc.0
			IL_0038: ldnull
			IL_0039: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_003e: brfalse.s IL_004d

			IL_0040: ldloc.0
			IL_0041: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
			IL_0046: ldlen
			IL_0047: brtrue.s IL_004d

			IL_0049: ldloc.0
			IL_004a: stloc.1
			IL_004b: leave.s IL_0054

			IL_004d: leave.s IL_0052
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_004f: pop
			IL_0050: leave.s IL_0052
		} // end handler

		IL_0052: ldnull
		IL_0053: ret

		IL_0054: ldloc.1
		IL_0055: ret
	} // end of method Member::FirstProperty

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.FieldInfo FieldBySweep (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4c48
		// Header size: 12
		// Code size: 62 (0x3e)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Reflection.MemberInfo[],
			[1] int32,
			[2] class [System.Runtime]System.Reflection.FieldInfo,
			[3] class [System.Runtime]System.Reflection.FieldInfo
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: ldc.i4.s 124
			IL_0003: callvirt instance class [System.Runtime]System.Reflection.MemberInfo[] [System.Runtime]System.Type::GetMembers(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0008: stloc.0
			IL_0009: ldc.i4.0
			IL_000a: stloc.1
			IL_000b: br.s IL_002f
			// loop start (head: IL_002f)
				IL_000d: ldloc.0
				IL_000e: ldloc.1
				IL_000f: ldelem.ref
				IL_0010: isinst [System.Runtime]System.Reflection.FieldInfo
				IL_0015: stloc.2
				IL_0016: ldloc.2
				IL_0017: brfalse.s IL_002b

				IL_0019: ldloc.2
				IL_001a: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_001f: ldarg.1
				IL_0020: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_0025: brtrue.s IL_002b

				IL_0027: ldloc.2
				IL_0028: stloc.3
				IL_0029: leave.s IL_003c

				IL_002b: ldloc.1
				IL_002c: ldc.i4.1
				IL_002d: add
				IL_002e: stloc.1

				IL_002f: ldloc.1
				IL_0030: ldloc.0
				IL_0031: ldlen
				IL_0032: conv.i4
				IL_0033: blt.s IL_000d
			// end loop

			IL_0035: leave.s IL_003a
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0037: pop
			IL_0038: leave.s IL_003a
		} // end handler

		IL_003a: ldnull
		IL_003b: ret

		IL_003c: ldloc.3
		IL_003d: ret
	} // end of method Member::FieldBySweep

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.PropertyInfo PropertyBySweep (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x4ca4
		// Header size: 12
		// Code size: 71 (0x47)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Reflection.MemberInfo[],
			[1] int32,
			[2] class [System.Runtime]System.Reflection.PropertyInfo,
			[3] class [System.Runtime]System.Reflection.PropertyInfo
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: ldc.i4.s 124
			IL_0003: callvirt instance class [System.Runtime]System.Reflection.MemberInfo[] [System.Runtime]System.Type::GetMembers(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0008: stloc.0
			IL_0009: ldc.i4.0
			IL_000a: stloc.1
			IL_000b: br.s IL_0038
			// loop start (head: IL_0038)
				IL_000d: ldloc.0
				IL_000e: ldloc.1
				IL_000f: ldelem.ref
				IL_0010: isinst [System.Runtime]System.Reflection.PropertyInfo
				IL_0015: stloc.2
				IL_0016: ldloc.2
				IL_0017: brfalse.s IL_0034

				IL_0019: ldloc.2
				IL_001a: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_001f: ldarg.1
				IL_0020: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_0025: brtrue.s IL_0034

				IL_0027: ldloc.2
				IL_0028: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
				IL_002d: ldlen
				IL_002e: brtrue.s IL_0034

				IL_0030: ldloc.2
				IL_0031: stloc.3
				IL_0032: leave.s IL_0045

				IL_0034: ldloc.1
				IL_0035: ldc.i4.1
				IL_0036: add
				IL_0037: stloc.1

				IL_0038: ldloc.1
				IL_0039: ldloc.0
				IL_003a: ldlen
				IL_003b: conv.i4
				IL_003c: blt.s IL_000d
			// end loop

			IL_003e: leave.s IL_0043
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0040: pop
			IL_0041: leave.s IL_0043
		} // end handler

		IL_0043: ldnull
		IL_0044: ret

		IL_0045: ldloc.3
		IL_0046: ret
	} // end of method Member::PropertyBySweep

	.method private hidebysig static 
		class [System.Runtime]System.Type SafeBase (
			class [System.Runtime]System.Type t
		) cil managed 
	{
		// Method begins at RVA 0x4d08
		// Header size: 12
		// Code size: 16 (0x10)
		.maxstack 1
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_0006: stloc.0
			IL_0007: leave.s IL_000e
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0009: pop
			IL_000a: ldnull
			IL_000b: stloc.0
			IL_000c: leave.s IL_000e
		} // end handler

		IL_000e: ldloc.0
		IL_000f: ret
	} // end of method Member::SafeBase

	.method private hidebysig static 
		class [System.Runtime]System.Type SafeFieldType (
			class [System.Runtime]System.Reflection.FieldInfo f
		) cil managed 
	{
		// Method begins at RVA 0x4d34
		// Header size: 12
		// Code size: 16 (0x10)
		.maxstack 1
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.FieldInfo::get_FieldType()
			IL_0006: stloc.0
			IL_0007: leave.s IL_000e
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0009: pop
			IL_000a: ldnull
			IL_000b: stloc.0
			IL_000c: leave.s IL_000e
		} // end handler

		IL_000e: ldloc.0
		IL_000f: ret
	} // end of method Member::SafeFieldType

	.method private hidebysig static 
		class [System.Runtime]System.Type SafePropertyType (
			class [System.Runtime]System.Reflection.PropertyInfo p
		) cil managed 
	{
		// Method begins at RVA 0x4d60
		// Header size: 12
		// Code size: 16 (0x10)
		.maxstack 1
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.PropertyInfo::get_PropertyType()
			IL_0006: stloc.0
			IL_0007: leave.s IL_000e
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0009: pop
			IL_000a: ldnull
			IL_000b: stloc.0
			IL_000c: leave.s IL_000e
		} // end handler

		IL_000e: ldloc.0
		IL_000f: ret
	} // end of method Member::SafePropertyType

	.method private hidebysig static 
		string NameOf (
			class [System.Runtime]System.Type t
		) cil managed 
	{
		// Method begins at RVA 0x4d8c
		// Header size: 12
		// Code size: 70 (0x46)
		.maxstack 3
		.locals init (
			[0] string,
			[1] string
		)

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0007: brfalse.s IL_000f

		IL_0009: ldstr "?"
		IL_000e: ret

		IL_000f: nop
		.try
		{
			IL_0010: ldarg.0
			IL_0011: callvirt instance string [System.Runtime]System.Type::get_Namespace()
			IL_0016: stloc.0
			IL_0017: ldloc.0
			IL_0018: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
			IL_001d: brtrue.s IL_0032

			IL_001f: ldloc.0
			IL_0020: ldstr "."
			IL_0025: ldarg.0
			IL_0026: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_002b: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0030: br.s IL_0038

			IL_0032: ldarg.0
			IL_0033: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()

			IL_0038: stloc.1
			IL_0039: leave.s IL_0044
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_003b: pop
			IL_003c: ldstr "?"
			IL_0041: stloc.1
			IL_0042: leave.s IL_0044
		} // end handler

		IL_0044: ldloc.1
		IL_0045: ret
	} // end of method Member::NameOf

	// Properties
	.property instance class [System.Runtime]System.Type ValueType()
	{
		.get instance class [System.Runtime]System.Type AgentTouchFix.Member::get_ValueType()
	}
	.property instance bool IsStatic()
	{
		.get instance bool AgentTouchFix.Member::get_IsStatic()
	}
	.property instance bool CanWrite()
	{
		.get instance bool AgentTouchFix.Member::get_CanWrite()
	}
	.property instance string Kind()
	{
		.get instance string AgentTouchFix.Member::get_Kind()
	}
	.property instance string DeclaringTypeName()
	{
		.get instance string AgentTouchFix.Member::get_DeclaringTypeName()
	}

} // end of class AgentTouchFix.Member

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.MemberChoice
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal int32 None = int32(0)
	.field assembly static literal int32 Field = int32(1)
	.field assembly static literal int32 Property = int32(2)
	.field assembly static literal int32 Reject = int32(0)
	.field assembly static literal int32 ThingOverload = int32(1)
	.field assembly static literal int32 DefOverload = int32(2)
	.field assembly static literal int32 StandableNone = int32(0)
	.field assembly static literal int32 StandableStatic = int32(1)
	.field assembly static literal int32 StandableInstance = int32(2)

	// Methods
	.method assembly hidebysig static 
		int32 Choose (
			bool fieldUsable,
			bool propertyUsable,
			bool preferField
		) cil managed 
	{
		// Method begins at RVA 0x4df0
		// Header size: 1
		// Code size: 27 (0x1b)
		.maxstack 8

		IL_0000: ldarg.2
		IL_0001: brfalse.s IL_000f

		IL_0003: ldarg.0
		IL_0004: brfalse.s IL_0008

		IL_0006: ldc.i4.1
		IL_0007: ret

		IL_0008: ldarg.1
		IL_0009: brfalse.s IL_000d

		IL_000b: ldc.i4.2
		IL_000c: ret

		IL_000d: ldc.i4.0
		IL_000e: ret

		IL_000f: ldarg.1
		IL_0010: brfalse.s IL_0014

		IL_0012: ldc.i4.2
		IL_0013: ret

		IL_0014: ldarg.0
		IL_0015: brfalse.s IL_0019

		IL_0017: ldc.i4.1
		IL_0018: ret

		IL_0019: ldc.i4.0
		IL_001a: ret
	} // end of method MemberChoice::Choose

	.method assembly hidebysig static 
		string Name (
			int32 kind
		) cil managed 
	{
		// Method begins at RVA 0x4e0c
		// Header size: 1
		// Code size: 26 (0x1a)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldc.i4.1
		IL_0002: bne.un.s IL_000a

		IL_0004: ldstr "field"
		IL_0009: ret

		IL_000a: ldarg.0
		IL_000b: ldc.i4.2
		IL_000c: bne.un.s IL_0014

		IL_000e: ldstr "property"
		IL_0013: ret

		IL_0014: ldstr "none"
		IL_0019: ret
	} // end of method MemberChoice::Name

	.method assembly hidebysig static 
		int32 GetIconFor (
			bool firstIsThing,
			bool firstIsThingDef,
			bool hasByRefMaterial,
			bool hasByRefColor
		) cil managed 
	{
		// Method begins at RVA 0x4e27
		// Header size: 1
		// Code size: 20 (0x14)
		.maxstack 8

		IL_0000: ldarg.2
		IL_0001: brtrue.s IL_0005

		IL_0003: ldc.i4.0
		IL_0004: ret

		IL_0005: ldarg.0
		IL_0006: brfalse.s IL_000d

		IL_0008: ldarg.3
		IL_0009: ldc.i4.0
		IL_000a: cgt.un
		IL_000c: ret

		IL_000d: ldarg.1
		IL_000e: brfalse.s IL_0012

		IL_0010: ldc.i4.2
		IL_0011: ret

		IL_0012: ldc.i4.0
		IL_0013: ret
	} // end of method MemberChoice::GetIconFor

	.method assembly hidebysig static 
		int32 Standable (
			bool staticFound,
			bool instanceFound
		) cil managed 
	{
		// Method begins at RVA 0x4e3c
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_0005

		IL_0003: ldc.i4.1
		IL_0004: ret

		IL_0005: ldarg.1
		IL_0006: brfalse.s IL_000a

		IL_0008: ldc.i4.2
		IL_0009: ret

		IL_000a: ldc.i4.0
		IL_000b: ret
	} // end of method MemberChoice::Standable

	.method assembly hidebysig static 
		string StandableName (
			int32 kind
		) cil managed 
	{
		// Method begins at RVA 0x4e49
		// Header size: 1
		// Code size: 26 (0x1a)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldc.i4.1
		IL_0002: bne.un.s IL_000a

		IL_0004: ldstr "static"
		IL_0009: ret

		IL_000a: ldarg.0
		IL_000b: ldc.i4.2
		IL_000c: bne.un.s IL_0014

		IL_000e: ldstr "instance"
		IL_0013: ret

		IL_0014: ldstr "none"
		IL_0019: ret
	} // end of method MemberChoice::StandableName

} // end of class AgentTouchFix.MemberChoice

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.Refl
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal string P = "[AgentTouchFix] "
	.field assembly static initonly string LogPath
	.field private static literal int64 MaxLogBytes = int64(1048576)
	.field private static initonly object _lock
	.field private static class [System.Runtime]System.IO.FileStream _fs
	.field private static class [System.Runtime]System.IO.StreamWriter _w
	.field private static int64 _written
	.field private static int32 _errLogged

	// Methods
	.method assembly hidebysig static 
		void Info (
			string m
		) cil managed 
	{
		// Method begins at RVA 0x4e64
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldstr "INFO"
		IL_0005: ldarg.0
		IL_0006: call void AgentTouchFix.Refl::Write(string, string)
		IL_000b: ret
	} // end of method Refl::Info

	.method assembly hidebysig static 
		void Warn (
			string m
		) cil managed 
	{
		// Method begins at RVA 0x4e71
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldstr "WARN"
		IL_0005: ldarg.0
		IL_0006: call void AgentTouchFix.Refl::Write(string, string)
		IL_000b: ret
	} // end of method Refl::Warn

	.method assembly hidebysig static 
		void ErrOnce (
			string m
		) cil managed 
	{
		// Method begins at RVA 0x4e80
		// Header size: 12
		// Code size: 46 (0x2e)
		.maxstack 2

		IL_0000: ldstr "ERROR"
		IL_0005: ldarg.0
		IL_0006: call void AgentTouchFix.Refl::Write(string, string)
		IL_000b: ldsflda int32 AgentTouchFix.Refl::_errLogged
		IL_0010: ldc.i4.1
		IL_0011: call int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&, int32)
		IL_0016: brtrue.s IL_002d
		.try
		{
			IL_0018: ldstr "[AgentTouchFix] "
			IL_001d: ldarg.0
			IL_001e: call string [System.Runtime]System.String::Concat(string, string)
			IL_0023: call void ['Assembly-CSharp']Verse.Log::Error(string)
			IL_0028: leave.s IL_002d
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_002a: pop
			IL_002b: leave.s IL_002d
		} // end handler

		IL_002d: ret
	} // end of method Refl::ErrOnce

	.method private hidebysig static 
		void Write (
			string level,
			string m
		) cil managed 
	{
		// Method begins at RVA 0x4ecc
		// Header size: 12
		// Code size: 174 (0xae)
		.maxstack 5
		.locals init (
			[0] object,
			[1] bool,
			[2] string,
			[3] valuetype [System.Runtime]System.DateTime
		)

		.try
		{
			IL_0000: ldsfld object AgentTouchFix.Refl::_lock
			IL_0005: stloc.0
			IL_0006: ldc.i4.0
			IL_0007: stloc.1
			.try
			{
				IL_0008: ldloc.0
				IL_0009: ldloca.s 1
				IL_000b: call void [System.Threading]System.Threading.Monitor::Enter(object, bool&)
				IL_0010: ldsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
				IL_0015: brtrue.s IL_001c

				IL_0017: call void AgentTouchFix.Refl::Open()

				IL_001c: ldsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
				IL_0021: brtrue.s IL_0028

				IL_0023: leave IL_00ad

				IL_0028: ldc.i4.5
				IL_0029: newarr [System.Runtime]System.String
				IL_002e: dup
				IL_002f: ldc.i4.0
				IL_0030: call valuetype [System.Runtime]System.DateTime [System.Runtime]System.DateTime::get_Now()
				IL_0035: stloc.3
				IL_0036: ldloca.s 3
				IL_0038: ldstr "HH:mm:ss.fff"
				IL_003d: call instance string [System.Runtime]System.DateTime::ToString(string)
				IL_0042: stelem.ref
				IL_0043: dup
				IL_0044: ldc.i4.1
				IL_0045: ldstr " "
				IL_004a: stelem.ref
				IL_004b: dup
				IL_004c: ldc.i4.2
				IL_004d: ldarg.0
				IL_004e: stelem.ref
				IL_004f: dup
				IL_0050: ldc.i4.3
				IL_0051: ldstr " "
				IL_0056: stelem.ref
				IL_0057: dup
				IL_0058: ldc.i4.4
				IL_0059: ldarg.1
				IL_005a: stelem.ref
				IL_005b: call string [System.Runtime]System.String::Concat(string[])
				IL_0060: stloc.2
				IL_0061: ldsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
				IL_0066: ldloc.2
				IL_0067: callvirt instance void [System.Runtime]System.IO.TextWriter::WriteLine(string)
				IL_006c: ldsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
				IL_0071: callvirt instance void [System.Runtime]System.IO.TextWriter::Flush()
				IL_0076: ldsfld int64 AgentTouchFix.Refl::_written
				IL_007b: ldloc.2
				IL_007c: callvirt instance int32 [System.Runtime]System.String::get_Length()
				IL_0081: ldc.i4.2
				IL_0082: add
				IL_0083: conv.i8
				IL_0084: add
				IL_0085: stsfld int64 AgentTouchFix.Refl::_written
				IL_008a: ldsfld int64 AgentTouchFix.Refl::_written
				IL_008f: ldc.i4 1048576
				IL_0094: conv.i8
				IL_0095: ble.s IL_009c

				IL_0097: call void AgentTouchFix.Refl::Close()

				IL_009c: leave.s IL_00a8
			} // end .try
			finally
			{
				IL_009e: ldloc.1
				IL_009f: brfalse.s IL_00a7

				IL_00a1: ldloc.0
				IL_00a2: call void [System.Threading]System.Threading.Monitor::Exit(object)

				IL_00a7: endfinally
			} // end handler

			IL_00a8: leave.s IL_00ad
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_00aa: pop
			IL_00ab: leave.s IL_00ad
		} // end handler

		IL_00ad: ret
	} // end of method Refl::Write

	.method private hidebysig static 
		void Open () cil managed 
	{
		// Method begins at RVA 0x4fa4
		// Header size: 12
		// Code size: 92 (0x5c)
		.maxstack 4
		.locals init (
			[0] string
		)

		.try
		{
			IL_0000: ldsfld string AgentTouchFix.Refl::LogPath
			IL_0005: call string [System.Runtime]System.IO.Path::GetDirectoryName(string)
			IL_000a: stloc.0
			IL_000b: ldloc.0
			IL_000c: call bool [System.Runtime]System.String::IsNullOrEmpty(string)
			IL_0011: brtrue.s IL_001a

			IL_0013: ldloc.0
			IL_0014: call class [System.Runtime]System.IO.DirectoryInfo [System.Runtime]System.IO.Directory::CreateDirectory(string)
			IL_0019: pop

			IL_001a: ldsfld string AgentTouchFix.Refl::LogPath
			IL_001f: ldc.i4.6
			IL_0020: ldc.i4.2
			IL_0021: ldc.i4.3
			IL_0022: newobj instance void [System.Runtime]System.IO.FileStream::.ctor(string, valuetype [System.Runtime]System.IO.FileMode, valuetype [System.Runtime]System.IO.FileAccess, valuetype [System.Runtime]System.IO.FileShare)
			IL_0027: stsfld class [System.Runtime]System.IO.FileStream AgentTouchFix.Refl::_fs
			IL_002c: ldsfld class [System.Runtime]System.IO.FileStream AgentTouchFix.Refl::_fs
			IL_0031: ldc.i4.0
			IL_0032: newobj instance void [System.Text.Encoding.Extensions]System.Text.UTF8Encoding::.ctor(bool)
			IL_0037: newobj instance void [System.Runtime]System.IO.StreamWriter::.ctor(class [System.Runtime]System.IO.Stream, class [System.Runtime]System.Text.Encoding)
			IL_003c: stsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
			IL_0041: ldsfld class [System.Runtime]System.IO.FileStream AgentTouchFix.Refl::_fs
			IL_0046: callvirt instance int64 [System.Runtime]System.IO.Stream::get_Length()
			IL_004b: stsfld int64 AgentTouchFix.Refl::_written
			IL_0050: leave.s IL_005b
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0052: pop
			IL_0053: ldnull
			IL_0054: stsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
			IL_0059: leave.s IL_005b
		} // end handler

		IL_005b: ret
	} // end of method Refl::Open

	.method private hidebysig static 
		void Close () cil managed 
	{
		// Method begins at RVA 0x501c
		// Header size: 12
		// Code size: 57 (0x39)
		.maxstack 2

		.try
		{
			IL_0000: ldsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
			IL_0005: dup
			IL_0006: brtrue.s IL_000b

			IL_0008: pop
			IL_0009: br.s IL_0010

			IL_000b: callvirt instance void [System.Runtime]System.IO.TextWriter::Flush()

			IL_0010: ldsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
			IL_0015: dup
			IL_0016: brtrue.s IL_001b

			IL_0018: pop
			IL_0019: br.s IL_0020

			IL_001b: call instance void [System.Runtime]System.IO.TextWriter::Dispose()

			IL_0020: leave.s IL_0025
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0022: pop
			IL_0023: leave.s IL_0025
		} // end handler

		IL_0025: ldnull
		IL_0026: stsfld class [System.Runtime]System.IO.StreamWriter AgentTouchFix.Refl::_w
		IL_002b: ldnull
		IL_002c: stsfld class [System.Runtime]System.IO.FileStream AgentTouchFix.Refl::_fs
		IL_0031: ldc.i4.0
		IL_0032: conv.i8
		IL_0033: stsfld int64 AgentTouchFix.Refl::_written
		IL_0038: ret
	} // end of method Refl::Close

	.method assembly hidebysig static 
		class [System.Runtime]System.Type T (
			string fullName
		) cil managed 
	{
		// Method begins at RVA 0x5074
		// Header size: 12
		// Code size: 58 (0x3a)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Reflection.Assembly[],
			[1] int32,
			[2] class [System.Runtime]System.Type,
			[3] class [System.Runtime]System.Type
		)

		.try
		{
			IL_0000: call class [System.Runtime]System.AppDomain [System.Runtime]System.AppDomain::get_CurrentDomain()
			IL_0005: callvirt instance class [System.Runtime]System.Reflection.Assembly[] [System.Runtime]System.AppDomain::GetAssemblies()
			IL_000a: stloc.0
			IL_000b: ldc.i4.0
			IL_000c: stloc.1
			IL_000d: br.s IL_002b
			// loop start (head: IL_002b)
				IL_000f: ldloc.0
				IL_0010: ldloc.1
				IL_0011: ldelem.ref
				IL_0012: ldarg.0
				IL_0013: ldc.i4.0
				IL_0014: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.Assembly::GetType(string, bool)
				IL_0019: stloc.2
				IL_001a: ldloc.2
				IL_001b: ldnull
				IL_001c: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_0021: brfalse.s IL_0027

				IL_0023: ldloc.2
				IL_0024: stloc.3
				IL_0025: leave.s IL_0038

				IL_0027: ldloc.1
				IL_0028: ldc.i4.1
				IL_0029: add
				IL_002a: stloc.1

				IL_002b: ldloc.1
				IL_002c: ldloc.0
				IL_002d: ldlen
				IL_002e: conv.i4
				IL_002f: blt.s IL_000f
			// end loop

			IL_0031: leave.s IL_0036
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0033: pop
			IL_0034: leave.s IL_0036
		} // end handler

		IL_0036: ldnull
		IL_0037: ret

		IL_0038: ldloc.3
		IL_0039: ret
	} // end of method Refl::T

	.method assembly hidebysig static 
		class [System.Runtime]System.Reflection.MethodInfo M (
			class [System.Runtime]System.Type t,
			string name,
			[opt] int32 argc
		) cil managed 
	{
		.param [3] = int32(-1)
		// Method begins at RVA 0x50cc
		// Header size: 12
		// Code size: 71 (0x47)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Reflection.MethodInfo[],
			[1] int32,
			[2] class [System.Runtime]System.Reflection.MethodInfo
		)

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0007: brfalse.s IL_000b

		IL_0009: ldnull
		IL_000a: ret

		IL_000b: ldarg.0
		IL_000c: ldc.i4.s 60
		IL_000e: callvirt instance class [System.Runtime]System.Reflection.MethodInfo[] [System.Runtime]System.Type::GetMethods(valuetype [System.Runtime]System.Reflection.BindingFlags)
		IL_0013: stloc.0
		IL_0014: ldc.i4.0
		IL_0015: stloc.1
		IL_0016: br.s IL_003f
		// loop start (head: IL_003f)
			IL_0018: ldloc.0
			IL_0019: ldloc.1
			IL_001a: ldelem.ref
			IL_001b: stloc.2
			IL_001c: ldloc.2
			IL_001d: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0022: ldarg.1
			IL_0023: call bool [System.Runtime]System.String::op_Inequality(string, string)
			IL_0028: brtrue.s IL_003b

			IL_002a: ldarg.2
			IL_002b: ldc.i4.0
			IL_002c: blt.s IL_0039

			IL_002e: ldloc.2
			IL_002f: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
			IL_0034: ldlen
			IL_0035: conv.i4
			IL_0036: ldarg.2
			IL_0037: bne.un.s IL_003b

			IL_0039: ldloc.2
			IL_003a: ret

			IL_003b: ldloc.1
			IL_003c: ldc.i4.1
			IL_003d: add
			IL_003e: stloc.1

			IL_003f: ldloc.1
			IL_0040: ldloc.0
			IL_0041: ldlen
			IL_0042: conv.i4
			IL_0043: blt.s IL_0018
		// end loop

		IL_0045: ldnull
		IL_0046: ret
	} // end of method Refl::M

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x511f
		// Header size: 1
		// Code size: 21 (0x15)
		.maxstack 8

		IL_0000: ldstr "/data/data/com.ports1de.waylith/files/game/agenttouchfix.log"
		IL_0005: stsfld string AgentTouchFix.Refl::LogPath
		IL_000a: newobj instance void [System.Runtime]System.Object::.ctor()
		IL_000f: stsfld object AgentTouchFix.Refl::_lock
		IL_0014: ret
	} // end of method Refl::.cctor

} // end of class AgentTouchFix.Refl

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.TestSpawn
	extends [System.Runtime]System.Object
{
	// Nested Types
	.class nested private auto ansi sealed beforefieldinit '<Enumerate>d__66'
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>,
		           [System.Runtime]System.Collections.IEnumerable,
		           class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>,
		           [System.Runtime]System.Collections.IEnumerator,
		           [System.Runtime]System.IDisposable
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field private int32 '<>1__state'
		.field private object '<>2__current'
		.field private int32 '<>l__initialThreadId'
		.field private object collection
		.field public object '<>3__collection'
		.field private class [System.Runtime]System.Collections.IEnumerator '<>7__wrap1'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				int32 '<>1__state'
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x6c9c
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
			IL_000d: ldarg.0
			IL_000e: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0013: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>l__initialThreadId'
			IL_0018: ret
		} // end of method '<Enumerate>d__66'::.ctor

		.method private final hidebysig newslot virtual 
			instance void System.IDisposable.Dispose () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.IDisposable::Dispose()
			// Method begins at RVA 0x6cb8
			// Header size: 12
			// Code size: 42 (0x2a)
			.maxstack 2
			.locals init (
				[0] int32
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
			IL_0006: stloc.0
			IL_0007: ldloc.0
			IL_0008: ldc.i4.s -3
			IL_000a: beq.s IL_0010

			IL_000c: ldloc.0
			IL_000d: ldc.i4.1
			IL_000e: bne.un.s IL_001a

			IL_0010: nop
			.try
			{
				IL_0011: leave.s IL_001a
			} // end .try
			finally
			{
				IL_0013: ldarg.0
				IL_0014: call instance void AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>m__Finally1'()
				IL_0019: endfinally
			} // end handler

			IL_001a: ldarg.0
			IL_001b: ldnull
			IL_001c: stfld class [System.Runtime]System.Collections.IEnumerator AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>7__wrap1'
			IL_0021: ldarg.0
			IL_0022: ldc.i4.s -2
			IL_0024: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
			IL_0029: ret
		} // end of method '<Enumerate>d__66'::System.IDisposable.Dispose

		.method private final hidebysig newslot virtual 
			instance bool MoveNext () cil managed 
		{
			.override method instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
			// Method begins at RVA 0x6d00
			// Header size: 12
			// Code size: 158 (0x9e)
			.maxstack 2
			.locals init (
				[0] bool,
				[1] int32,
				[2] class [System.Runtime]System.Collections.IEnumerable,
				[3] object
			)

			.try
			{
				IL_0000: ldarg.0
				IL_0001: ldfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
				IL_0006: stloc.1
				IL_0007: ldloc.1
				IL_0008: brfalse.s IL_0015

				IL_000a: ldloc.1
				IL_000b: ldc.i4.1
				IL_000c: beq.s IL_006f

				IL_000e: ldc.i4.0
				IL_000f: stloc.0
				IL_0010: leave IL_009c

				IL_0015: ldarg.0
				IL_0016: ldc.i4.m1
				IL_0017: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
				IL_001c: ldarg.0
				IL_001d: ldfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::collection
				IL_0022: brtrue.s IL_0028

				IL_0024: ldc.i4.0
				IL_0025: stloc.0
				IL_0026: leave.s IL_009c

				IL_0028: ldarg.0
				IL_0029: ldfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::collection
				IL_002e: isinst [System.Runtime]System.Collections.IEnumerable
				IL_0033: stloc.2
				IL_0034: ldloc.2
				IL_0035: brtrue.s IL_003b

				IL_0037: ldc.i4.0
				IL_0038: stloc.0
				IL_0039: leave.s IL_009c

				IL_003b: ldarg.0
				IL_003c: ldloc.2
				IL_003d: callvirt instance class [System.Runtime]System.Collections.IEnumerator [System.Runtime]System.Collections.IEnumerable::GetEnumerator()
				IL_0042: stfld class [System.Runtime]System.Collections.IEnumerator AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>7__wrap1'
				IL_0047: ldarg.0
				IL_0048: ldc.i4.s -3
				IL_004a: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
				IL_004f: br.s IL_0077

				IL_0051: ldarg.0
				IL_0052: ldfld class [System.Runtime]System.Collections.IEnumerator AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>7__wrap1'
				IL_0057: callvirt instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
				IL_005c: stloc.3
				IL_005d: ldarg.0
				IL_005e: ldloc.3
				IL_005f: stfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>2__current'
				IL_0064: ldarg.0
				IL_0065: ldc.i4.1
				IL_0066: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
				IL_006b: ldc.i4.1
				IL_006c: stloc.0
				IL_006d: leave.s IL_009c

				IL_006f: ldarg.0
				IL_0070: ldc.i4.s -3
				IL_0072: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'

				IL_0077: ldarg.0
				IL_0078: ldfld class [System.Runtime]System.Collections.IEnumerator AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>7__wrap1'
				IL_007d: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_0082: brtrue.s IL_0051

				IL_0084: ldarg.0
				IL_0085: call instance void AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>m__Finally1'()
				IL_008a: ldarg.0
				IL_008b: ldnull
				IL_008c: stfld class [System.Runtime]System.Collections.IEnumerator AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>7__wrap1'
				IL_0091: ldc.i4.0
				IL_0092: stloc.0
				IL_0093: leave.s IL_009c
			} // end .try
			fault
			{
				IL_0095: ldarg.0
				IL_0096: call instance void AgentTouchFix.TestSpawn/'<Enumerate>d__66'::System.IDisposable.Dispose()
				IL_009b: endfinally
			} // end handler

			IL_009c: ldloc.0
			IL_009d: ret
		} // end of method '<Enumerate>d__66'::MoveNext

		.method private hidebysig 
			instance void '<>m__Finally1' () cil managed 
		{
			// Method begins at RVA 0x6dbc
			// Header size: 12
			// Code size: 29 (0x1d)
			.maxstack 2
			.locals init (
				[0] class [System.Runtime]System.IDisposable
			)

			IL_0000: ldarg.0
			IL_0001: ldc.i4.m1
			IL_0002: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
			IL_0007: ldarg.0
			IL_0008: ldfld class [System.Runtime]System.Collections.IEnumerator AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>7__wrap1'
			IL_000d: isinst [System.Runtime]System.IDisposable
			IL_0012: stloc.0
			IL_0013: ldloc.0
			IL_0014: brfalse.s IL_001c

			IL_0016: ldloc.0
			IL_0017: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_001c: ret
		} // end of method '<Enumerate>d__66'::'<>m__Finally1'

		.method private final hidebysig specialname newslot virtual 
			instance object 'System.Collections.Generic.IEnumerator<System.Object>.get_Current' () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>::get_Current()
			// Method begins at RVA 0x6de5
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>2__current'
			IL_0006: ret
		} // end of method '<Enumerate>d__66'::'System.Collections.Generic.IEnumerator<System.Object>.get_Current'

		.method private final hidebysig newslot virtual 
			instance void System.Collections.IEnumerator.Reset () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.Collections.IEnumerator::Reset()
			// Method begins at RVA 0x6ded
			// Header size: 1
			// Code size: 6 (0x6)
			.maxstack 8

			IL_0000: newobj instance void [System.Runtime]System.NotSupportedException::.ctor()
			IL_0005: throw
		} // end of method '<Enumerate>d__66'::System.Collections.IEnumerator.Reset

		.method private final hidebysig specialname newslot virtual 
			instance object System.Collections.IEnumerator.get_Current () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
			// Method begins at RVA 0x6df4
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>2__current'
			IL_0006: ret
		} // end of method '<Enumerate>d__66'::System.Collections.IEnumerator.get_Current

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<object> 'System.Collections.Generic.IEnumerable<System.Object>.GetEnumerator' () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0x6dfc
			// Header size: 12
			// Code size: 55 (0x37)
			.maxstack 2
			.locals init (
				[0] class AgentTouchFix.TestSpawn/'<Enumerate>d__66'
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
			IL_0006: ldc.i4.s -2
			IL_0008: bne.un.s IL_0022

			IL_000a: ldarg.0
			IL_000b: ldfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>l__initialThreadId'
			IL_0010: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0015: bne.un.s IL_0022

			IL_0017: ldarg.0
			IL_0018: ldc.i4.0
			IL_0019: stfld int32 AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>1__state'
			IL_001e: ldarg.0
			IL_001f: stloc.0
			IL_0020: br.s IL_0029

			IL_0022: ldc.i4.0
			IL_0023: newobj instance void AgentTouchFix.TestSpawn/'<Enumerate>d__66'::.ctor(int32)
			IL_0028: stloc.0

			IL_0029: ldloc.0
			IL_002a: ldarg.0
			IL_002b: ldfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>3__collection'
			IL_0030: stfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::collection
			IL_0035: ldloc.0
			IL_0036: ret
		} // end of method '<Enumerate>d__66'::'System.Collections.Generic.IEnumerable<System.Object>.GetEnumerator'

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.IEnumerator System.Collections.IEnumerable.GetEnumerator () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.IEnumerator [System.Runtime]System.Collections.IEnumerable::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
					01 00 01 00 00
				)
			// Method begins at RVA 0x6e3f
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<object> AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'System.Collections.Generic.IEnumerable<System.Object>.GetEnumerator'()
			IL_0006: ret
		} // end of method '<Enumerate>d__66'::System.Collections.IEnumerable.GetEnumerator

		// Properties
		.property instance object 'System.Collections.Generic.IEnumerator<System.Object>.Current'()
		{
			.get instance object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'System.Collections.Generic.IEnumerator<System.Object>.get_Current'()
		}
		.property instance object System.Collections.IEnumerator.Current()
		{
			.get instance object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::System.Collections.IEnumerator.get_Current()
		}

	} // end of class <Enumerate>d__66

	.class nested private auto ansi sealed beforefieldinit '<PlayerPawns>d__53'
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>,
		           [System.Runtime]System.Collections.IEnumerable,
		           class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>,
		           [System.Runtime]System.Collections.IEnumerator,
		           [System.Runtime]System.IDisposable
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field private int32 '<>1__state'
		.field private object '<>2__current'
		.field private int32 '<>l__initialThreadId'
		.field private object map
		.field public object '<>3__map'
		.field private object player
		.field public object '<>3__player'
		.field private valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object> '<>7__wrap1'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				int32 '<>1__state'
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x6e47
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
			IL_000d: ldarg.0
			IL_000e: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0013: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>l__initialThreadId'
			IL_0018: ret
		} // end of method '<PlayerPawns>d__53'::.ctor

		.method private final hidebysig newslot virtual 
			instance void System.IDisposable.Dispose () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.IDisposable::Dispose()
			// Method begins at RVA 0x6e64
			// Header size: 12
			// Code size: 47 (0x2f)
			.maxstack 2
			.locals init (
				[0] int32
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
			IL_0006: stloc.0
			IL_0007: ldloc.0
			IL_0008: ldc.i4.s -3
			IL_000a: beq.s IL_0010

			IL_000c: ldloc.0
			IL_000d: ldc.i4.1
			IL_000e: bne.un.s IL_001a

			IL_0010: nop
			.try
			{
				IL_0011: leave.s IL_001a
			} // end .try
			finally
			{
				IL_0013: ldarg.0
				IL_0014: call instance void AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>m__Finally1'()
				IL_0019: endfinally
			} // end handler

			IL_001a: ldarg.0
			IL_001b: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object> AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>7__wrap1'
			IL_0020: initobj valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>
			IL_0026: ldarg.0
			IL_0027: ldc.i4.s -2
			IL_0029: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
			IL_002e: ret
		} // end of method '<PlayerPawns>d__53'::System.IDisposable.Dispose

		.method private final hidebysig newslot virtual 
			instance bool MoveNext () cil managed 
		{
			.override method instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
			// Method begins at RVA 0x6eb0
			// Header size: 12
			// Code size: 164 (0xa4)
			.maxstack 2
			.locals init (
				[0] bool,
				[1] int32,
				[2] object
			)

			.try
			{
				IL_0000: ldarg.0
				IL_0001: ldfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
				IL_0006: stloc.1
				IL_0007: ldloc.1
				IL_0008: brfalse.s IL_0015

				IL_000a: ldloc.1
				IL_000b: ldc.i4.1
				IL_000c: beq.s IL_0070

				IL_000e: ldc.i4.0
				IL_000f: stloc.0
				IL_0010: leave IL_00a2

				IL_0015: ldarg.0
				IL_0016: ldc.i4.m1
				IL_0017: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
				IL_001c: ldarg.0
				IL_001d: ldarg.0
				IL_001e: ldfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::map
				IL_0023: call class [System.Collections]System.Collections.Generic.List`1<object> AgentTouchFix.TestSpawn::PawnsOn(object)
				IL_0028: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<object>::GetEnumerator()
				IL_002d: stfld valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object> AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>7__wrap1'
				IL_0032: ldarg.0
				IL_0033: ldc.i4.s -3
				IL_0035: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
				IL_003a: br.s IL_0078

				IL_003c: ldarg.0
				IL_003d: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object> AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>7__wrap1'
				IL_0042: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>::get_Current()
				IL_0047: stloc.2
				IL_0048: ldloc.2
				IL_0049: call bool AgentTouchFix.TestSpawn::IsPawn(object)
				IL_004e: brfalse.s IL_0078

				IL_0050: ldloc.2
				IL_0051: call object AgentTouchFix.TestSpawn::FactionOf(object)
				IL_0056: ldarg.0
				IL_0057: ldfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::player
				IL_005c: bne.un.s IL_0078

				IL_005e: ldarg.0
				IL_005f: ldloc.2
				IL_0060: stfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>2__current'
				IL_0065: ldarg.0
				IL_0066: ldc.i4.1
				IL_0067: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
				IL_006c: ldc.i4.1
				IL_006d: stloc.0
				IL_006e: leave.s IL_00a2

				IL_0070: ldarg.0
				IL_0071: ldc.i4.s -3
				IL_0073: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'

				IL_0078: ldarg.0
				IL_0079: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object> AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>7__wrap1'
				IL_007e: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>::MoveNext()
				IL_0083: brtrue.s IL_003c

				IL_0085: ldarg.0
				IL_0086: call instance void AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>m__Finally1'()
				IL_008b: ldarg.0
				IL_008c: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object> AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>7__wrap1'
				IL_0091: initobj valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>
				IL_0097: ldc.i4.0
				IL_0098: stloc.0
				IL_0099: leave.s IL_00a2
			} // end .try
			fault
			{
				IL_009b: ldarg.0
				IL_009c: call instance void AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::System.IDisposable.Dispose()
				IL_00a1: endfinally
			} // end handler

			IL_00a2: ldloc.0
			IL_00a3: ret
		} // end of method '<PlayerPawns>d__53'::MoveNext

		.method private hidebysig 
			instance void '<>m__Finally1' () cil managed 
		{
			// Method begins at RVA 0x6f70
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldc.i4.m1
			IL_0002: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
			IL_0007: ldarg.0
			IL_0008: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object> AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>7__wrap1'
			IL_000d: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>
			IL_0013: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0018: ret
		} // end of method '<PlayerPawns>d__53'::'<>m__Finally1'

		.method private final hidebysig specialname newslot virtual 
			instance object 'System.Collections.Generic.IEnumerator<System.Object>.get_Current' () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>::get_Current()
			// Method begins at RVA 0x6f8a
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>2__current'
			IL_0006: ret
		} // end of method '<PlayerPawns>d__53'::'System.Collections.Generic.IEnumerator<System.Object>.get_Current'

		.method private final hidebysig newslot virtual 
			instance void System.Collections.IEnumerator.Reset () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.Collections.IEnumerator::Reset()
			// Method begins at RVA 0x6f92
			// Header size: 1
			// Code size: 6 (0x6)
			.maxstack 8

			IL_0000: newobj instance void [System.Runtime]System.NotSupportedException::.ctor()
			IL_0005: throw
		} // end of method '<PlayerPawns>d__53'::System.Collections.IEnumerator.Reset

		.method private final hidebysig specialname newslot virtual 
			instance object System.Collections.IEnumerator.get_Current () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
			// Method begins at RVA 0x6f99
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>2__current'
			IL_0006: ret
		} // end of method '<PlayerPawns>d__53'::System.Collections.IEnumerator.get_Current

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<object> 'System.Collections.Generic.IEnumerable<System.Object>.GetEnumerator' () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0x6fa4
			// Header size: 12
			// Code size: 67 (0x43)
			.maxstack 2
			.locals init (
				[0] class AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
			IL_0006: ldc.i4.s -2
			IL_0008: bne.un.s IL_0022

			IL_000a: ldarg.0
			IL_000b: ldfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>l__initialThreadId'
			IL_0010: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0015: bne.un.s IL_0022

			IL_0017: ldarg.0
			IL_0018: ldc.i4.0
			IL_0019: stfld int32 AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>1__state'
			IL_001e: ldarg.0
			IL_001f: stloc.0
			IL_0020: br.s IL_0029

			IL_0022: ldc.i4.0
			IL_0023: newobj instance void AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::.ctor(int32)
			IL_0028: stloc.0

			IL_0029: ldloc.0
			IL_002a: ldarg.0
			IL_002b: ldfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>3__map'
			IL_0030: stfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::map
			IL_0035: ldloc.0
			IL_0036: ldarg.0
			IL_0037: ldfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>3__player'
			IL_003c: stfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::player
			IL_0041: ldloc.0
			IL_0042: ret
		} // end of method '<PlayerPawns>d__53'::'System.Collections.Generic.IEnumerable<System.Object>.GetEnumerator'

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.IEnumerator System.Collections.IEnumerable.GetEnumerator () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.IEnumerator [System.Runtime]System.Collections.IEnumerable::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
					01 00 01 00 00
				)
			// Method begins at RVA 0x6ff3
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<object> AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'System.Collections.Generic.IEnumerable<System.Object>.GetEnumerator'()
			IL_0006: ret
		} // end of method '<PlayerPawns>d__53'::System.Collections.IEnumerable.GetEnumerator

		// Properties
		.property instance object 'System.Collections.Generic.IEnumerator<System.Object>.Current'()
		{
			.get instance object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'System.Collections.Generic.IEnumerator<System.Object>.get_Current'()
		}
		.property instance object System.Collections.IEnumerator.Current()
		{
			.get instance object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::System.Collections.IEnumerator.get_Current()
		}

	} // end of class <PlayerPawns>d__53


	// Fields
	.field private static literal string HarmonyId = "sleepsheep.waylith.agenttouchfix.testspawn"
	.field private static literal int32 LineCap = int32(20)
	.field private static bool _resolved
	.field private static int32 _warned
	.field private static bool _gateOpen
	.field private static bool _done
	.field private static bool _tickHooked
	.field private static class [System.Runtime]System.Type _tThing
	.field private static class [System.Runtime]System.Type _tDef
	.field private static class [System.Runtime]System.Type _tPawn
	.field private static class [System.Runtime]System.Type _tFaction
	.field private static class [System.Runtime]System.Type _tMap
	.field private static class [System.Runtime]System.Type _tFind
	.field private static class [System.Runtime]System.Type _tBaseContent
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fDef
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fId
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fFaction
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fGraphicInt
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fPawnEquipment
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pId
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pGraphic
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pDefaultGraphic
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pRotation
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pFaction
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pPawnEquipment
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fDefName
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fUiIcon
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pDefName
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pUiIcon
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fMapPawns
	.field private static class [System.Runtime]System.Reflection.FieldInfo _fPawnsSpawned
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pMapPawns
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pPawnsSpawned
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pMaps
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pCurrentMap
	.field private static class [System.Runtime]System.Reflection.PropertyInfo _pPrimary
	.field private static class AgentTouchFix.Member _mOfPlayer
	.field private static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.FieldInfo> _fields
	.field private static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.PropertyInfo> _props
	.field private static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.MethodInfo> _matAt
	.field private static object _badTex

	// Methods
	.method assembly hidebysig static 
		void Install () cil managed 
	{
		// Method begins at RVA 0x5138
		// Header size: 12
		// Code size: 226 (0xe2)
		.maxstack 6
		.locals init (
			[0] class ['0Harmony']HarmonyLib.Harmony,
			[1] class [System.Runtime]System.Reflection.MethodInfo,
			[2] int32,
			[3] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldstr "testspawn: read-only mode (no objects created)"
			IL_0005: call void AgentTouchFix.Refl::Info(string)
			IL_000a: call void AgentTouchFix.TestSpawn::Resolve()
			IL_000f: ldstr "sleepsheep.waylith.agenttouchfix.testspawn"
			IL_0014: newobj instance void ['0Harmony']HarmonyLib.Harmony::.ctor(string)
			IL_0019: stloc.0
			IL_001a: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.TestSpawn::LoadCallback()
			IL_001f: stloc.1
			IL_0020: ldloc.1
			IL_0021: ldnull
			IL_0022: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_0027: brfalse.s IL_0038

			IL_0029: ldstr "testspawn: no load callback found, module inactive"
			IL_002e: call void AgentTouchFix.Refl::Warn(string)
			IL_0033: leave IL_00e1

			IL_0038: ldloc.0
			IL_0039: ldloc.1
			IL_003a: ldnull
			IL_003b: ldtoken AgentTouchFix.TestSpawn
			IL_0040: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0045: ldstr "OnLoadCallback"
			IL_004a: ldc.i4.s 40
			IL_004c: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0051: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
			IL_0056: ldnull
			IL_0057: ldnull
			IL_0058: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
			IL_005d: pop
			IL_005e: ldstr "testspawn: gated on "
			IL_0063: ldloc.1
			IL_0064: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MemberInfo::get_DeclaringType()
			IL_0069: dup
			IL_006a: brtrue.s IL_0070

			IL_006c: pop
			IL_006d: ldnull
			IL_006e: br.s IL_0075

			IL_0070: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()

			IL_0075: ldstr "."
			IL_007a: ldloc.1
			IL_007b: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0080: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_0085: call void AgentTouchFix.Refl::Info(string)
			IL_008a: ldloc.0
			IL_008b: call bool AgentTouchFix.TestSpawn::PatchTick(class ['0Harmony']HarmonyLib.Harmony)
			IL_0090: stsfld bool AgentTouchFix.TestSpawn::_tickHooked
			IL_0095: ldstr "testspawn: tick hooks="
			IL_009a: ldsfld bool AgentTouchFix.TestSpawn::_tickHooked
			IL_009f: ldc.i4.0
			IL_00a0: cgt.un
			IL_00a2: stloc.2
			IL_00a3: ldloca.s 2
			IL_00a5: call instance string [System.Runtime]System.Int32::ToString()
			IL_00aa: ldsfld bool AgentTouchFix.TestSpawn::_tickHooked
			IL_00af: brtrue.s IL_00b8

			IL_00b1: ldstr " (the walk runs inside the load callback)"
			IL_00b6: br.s IL_00bd

			IL_00b8: ldstr ""

			IL_00bd: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_00c2: call void AgentTouchFix.Refl::Info(string)
			IL_00c7: leave.s IL_00e1
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_00c9: stloc.3
			IL_00ca: ldstr "install: "
			IL_00cf: ldloc.3
			IL_00d0: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_00d5: call string [System.Runtime]System.String::Concat(string, string)
			IL_00da: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_00df: leave.s IL_00e1
		} // end handler

		IL_00e1: ret
	} // end of method TestSpawn::Install

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.MethodInfo LoadCallback () cil managed 
	{
		// Method begins at RVA 0x5238
		// Header size: 12
		// Code size: 145 (0x91)
		.maxstack 7
		.locals init (
			[0] string[][],
			[1] int32,
			[2] string[],
			[3] class [System.Runtime]System.Type,
			[4] class [System.Runtime]System.Reflection.MethodInfo
		)

		IL_0000: ldc.i4.3
		IL_0001: newarr string[]
		IL_0006: dup
		IL_0007: ldc.i4.0
		IL_0008: ldc.i4.2
		IL_0009: newarr [System.Runtime]System.String
		IL_000e: dup
		IL_000f: ldc.i4.0
		IL_0010: ldstr "Verse.Root_Play"
		IL_0015: stelem.ref
		IL_0016: dup
		IL_0017: ldc.i4.1
		IL_0018: ldstr "LoadedGame"
		IL_001d: stelem.ref
		IL_001e: stelem.ref
		IL_001f: dup
		IL_0020: ldc.i4.1
		IL_0021: ldc.i4.2
		IL_0022: newarr [System.Runtime]System.String
		IL_0027: dup
		IL_0028: ldc.i4.0
		IL_0029: ldstr "Verse.Game"
		IL_002e: stelem.ref
		IL_002f: dup
		IL_0030: ldc.i4.1
		IL_0031: ldstr "LoadGame"
		IL_0036: stelem.ref
		IL_0037: stelem.ref
		IL_0038: dup
		IL_0039: ldc.i4.2
		IL_003a: ldc.i4.2
		IL_003b: newarr [System.Runtime]System.String
		IL_0040: dup
		IL_0041: ldc.i4.0
		IL_0042: ldstr "Verse.SavedGameLoaderNow"
		IL_0047: stelem.ref
		IL_0048: dup
		IL_0049: ldc.i4.1
		IL_004a: ldstr "LoadGameFromSaveFileNow"
		IL_004f: stelem.ref
		IL_0050: stelem.ref
		IL_0051: stloc.0
		IL_0052: ldc.i4.0
		IL_0053: stloc.1
		IL_0054: br.s IL_0089
		// loop start (head: IL_0089)
			IL_0056: ldloc.0
			IL_0057: ldloc.1
			IL_0058: ldelem.ref
			IL_0059: stloc.2
			IL_005a: ldloc.2
			IL_005b: ldc.i4.0
			IL_005c: ldelem.ref
			IL_005d: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
			IL_0062: stloc.3
			IL_0063: ldloc.3
			IL_0064: ldnull
			IL_0065: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_006a: brtrue.s IL_0085

			IL_006c: ldloc.3
			IL_006d: ldloc.2
			IL_006e: ldc.i4.1
			IL_006f: ldelem.ref
			IL_0070: ldc.i4.m1
			IL_0071: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.Refl::M(class [System.Runtime]System.Type, string, int32)
			IL_0076: stloc.s 4
			IL_0078: ldloc.s 4
			IL_007a: ldnull
			IL_007b: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_0080: brfalse.s IL_0085

			IL_0082: ldloc.s 4
			IL_0084: ret

			IL_0085: ldloc.1
			IL_0086: ldc.i4.1
			IL_0087: add
			IL_0088: stloc.1

			IL_0089: ldloc.1
			IL_008a: ldloc.0
			IL_008b: ldlen
			IL_008c: conv.i4
			IL_008d: blt.s IL_0056
		// end loop

		IL_008f: ldnull
		IL_0090: ret
	} // end of method TestSpawn::LoadCallback

	.method private hidebysig static 
		bool PatchTick (
			class ['0Harmony']HarmonyLib.Harmony harmony
		) cil managed 
	{
		// Method begins at RVA 0x52d8
		// Header size: 12
		// Code size: 182 (0xb6)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Reflection.MethodInfo,
			[1] bool,
			[2] class [System.Runtime]System.Exception
		)

		IL_0000: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_0005: ldnull
		IL_0006: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_000b: brtrue.s IL_0033

		IL_000d: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_0012: ldstr "MapUpdate"
		IL_0017: ldc.i4.0
		IL_0018: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.Refl::M(class [System.Runtime]System.Type, string, int32)
		IL_001d: dup
		IL_001e: brtrue.s IL_0034

		IL_0020: pop
		IL_0021: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_0026: ldstr "Update"
		IL_002b: ldc.i4.0
		IL_002c: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.Refl::M(class [System.Runtime]System.Type, string, int32)
		IL_0031: br.s IL_0034

		IL_0033: ldnull

		IL_0034: stloc.0
		IL_0035: ldloc.0
		IL_0036: ldnull
		IL_0037: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
		IL_003c: brfalse.s IL_0040

		IL_003e: ldc.i4.0
		IL_003f: ret

		IL_0040: nop
		.try
		{
			IL_0041: ldarg.0
			IL_0042: ldloc.0
			IL_0043: ldnull
			IL_0044: ldtoken AgentTouchFix.TestSpawn
			IL_0049: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_004e: ldstr "TickWithMap"
			IL_0053: ldc.i4.s 40
			IL_0055: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_005a: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
			IL_005f: ldnull
			IL_0060: ldnull
			IL_0061: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
			IL_0066: pop
			IL_0067: ldstr "testspawn: patched "
			IL_006c: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
			IL_0071: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0076: ldstr "."
			IL_007b: ldloc.0
			IL_007c: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0081: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_0086: call void AgentTouchFix.Refl::Info(string)
			IL_008b: ldc.i4.1
			IL_008c: stloc.1
			IL_008d: leave.s IL_00b4
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_008f: stloc.2
			IL_0090: ldstr "testspawn: "
			IL_0095: ldloc.0
			IL_0096: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_009b: ldstr " not patched: "
			IL_00a0: ldloc.2
			IL_00a1: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_00a6: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_00ab: call void AgentTouchFix.Refl::Warn(string)
			IL_00b0: leave.s IL_00b2
		} // end handler

		IL_00b2: ldc.i4.0
		IL_00b3: ret

		IL_00b4: ldloc.1
		IL_00b5: ret
	} // end of method TestSpawn::PatchTick

	.method assembly hidebysig static 
		void OnLoadCallback () cil managed 
	{
		// Method begins at RVA 0x53ac
		// Header size: 12
		// Code size: 61 (0x3d)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldc.i4.1
			IL_0001: stsfld bool AgentTouchFix.TestSpawn::_gateOpen
			IL_0006: ldc.i4.0
			IL_0007: stsfld bool AgentTouchFix.TestSpawn::_done
			IL_000c: ldstr "testspawn: save loaded, walk armed"
			IL_0011: call void AgentTouchFix.Refl::Info(string)
			IL_0016: ldsfld bool AgentTouchFix.TestSpawn::_tickHooked
			IL_001b: brtrue.s IL_0022

			IL_001d: call void AgentTouchFix.TestSpawn::TryRun()

			IL_0022: leave.s IL_003c
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0024: stloc.0
			IL_0025: ldstr "gate: "
			IL_002a: ldloc.0
			IL_002b: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0030: call string [System.Runtime]System.String::Concat(string, string)
			IL_0035: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_003a: leave.s IL_003c
		} // end handler

		IL_003c: ret
	} // end of method TestSpawn::OnLoadCallback

	.method private hidebysig static 
		void TickWithMap (
			object __instance
		) cil managed 
	{
		// Method begins at RVA 0x5408
		// Header size: 12
		// Code size: 32 (0x20)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: call void AgentTouchFix.TestSpawn::TryRun()
			IL_0005: leave.s IL_001f
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0007: stloc.0
			IL_0008: ldstr "tick: "
			IL_000d: ldloc.0
			IL_000e: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0013: call string [System.Runtime]System.String::Concat(string, string)
			IL_0018: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_001d: leave.s IL_001f
		} // end handler

		IL_001f: ret
	} // end of method TestSpawn::TickWithMap

	.method private hidebysig static 
		void TryRun () cil managed 
	{
		// Method begins at RVA 0x5444
		// Header size: 1
		// Code size: 27 (0x1b)
		.maxstack 8

		IL_0000: ldsfld bool AgentTouchFix.TestSpawn::_gateOpen
		IL_0005: brfalse.s IL_000e

		IL_0007: ldsfld bool AgentTouchFix.TestSpawn::_done
		IL_000c: brfalse.s IL_000f

		IL_000e: ret

		IL_000f: ldc.i4.1
		IL_0010: stsfld bool AgentTouchFix.TestSpawn::_done
		IL_0015: call void AgentTouchFix.TestSpawn::Run()
		IL_001a: ret
	} // end of method TestSpawn::TryRun

	.method private hidebysig static 
		void Run () cil managed 
	{
		// Method begins at RVA 0x5460
		// Header size: 12
		// Code size: 350 (0x15e)
		.maxstack 4
		.locals init (
			[0] object,
			[1] int32,
			[2] int32,
			[3] int32,
			[4] bool,
			[5] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>,
			[6] class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>,
			[7] object,
			[8] object,
			[9] int32,
			[10] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: call object AgentTouchFix.TestSpawn::PlayerFaction()
			IL_0005: stloc.0
			IL_0006: ldc.i4.0
			IL_0007: stloc.1
			IL_0008: ldc.i4.0
			IL_0009: stloc.2
			IL_000a: ldc.i4.0
			IL_000b: stloc.3
			IL_000c: ldc.i4.0
			IL_000d: stloc.s 4
			IL_000f: call class [System.Collections]System.Collections.Generic.List`1<object> AgentTouchFix.TestSpawn::AllMaps()
			IL_0014: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<object>::GetEnumerator()
			IL_0019: stloc.s 5
			.try
			{
				IL_001b: br IL_00a2
				// loop start (head: IL_00a2)
					IL_0020: ldloca.s 5
					IL_0022: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>::get_Current()
					IL_0027: ldloc.1
					IL_0028: ldc.i4.1
					IL_0029: add
					IL_002a: stloc.1
					IL_002b: ldloc.0
					IL_002c: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<object> AgentTouchFix.TestSpawn::PlayerPawns(object, object)
					IL_0031: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>::GetEnumerator()
					IL_0036: stloc.s 6
					.try
					{
						IL_0038: br.s IL_0087
						// loop start (head: IL_0087)
							IL_003a: ldloc.s 6
							IL_003c: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>::get_Current()
							IL_0041: stloc.s 7
							IL_0043: ldloc.2
							IL_0044: ldc.i4.1
							IL_0045: add
							IL_0046: stloc.2
							IL_0047: ldloc.s 7
							IL_0049: ldloca.s 3
							IL_004b: call bool AgentTouchFix.TestSpawn::Log(object, int32&)
							IL_0050: brfalse.s IL_0087

							IL_0052: ldloc.3
							IL_0053: ldc.i4.s 20
							IL_0055: call bool AgentTouchFix.TestSpawnDecision::HasRoom(int32, int32)
							IL_005a: brtrue.s IL_0061

							IL_005c: ldc.i4.1
							IL_005d: stloc.s 4
							IL_005f: br.s IL_0090

							IL_0061: ldloc.s 7
							IL_0063: call object AgentTouchFix.TestSpawn::PrimaryOf(object)
							IL_0068: stloc.s 8
							IL_006a: ldloc.s 8
							IL_006c: brfalse.s IL_0078

							IL_006e: ldloc.s 8
							IL_0070: ldloca.s 3
							IL_0072: call bool AgentTouchFix.TestSpawn::Log(object, int32&)
							IL_0077: pop

							IL_0078: ldloc.3
							IL_0079: ldc.i4.s 20
							IL_007b: call bool AgentTouchFix.TestSpawnDecision::HasRoom(int32, int32)
							IL_0080: brtrue.s IL_0087

							IL_0082: ldc.i4.1
							IL_0083: stloc.s 4
							IL_0085: br.s IL_0090

							IL_0087: ldloc.s 6
							IL_0089: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
							IL_008e: brtrue.s IL_003a
						// end loop

						IL_0090: leave.s IL_009e
					} // end .try
					finally
					{
						IL_0092: ldloc.s 6
						IL_0094: brfalse.s IL_009d

						IL_0096: ldloc.s 6
						IL_0098: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

						IL_009d: endfinally
					} // end handler

					IL_009e: ldloc.s 4
					IL_00a0: brtrue.s IL_00ae

					IL_00a2: ldloca.s 5
					IL_00a4: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>::MoveNext()
					IL_00a9: brtrue IL_0020
				// end loop

				IL_00ae: leave.s IL_00be
			} // end .try
			finally
			{
				IL_00b0: ldloca.s 5
				IL_00b2: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<object>
				IL_00b8: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
				IL_00bd: endfinally
			} // end handler

			IL_00be: ldloc.2
			IL_00bf: brtrue.s IL_00d8

			IL_00c1: ldloc.3
			IL_00c2: brtrue.s IL_00d8

			IL_00c4: ldstr "no-player-pawns"
			IL_00c9: call string AgentTouchFix.TestSpawnDecision::SkipLine(string)
			IL_00ce: call void AgentTouchFix.Refl::Info(string)
			IL_00d3: leave IL_015d

			IL_00d8: ldloc.s 4
			IL_00da: brfalse.s IL_00fb

			IL_00dc: ldstr "line cap reached cap="
			IL_00e1: ldc.i4.s 20
			IL_00e3: stloc.s 9
			IL_00e5: ldloca.s 9
			IL_00e7: call instance string [System.Runtime]System.Int32::ToString()
			IL_00ec: call string [System.Runtime]System.String::Concat(string, string)
			IL_00f1: call string AgentTouchFix.TestSpawnDecision::SkipLine(string)
			IL_00f6: call void AgentTouchFix.Refl::Info(string)

			IL_00fb: ldc.i4.6
			IL_00fc: newarr [System.Runtime]System.String
			IL_0101: dup
			IL_0102: ldc.i4.0
			IL_0103: ldstr "testspawn: done maps="
			IL_0108: stelem.ref
			IL_0109: dup
			IL_010a: ldc.i4.1
			IL_010b: ldloca.s 1
			IL_010d: call instance string [System.Runtime]System.Int32::ToString()
			IL_0112: stelem.ref
			IL_0113: dup
			IL_0114: ldc.i4.2
			IL_0115: ldstr " pawns="
			IL_011a: stelem.ref
			IL_011b: dup
			IL_011c: ldc.i4.3
			IL_011d: ldloca.s 2
			IL_011f: call instance string [System.Runtime]System.Int32::ToString()
			IL_0124: stelem.ref
			IL_0125: dup
			IL_0126: ldc.i4.4
			IL_0127: ldstr " lines="
			IL_012c: stelem.ref
			IL_012d: dup
			IL_012e: ldc.i4.5
			IL_012f: ldloca.s 3
			IL_0131: call instance string [System.Runtime]System.Int32::ToString()
			IL_0136: stelem.ref
			IL_0137: call string [System.Runtime]System.String::Concat(string[])
			IL_013c: call void AgentTouchFix.Refl::Info(string)
			IL_0141: leave.s IL_015d
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0143: stloc.s 10
			IL_0145: ldstr "run: "
			IL_014a: ldloc.s 10
			IL_014c: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0151: call string [System.Runtime]System.String::Concat(string, string)
			IL_0156: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_015b: leave.s IL_015d
		} // end handler

		IL_015d: ret
	} // end of method TestSpawn::Run

	.method private hidebysig static 
		bool Log (
			object thing,
			int32& lines
		) cil managed 
	{
		// Method begins at RVA 0x5618
		// Header size: 12
		// Code size: 96 (0x60)
		.maxstack 4
		.locals init (
			[0] string,
			[1] bool,
			[2] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: brtrue.s IL_0007

			IL_0003: ldc.i4.0
			IL_0004: stloc.1
			IL_0005: leave.s IL_005e

			IL_0007: ldarg.1
			IL_0008: ldind.i4
			IL_0009: ldc.i4.s 20
			IL_000b: call bool AgentTouchFix.TestSpawnDecision::HasRoom(int32, int32)
			IL_0010: brtrue.s IL_0016

			IL_0012: ldc.i4.0
			IL_0013: stloc.1
			IL_0014: leave.s IL_005e

			IL_0016: ldarg.0
			IL_0017: call string AgentTouchFix.TestSpawn::SnapshotLine(object)
			IL_001c: stloc.0
			IL_001d: ldloc.0
			IL_001e: brtrue.s IL_0024

			IL_0020: ldc.i4.0
			IL_0021: stloc.1
			IL_0022: leave.s IL_005e

			IL_0024: ldloc.0
			IL_0025: call void AgentTouchFix.Refl::Info(string)
			IL_002a: ldarg.1
			IL_002b: ldarg.1
			IL_002c: ldind.i4
			IL_002d: ldc.i4.1
			IL_002e: add
			IL_002f: stind.i4
			IL_0030: ldc.i4.1
			IL_0031: stloc.1
			IL_0032: leave.s IL_005e
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0034: stloc.2
			IL_0035: ldstr "line: "
			IL_003a: ldloc.2
			IL_003b: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Exception::GetType()
			IL_0040: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0045: ldstr " "
			IL_004a: ldloc.2
			IL_004b: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0050: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_0055: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_005a: ldc.i4.0
			IL_005b: stloc.1
			IL_005c: leave.s IL_005e
		} // end handler

		IL_005e: ldloc.1
		IL_005f: ret
	} // end of method TestSpawn::Log

	.method private hidebysig static 
		string SnapshotLine (
			object thing
		) cil managed 
	{
		// Method begins at RVA 0x5694
		// Header size: 12
		// Code size: 217 (0xd9)
		.maxstack 9
		.locals init (
			[0] object,
			[1] object,
			[2] object,
			[3] int32,
			[4] int32,
			[5] string,
			[6] object,
			[7] bool,
			[8] class [System.Runtime]System.Type
		)

		IL_0000: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fDef
		IL_0005: ldnull
		IL_0006: ldarg.0
		IL_0007: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_000c: stloc.0
		IL_000d: ldloc.0
		IL_000e: brtrue.s IL_0012

		IL_0010: ldnull
		IL_0011: ret

		IL_0012: ldarg.0
		IL_0013: call object AgentTouchFix.TestSpawn::GraphicOf(object)
		IL_0018: stloc.1
		IL_0019: ldloc.1
		IL_001a: ldarg.0
		IL_001b: call object AgentTouchFix.TestSpawn::TextureOf(object, object)
		IL_0020: stloc.2
		IL_0021: ldc.i4.0
		IL_0022: stloc.3
		IL_0023: ldc.i4.0
		IL_0024: stloc.s 4
		IL_0026: ldloc.2
		IL_0027: brfalse.s IL_0070

		IL_0029: ldloc.2
		IL_002a: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
		IL_002f: stloc.s 8
		IL_0031: ldloc.s 8
		IL_0033: ldstr "width"
		IL_0038: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_003d: ldloc.s 8
		IL_003f: ldstr "width"
		IL_0044: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_0049: ldloc.2
		IL_004a: call int32 AgentTouchFix.TestSpawn::IntOf(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.FieldInfo, object)
		IL_004f: stloc.3
		IL_0050: ldloc.s 8
		IL_0052: ldstr "height"
		IL_0057: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_005c: ldloc.s 8
		IL_005e: ldstr "height"
		IL_0063: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_0068: ldloc.2
		IL_0069: call int32 AgentTouchFix.TestSpawn::IntOf(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.FieldInfo, object)
		IL_006e: stloc.s 4

		IL_0070: ldloc.0
		IL_0071: ldloca.s 6
		IL_0073: call string AgentTouchFix.TestSpawn::UiIconName(object, object&)
		IL_0078: stloc.s 5
		IL_007a: ldloc.2
		IL_007b: ldnull
		IL_007c: ceq
		IL_007e: ldloc.s 6
		IL_0080: ldnull
		IL_0081: ceq
		IL_0083: ldloc.2
		IL_0084: ldloc.s 6
		IL_0086: ceq
		IL_0088: call bool AgentTouchFix.TestSpawnDecision::Same(bool, bool, bool)
		IL_008d: stloc.s 7
		IL_008f: ldloc.0
		IL_0090: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fDefName
		IL_0095: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pDefName
		IL_009a: call string AgentTouchFix.TestSpawn::StringOf(object, class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_009f: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pId
		IL_00a4: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fId
		IL_00a9: ldarg.0
		IL_00aa: call int32 AgentTouchFix.TestSpawn::IntOf(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.FieldInfo, object)
		IL_00af: ldloc.1
		IL_00b0: brfalse.s IL_00bf

		IL_00b2: ldloc.1
		IL_00b3: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
		IL_00b8: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_00bd: br.s IL_00c0

		IL_00bf: ldnull

		IL_00c0: ldloc.2
		IL_00c1: call string AgentTouchFix.TestSpawn::NameOf(object)
		IL_00c6: ldloc.3
		IL_00c7: ldloc.s 4
		IL_00c9: ldloc.s 5
		IL_00cb: ldloc.s 7
		IL_00cd: ldloc.1
		IL_00ce: call int32 AgentTouchFix.TestSpawn::SubGraphics(object)
		IL_00d3: call string AgentTouchFix.TestSpawnDecision::ThingLine(string, int32, string, string, int32, int32, string, bool, int32)
		IL_00d8: ret
	} // end of method TestSpawn::SnapshotLine

	.method private hidebysig static 
		int32 SubGraphics (
			object graphic
		) cil managed 
	{
		// Method begins at RVA 0x577c
		// Header size: 12
		// Code size: 87 (0x57)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Array,
			[2] int32
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: brtrue.s IL_0007

			IL_0003: ldc.i4.m1
			IL_0004: stloc.2
			IL_0005: leave.s IL_0055

			IL_0007: ldarg.0
			IL_0008: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_000d: stloc.0
			IL_000e: ldloc.0
			IL_000f: ldstr "Graphic_Collection"
			IL_0014: call bool AgentTouchFix.TestSpawn::HasTypeNamed(class [System.Runtime]System.Type, string)
			IL_0019: brtrue.s IL_001f

			IL_001b: ldc.i4.m1
			IL_001c: stloc.2
			IL_001d: leave.s IL_0055

			IL_001f: ldloc.0
			IL_0020: ldstr "subGraphics"
			IL_0025: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
			IL_002a: ldloc.0
			IL_002b: ldstr "subGraphics"
			IL_0030: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
			IL_0035: ldarg.0
			IL_0036: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_003b: isinst [System.Runtime]System.Array
			IL_0040: stloc.1
			IL_0041: ldloc.1
			IL_0042: brtrue.s IL_0047

			IL_0044: ldc.i4.m1
			IL_0045: br.s IL_004d

			IL_0047: ldloc.1
			IL_0048: callvirt instance int32 [System.Runtime]System.Array::get_Length()

			IL_004d: stloc.2
			IL_004e: leave.s IL_0055
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_0050: pop
			IL_0051: ldc.i4.m1
			IL_0052: stloc.2
			IL_0053: leave.s IL_0055
		} // end handler

		IL_0055: ldloc.2
		IL_0056: ret
	} // end of method TestSpawn::SubGraphics

	.method private hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<object> AllMaps () cil managed 
	{
		// Method begins at RVA 0x57f0
		// Header size: 12
		// Code size: 129 (0x81)
		.maxstack 3
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<object>,
			[1] class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>,
			[2] object,
			[3] object,
			[4] class [System.Runtime]System.Exception
		)

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<object>::.ctor()
		IL_0005: stloc.0
		.try
		{
			IL_0006: ldnull
			IL_0007: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMaps
			IL_000c: ldnull
			IL_000d: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_0012: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<object> AgentTouchFix.TestSpawn::Enumerate(object)
			IL_0017: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>::GetEnumerator()
			IL_001c: stloc.1
			.try
			{
				IL_001d: br.s IL_0030
				// loop start (head: IL_0030)
					IL_001f: ldloc.1
					IL_0020: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>::get_Current()
					IL_0025: stloc.2
					IL_0026: ldloc.2
					IL_0027: brfalse.s IL_0030

					IL_0029: ldloc.0
					IL_002a: ldloc.2
					IL_002b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<object>::Add(!0)

					IL_0030: ldloc.1
					IL_0031: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
					IL_0036: brtrue.s IL_001f
				// end loop

				IL_0038: leave.s IL_0044
			} // end .try
			finally
			{
				IL_003a: ldloc.1
				IL_003b: brfalse.s IL_0043

				IL_003d: ldloc.1
				IL_003e: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

				IL_0043: endfinally
			} // end handler

			IL_0044: ldloc.0
			IL_0045: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<object>::get_Count()
			IL_004a: brtrue.s IL_0063

			IL_004c: ldnull
			IL_004d: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pCurrentMap
			IL_0052: ldnull
			IL_0053: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_0058: stloc.3
			IL_0059: ldloc.3
			IL_005a: brfalse.s IL_0063

			IL_005c: ldloc.0
			IL_005d: ldloc.3
			IL_005e: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<object>::Add(!0)

			IL_0063: leave.s IL_007f
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0065: stloc.s 4
			IL_0067: ldstr "maps: "
			IL_006c: ldloc.s 4
			IL_006e: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0073: call string [System.Runtime]System.String::Concat(string, string)
			IL_0078: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_007d: leave.s IL_007f
		} // end handler

		IL_007f: ldloc.0
		IL_0080: ret
	} // end of method TestSpawn::AllMaps

	.method private hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<object> PawnsOn (
			object map
		) cil managed 
	{
		// Method begins at RVA 0x589c
		// Header size: 12
		// Code size: 131 (0x83)
		.maxstack 3
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<object>,
			[1] object,
			[2] class [System.Collections]System.Collections.Generic.List`1<object>,
			[3] class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>,
			[4] object,
			[5] class [System.Runtime]System.Exception
		)

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<object>::.ctor()
		IL_0005: stloc.0
		.try
		{
			IL_0006: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fMapPawns
			IL_000b: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMapPawns
			IL_0010: ldarg.0
			IL_0011: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_0016: stloc.1
			IL_0017: ldloc.1
			IL_0018: brtrue.s IL_001e

			IL_001a: ldloc.0
			IL_001b: stloc.2
			IL_001c: leave.s IL_0081

			IL_001e: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fPawnsSpawned
			IL_0023: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pPawnsSpawned
			IL_0028: ldloc.1
			IL_0029: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_002e: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<object> AgentTouchFix.TestSpawn::Enumerate(object)
			IL_0033: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>::GetEnumerator()
			IL_0038: stloc.3
			.try
			{
				IL_0039: br.s IL_004f
				// loop start (head: IL_004f)
					IL_003b: ldloc.3
					IL_003c: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>::get_Current()
					IL_0041: stloc.s 4
					IL_0043: ldloc.s 4
					IL_0045: brfalse.s IL_004f

					IL_0047: ldloc.0
					IL_0048: ldloc.s 4
					IL_004a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<object>::Add(!0)

					IL_004f: ldloc.3
					IL_0050: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
					IL_0055: brtrue.s IL_003b
				// end loop

				IL_0057: leave.s IL_0063
			} // end .try
			finally
			{
				IL_0059: ldloc.3
				IL_005a: brfalse.s IL_0062

				IL_005c: ldloc.3
				IL_005d: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

				IL_0062: endfinally
			} // end handler

			IL_0063: leave.s IL_007f
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0065: stloc.s 5
			IL_0067: ldstr "mapPawns: "
			IL_006c: ldloc.s 5
			IL_006e: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0073: call string [System.Runtime]System.String::Concat(string, string)
			IL_0078: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_007d: leave.s IL_007f
		} // end handler

		IL_007f: ldloc.0
		IL_0080: ret

		IL_0081: ldloc.2
		IL_0082: ret
	} // end of method TestSpawn::PawnsOn

	.method private hidebysig static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<object> PlayerPawns (
			object map,
			object player
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = (
			01 00 2a 41 67 65 6e 74 54 6f 75 63 68 46 69 78
			2e 54 65 73 74 53 70 61 77 6e 2b 3c 50 6c 61 79
			65 72 50 61 77 6e 73 3e 64 5f 5f 35 33 00 00
		)
		// Method begins at RVA 0x5948
		// Header size: 1
		// Code size: 22 (0x16)
		.maxstack 8

		IL_0000: ldc.i4.s -2
		IL_0002: newobj instance void AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::.ctor(int32)
		IL_0007: dup
		IL_0008: ldarg.0
		IL_0009: stfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>3__map'
		IL_000e: dup
		IL_000f: ldarg.1
		IL_0010: stfld object AgentTouchFix.TestSpawn/'<PlayerPawns>d__53'::'<>3__player'
		IL_0015: ret
	} // end of method TestSpawn::PlayerPawns

	.method private hidebysig static 
		object PrimaryOf (
			object pawn
		) cil managed 
	{
		// Method begins at RVA 0x5960
		// Header size: 12
		// Code size: 66 (0x42)
		.maxstack 3
		.locals init (
			[0] object,
			[1] object,
			[2] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fPawnEquipment
			IL_0005: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pPawnEquipment
			IL_000a: ldarg.0
			IL_000b: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_0010: stloc.0
			IL_0011: ldloc.0
			IL_0012: brfalse.s IL_0022

			IL_0014: ldnull
			IL_0015: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pPrimary
			IL_001a: ldloc.0
			IL_001b: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_0020: br.s IL_0023

			IL_0022: ldnull

			IL_0023: stloc.1
			IL_0024: leave.s IL_0040
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0026: stloc.2
			IL_0027: ldstr "equipment: "
			IL_002c: ldloc.2
			IL_002d: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0032: call string [System.Runtime]System.String::Concat(string, string)
			IL_0037: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_003c: ldnull
			IL_003d: stloc.1
			IL_003e: leave.s IL_0040
		} // end handler

		IL_0040: ldloc.1
		IL_0041: ret
	} // end of method TestSpawn::PrimaryOf

	.method private hidebysig static 
		object GraphicOf (
			object thing
		) cil managed 
	{
		// Method begins at RVA 0x59c0
		// Header size: 12
		// Code size: 49 (0x31)
		.maxstack 3
		.locals init (
			[0] object
		)

		IL_0000: ldnull
		IL_0001: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pGraphic
		IL_0006: ldarg.0
		IL_0007: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_000c: stloc.0
		IL_000d: ldloc.0
		IL_000e: brfalse.s IL_0012

		IL_0010: ldloc.0
		IL_0011: ret

		IL_0012: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fGraphicInt
		IL_0017: ldnull
		IL_0018: ldarg.0
		IL_0019: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_001e: stloc.0
		IL_001f: ldloc.0
		IL_0020: brfalse.s IL_0024

		IL_0022: ldloc.0
		IL_0023: ret

		IL_0024: ldnull
		IL_0025: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pDefaultGraphic
		IL_002a: ldarg.0
		IL_002b: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_0030: ret
	} // end of method TestSpawn::GraphicOf

	.method private hidebysig static 
		object TextureOf (
			object graphic,
			object thing
		) cil managed 
	{
		// Method begins at RVA 0x5a00
		// Header size: 12
		// Code size: 411 (0x19b)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Reflection.MethodInfo,
			[1] class [System.Runtime]System.Reflection.ParameterInfo[],
			[2] object[],
			[3] object,
			[4] object,
			[5] object,
			[6] class [System.Runtime]System.Exception,
			[7] class [System.Runtime]System.Type,
			[8] object,
			[9] class [System.Runtime]System.Exception,
			[10] class [System.Runtime]System.Type,
			[11] object,
			[12] class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>,
			[13] class [System.Runtime]System.Exception
		)

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0005

		IL_0003: ldnull
		IL_0004: ret

		IL_0005: nop
		.try
		{
			IL_0006: ldarg.0
			IL_0007: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_000c: call class [System.Runtime]System.Reflection.MethodInfo AgentTouchFix.TestSpawn::MatAtOf(class [System.Runtime]System.Type)
			IL_0011: stloc.0
			IL_0012: ldloc.0
			IL_0013: ldnull
			IL_0014: call bool [System.Runtime]System.Reflection.MethodInfo::op_Inequality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_0019: brfalse.s IL_008a

			IL_001b: ldloc.0
			IL_001c: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
			IL_0021: stloc.1
			IL_0022: ldloc.1
			IL_0023: call object[] AgentTouchFix.TestSpawn::Defaults(class [System.Runtime]System.Reflection.ParameterInfo[])
			IL_0028: stloc.2
			IL_0029: ldnull
			IL_002a: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pRotation
			IL_002f: ldarg.1
			IL_0030: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_0035: stloc.3
			IL_0036: ldloc.3
			IL_0037: brfalse.s IL_0051

			IL_0039: ldloc.1
			IL_003a: ldlen
			IL_003b: brfalse.s IL_0051

			IL_003d: ldloc.1
			IL_003e: ldc.i4.0
			IL_003f: ldelem.ref
			IL_0040: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_0045: ldloc.3
			IL_0046: callvirt instance bool [System.Runtime]System.Type::IsInstanceOfType(object)
			IL_004b: brfalse.s IL_0051

			IL_004d: ldloc.2
			IL_004e: ldc.i4.0
			IL_004f: ldloc.3
			IL_0050: stelem.ref

			IL_0051: ldloc.1
			IL_0052: ldlen
			IL_0053: conv.i4
			IL_0054: ldc.i4.1
			IL_0055: ble.s IL_006e

			IL_0057: ldarg.1
			IL_0058: brfalse.s IL_006e

			IL_005a: ldloc.1
			IL_005b: ldc.i4.1
			IL_005c: ldelem.ref
			IL_005d: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_0062: ldarg.1
			IL_0063: callvirt instance bool [System.Runtime]System.Type::IsInstanceOfType(object)
			IL_0068: brfalse.s IL_006e

			IL_006a: ldloc.2
			IL_006b: ldc.i4.1
			IL_006c: ldarg.1
			IL_006d: stelem.ref

			IL_006e: ldloc.0
			IL_006f: ldarg.0
			IL_0070: ldloc.2
			IL_0071: call object AgentTouchFix.TestSpawn::Invoke(class [System.Runtime]System.Reflection.MethodInfo, object, object[])
			IL_0076: call object AgentTouchFix.TestSpawn::MainTextureOf(object)
			IL_007b: stloc.s 4
			IL_007d: ldloc.s 4
			IL_007f: brfalse.s IL_008a

			IL_0081: ldloc.s 4
			IL_0083: stloc.s 5
			IL_0085: leave IL_0198

			IL_008a: leave.s IL_00a6
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_008c: stloc.s 6
			IL_008e: ldstr "matAt: "
			IL_0093: ldloc.s 6
			IL_0095: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_009a: call string [System.Runtime]System.String::Concat(string, string)
			IL_009f: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_00a4: leave.s IL_00a6
		} // end handler

		IL_00a6: nop
		.try
		{
			IL_00a7: ldarg.0
			IL_00a8: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_00ad: stloc.s 7
			IL_00af: ldloc.s 7
			IL_00b1: ldstr "matSingle"
			IL_00b6: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
			IL_00bb: ldloc.s 7
			IL_00bd: ldstr "MatSingle"
			IL_00c2: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
			IL_00c7: ldarg.0
			IL_00c8: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_00cd: call object AgentTouchFix.TestSpawn::MainTextureOf(object)
			IL_00d2: stloc.s 8
			IL_00d4: ldloc.s 8
			IL_00d6: brfalse.s IL_00e1

			IL_00d8: ldloc.s 8
			IL_00da: stloc.s 5
			IL_00dc: leave IL_0198

			IL_00e1: leave.s IL_00fd
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_00e3: stloc.s 9
			IL_00e5: ldstr "matSingle: "
			IL_00ea: ldloc.s 9
			IL_00ec: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_00f1: call string [System.Runtime]System.String::Concat(string, string)
			IL_00f6: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_00fb: leave.s IL_00fd
		} // end handler

		IL_00fd: nop
		.try
		{
			IL_00fe: ldarg.0
			IL_00ff: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_0104: stloc.s 10
			IL_0106: ldloc.s 10
			IL_0108: ldstr "mat"
			IL_010d: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
			IL_0112: ldnull
			IL_0113: ldarg.0
			IL_0114: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_0119: call object AgentTouchFix.TestSpawn::MainTextureOf(object)
			IL_011e: stloc.s 11
			IL_0120: ldloc.s 11
			IL_0122: brfalse.s IL_012a

			IL_0124: ldloc.s 11
			IL_0126: stloc.s 5
			IL_0128: leave.s IL_0198

			IL_012a: ldloc.s 10
			IL_012c: ldstr "mats"
			IL_0131: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
			IL_0136: ldnull
			IL_0137: ldarg.0
			IL_0138: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
			IL_013d: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<object> AgentTouchFix.TestSpawn::Enumerate(object)
			IL_0142: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<object>::GetEnumerator()
			IL_0147: stloc.s 12
			.try
			{
				IL_0149: br.s IL_0163
				// loop start (head: IL_0163)
					IL_014b: ldloc.s 12
					IL_014d: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<object>::get_Current()
					IL_0152: call object AgentTouchFix.TestSpawn::MainTextureOf(object)
					IL_0157: stloc.s 11
					IL_0159: ldloc.s 11
					IL_015b: brfalse.s IL_0163

					IL_015d: ldloc.s 11
					IL_015f: stloc.s 5
					IL_0161: leave.s IL_0198

					IL_0163: ldloc.s 12
					IL_0165: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
					IL_016a: brtrue.s IL_014b
				// end loop

				IL_016c: leave.s IL_017a
			} // end .try
			finally
			{
				IL_016e: ldloc.s 12
				IL_0170: brfalse.s IL_0179

				IL_0172: ldloc.s 12
				IL_0174: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

				IL_0179: endfinally
			} // end handler

			IL_017a: leave.s IL_0196
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_017c: stloc.s 13
			IL_017e: ldstr "mat fields: "
			IL_0183: ldloc.s 13
			IL_0185: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_018a: call string [System.Runtime]System.String::Concat(string, string)
			IL_018f: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_0194: leave.s IL_0196
		} // end handler

		IL_0196: ldnull
		IL_0197: ret

		IL_0198: ldloc.s 5
		IL_019a: ret
	} // end of method TestSpawn::TextureOf

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.MethodInfo MatAtOf (
			class [System.Runtime]System.Type graphicType
		) cil managed 
	{
		// Method begins at RVA 0x5bdc
		// Header size: 12
		// Code size: 190 (0xbe)
		.maxstack 3
		.locals init (
			[0] string,
			[1] class [System.Runtime]System.Reflection.MethodInfo,
			[2] class [System.Runtime]System.Reflection.MethodInfo,
			[3] class [System.Runtime]System.Type,
			[4] class [System.Runtime]System.Reflection.MethodInfo[],
			[5] int32,
			[6] class [System.Runtime]System.Reflection.MethodInfo,
			[7] class [System.Runtime]System.Reflection.ParameterInfo[]
		)

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0007: brfalse.s IL_000b

		IL_0009: ldnull
		IL_000a: ret

		IL_000b: ldarg.0
		IL_000c: callvirt instance string [System.Runtime]System.Type::get_FullName()
		IL_0011: dup
		IL_0012: brtrue.s IL_001b

		IL_0014: pop
		IL_0015: ldarg.0
		IL_0016: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()

		IL_001b: stloc.0
		IL_001c: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.MethodInfo> AgentTouchFix.TestSpawn::_matAt
		IL_0021: ldloc.0
		IL_0022: ldloca.s 1
		IL_0024: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.MethodInfo>::TryGetValue(!0, !1&)
		IL_0029: brfalse.s IL_002d

		IL_002b: ldloc.1
		IL_002c: ret

		IL_002d: ldnull
		IL_002e: stloc.2
		IL_002f: ldarg.0
		IL_0030: stloc.3
		IL_0031: br.s IL_009e
		// loop start (head: IL_009e)
			IL_0033: ldloc.3
			IL_0034: ldc.i4.s 20
			IL_0036: callvirt instance class [System.Runtime]System.Reflection.MethodInfo[] [System.Runtime]System.Type::GetMethods(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_003b: stloc.s 4
			IL_003d: ldc.i4.0
			IL_003e: stloc.s 5
			IL_0040: br.s IL_008f
			// loop start (head: IL_008f)
				IL_0042: ldloc.s 4
				IL_0044: ldloc.s 5
				IL_0046: ldelem.ref
				IL_0047: stloc.s 6
				IL_0049: ldloc.s 6
				IL_004b: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_0050: ldstr "MatAt"
				IL_0055: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_005a: brtrue.s IL_0089

				IL_005c: ldloc.s 6
				IL_005e: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
				IL_0063: stloc.s 7
				IL_0065: ldloc.s 7
				IL_0067: ldlen
				IL_0068: brfalse.s IL_0089

				IL_006a: ldloc.s 7
				IL_006c: ldc.i4.0
				IL_006d: ldelem.ref
				IL_006e: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
				IL_0073: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_0078: ldstr "Rot4"
				IL_007d: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_0082: brtrue.s IL_0089

				IL_0084: ldloc.s 6
				IL_0086: stloc.2
				IL_0087: br.s IL_0097

				IL_0089: ldloc.s 5
				IL_008b: ldc.i4.1
				IL_008c: add
				IL_008d: stloc.s 5

				IL_008f: ldloc.s 5
				IL_0091: ldloc.s 4
				IL_0093: ldlen
				IL_0094: conv.i4
				IL_0095: blt.s IL_0042
			// end loop

			IL_0097: ldloc.3
			IL_0098: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_009d: stloc.3

			IL_009e: ldloc.3
			IL_009f: ldnull
			IL_00a0: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_00a5: brfalse.s IL_00b0

			IL_00a7: ldloc.2
			IL_00a8: ldnull
			IL_00a9: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_00ae: brtrue.s IL_0033
		// end loop

		IL_00b0: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.MethodInfo> AgentTouchFix.TestSpawn::_matAt
		IL_00b5: ldloc.0
		IL_00b6: ldloc.2
		IL_00b7: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.MethodInfo>::set_Item(!0, !1)
		IL_00bc: ldloc.2
		IL_00bd: ret
	} // end of method TestSpawn::MatAtOf

	.method private hidebysig static 
		object MainTextureOf (
			object material
		) cil managed 
	{
		// Method begins at RVA 0x5ca8
		// Header size: 12
		// Code size: 41 (0x29)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0005

		IL_0003: ldnull
		IL_0004: ret

		IL_0005: ldarg.0
		IL_0006: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
		IL_000b: stloc.0
		IL_000c: ldloc.0
		IL_000d: ldstr "mainTexture"
		IL_0012: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_0017: ldloc.0
		IL_0018: ldstr "mainTexture"
		IL_001d: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0022: ldarg.0
		IL_0023: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_0028: ret
	} // end of method TestSpawn::MainTextureOf

	.method private hidebysig static 
		string UiIconName (
			object def,
			[out] object& icon
		) cil managed 
	{
		// Method begins at RVA 0x5ce0
		// Header size: 12
		// Code size: 70 (0x46)
		.maxstack 4

		IL_0000: ldarg.1
		IL_0001: ldnull
		IL_0002: stind.ref
		IL_0003: ldarg.0
		IL_0004: brtrue.s IL_000c

		IL_0006: ldstr "null"
		IL_000b: ret

		IL_000c: ldarg.1
		IL_000d: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fUiIcon
		IL_0012: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pUiIcon
		IL_0017: ldarg.0
		IL_0018: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_001d: stind.ref
		IL_001e: ldarg.1
		IL_001f: ldind.ref
		IL_0020: brtrue.s IL_0028

		IL_0022: ldstr "null"
		IL_0027: ret

		IL_0028: ldsfld object AgentTouchFix.TestSpawn::_badTex
		IL_002d: brfalse.s IL_003e

		IL_002f: ldarg.1
		IL_0030: ldind.ref
		IL_0031: ldsfld object AgentTouchFix.TestSpawn::_badTex
		IL_0036: bne.un.s IL_003e

		IL_0038: ldstr "BadTex"
		IL_003d: ret

		IL_003e: ldarg.1
		IL_003f: ldind.ref
		IL_0040: call string AgentTouchFix.TestSpawn::NameOf(object)
		IL_0045: ret
	} // end of method TestSpawn::UiIconName

	.method private hidebysig static 
		string NameOf (
			object texture
		) cil managed 
	{
		// Method begins at RVA 0x5d34
		// Header size: 12
		// Code size: 56 (0x38)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0005

		IL_0003: ldnull
		IL_0004: ret

		IL_0005: ldarg.0
		IL_0006: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
		IL_000b: stloc.0
		IL_000c: ldloc.0
		IL_000d: ldstr "name"
		IL_0012: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_0017: ldloc.0
		IL_0018: ldstr "name"
		IL_001d: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0022: ldarg.0
		IL_0023: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_0028: isinst [System.Runtime]System.String
		IL_002d: dup
		IL_002e: brtrue.s IL_0037

		IL_0030: pop
		IL_0031: ldloc.0
		IL_0032: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()

		IL_0037: ret
	} // end of method TestSpawn::NameOf

	.method private hidebysig static 
		string StringOf (
			object def,
			class [System.Runtime]System.Reflection.FieldInfo f,
			class [System.Runtime]System.Reflection.PropertyInfo p
		) cil managed 
	{
		// Method begins at RVA 0x5d78
		// Header size: 1
		// Code size: 19 (0x13)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0005

		IL_0003: ldnull
		IL_0004: ret

		IL_0005: ldarg.1
		IL_0006: ldarg.2
		IL_0007: ldarg.0
		IL_0008: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_000d: isinst [System.Runtime]System.String
		IL_0012: ret
	} // end of method TestSpawn::StringOf

	.method private hidebysig static 
		bool HasTypeNamed (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x5d8c
		// Header size: 12
		// Code size: 38 (0x26)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: stloc.0
		IL_0002: br.s IL_001b
		// loop start (head: IL_001b)
			IL_0004: ldloc.0
			IL_0005: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_000a: ldarg.1
			IL_000b: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_0010: brfalse.s IL_0014

			IL_0012: ldc.i4.1
			IL_0013: ret

			IL_0014: ldloc.0
			IL_0015: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_001a: stloc.0

			IL_001b: ldloc.0
			IL_001c: ldnull
			IL_001d: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0022: brtrue.s IL_0004
		// end loop

		IL_0024: ldc.i4.0
		IL_0025: ret
	} // end of method TestSpawn::HasTypeNamed

	.method private hidebysig static 
		bool IsPawn (
			object thing
		) cil managed 
	{
		// Method begins at RVA 0x5dbe
		// Header size: 1
		// Code size: 30 (0x1e)
		.maxstack 8

		IL_0000: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tPawn
		IL_0005: ldnull
		IL_0006: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_000b: brfalse.s IL_001c

		IL_000d: ldarg.0
		IL_000e: brfalse.s IL_001c

		IL_0010: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tPawn
		IL_0015: ldarg.0
		IL_0016: callvirt instance bool [System.Runtime]System.Type::IsInstanceOfType(object)
		IL_001b: ret

		IL_001c: ldc.i4.0
		IL_001d: ret
	} // end of method TestSpawn::IsPawn

	.method private hidebysig static 
		object FactionOf (
			object thing
		) cil managed 
	{
		// Method begins at RVA 0x5de0
		// Header size: 12
		// Code size: 31 (0x1f)
		.maxstack 3
		.locals init (
			[0] object
		)

		IL_0000: ldnull
		IL_0001: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pFaction
		IL_0006: ldarg.0
		IL_0007: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_000c: stloc.0
		IL_000d: ldloc.0
		IL_000e: brfalse.s IL_0012

		IL_0010: ldloc.0
		IL_0011: ret

		IL_0012: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fFaction
		IL_0017: ldnull
		IL_0018: ldarg.0
		IL_0019: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_001e: ret
	} // end of method TestSpawn::FactionOf

	.method private hidebysig static 
		object PlayerFaction () cil managed 
	{
		// Method begins at RVA 0x5e0c
		// Header size: 12
		// Code size: 52 (0x34)
		.maxstack 2
		.locals init (
			[0] object,
			[1] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
			IL_0005: brfalse.s IL_0014

			IL_0007: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
			IL_000c: ldnull
			IL_000d: callvirt instance object AgentTouchFix.Member::Get(object)
			IL_0012: br.s IL_0015

			IL_0014: ldnull

			IL_0015: stloc.0
			IL_0016: leave.s IL_0032
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0018: stloc.1
			IL_0019: ldstr "OfPlayer: "
			IL_001e: ldloc.1
			IL_001f: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0024: call string [System.Runtime]System.String::Concat(string, string)
			IL_0029: call void AgentTouchFix.TestSpawn::WarnOnce(string)
			IL_002e: ldnull
			IL_002f: stloc.0
			IL_0030: leave.s IL_0032
		} // end handler

		IL_0032: ldloc.0
		IL_0033: ret
	} // end of method TestSpawn::PlayerFaction

	.method private hidebysig static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<object> Enumerate (
			object collection
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = (
			01 00 28 41 67 65 6e 74 54 6f 75 63 68 46 69 78
			2e 54 65 73 74 53 70 61 77 6e 2b 3c 45 6e 75 6d
			65 72 61 74 65 3e 64 5f 5f 36 36 00 00
		)
		// Method begins at RVA 0x5e5c
		// Header size: 1
		// Code size: 15 (0xf)
		.maxstack 8

		IL_0000: ldc.i4.s -2
		IL_0002: newobj instance void AgentTouchFix.TestSpawn/'<Enumerate>d__66'::.ctor(int32)
		IL_0007: dup
		IL_0008: ldarg.0
		IL_0009: stfld object AgentTouchFix.TestSpawn/'<Enumerate>d__66'::'<>3__collection'
		IL_000e: ret
	} // end of method TestSpawn::Enumerate

	.method private hidebysig static 
		int32 IntOf (
			class [System.Runtime]System.Reflection.PropertyInfo p,
			class [System.Runtime]System.Reflection.FieldInfo f,
			object o
		) cil managed 
	{
		// Method begins at RVA 0x5e6c
		// Header size: 12
		// Code size: 53 (0x35)
		.maxstack 3
		.locals init (
			[0] object,
			[1] int32,
			[2] int32
		)

		IL_0000: ldarg.1
		IL_0001: ldarg.0
		IL_0002: ldarg.2
		IL_0003: call object AgentTouchFix.TestSpawn::Read(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.PropertyInfo, object)
		IL_0008: stloc.0
		IL_0009: ldloc.0
		IL_000a: isinst [System.Runtime]System.Int32
		IL_000f: brfalse.s IL_001a

		IL_0011: ldloc.0
		IL_0012: unbox.any [System.Runtime]System.Int32
		IL_0017: stloc.1
		IL_0018: ldloc.1
		IL_0019: ret

		IL_001a: nop
		.try
		{
			IL_001b: ldloc.0
			IL_001c: brfalse.s IL_002c

			IL_001e: ldloc.0
			IL_001f: call class [System.Runtime]System.Globalization.CultureInfo [System.Runtime]System.Globalization.CultureInfo::get_InvariantCulture()
			IL_0024: call int32 [System.Runtime]System.Convert::ToInt32(object, class [System.Runtime]System.IFormatProvider)
			IL_0029: stloc.2
			IL_002a: leave.s IL_0033

			IL_002c: leave.s IL_0031
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_002e: pop
			IL_002f: leave.s IL_0031
		} // end handler

		IL_0031: ldc.i4.0
		IL_0032: ret

		IL_0033: ldloc.2
		IL_0034: ret
	} // end of method TestSpawn::IntOf

	.method private hidebysig static 
		object Read (
			class [System.Runtime]System.Reflection.FieldInfo f,
			class [System.Runtime]System.Reflection.PropertyInfo p,
			object o
		) cil managed 
	{
		// Method begins at RVA 0x5ec0
		// Header size: 12
		// Code size: 65 (0x41)
		.maxstack 3
		.locals init (
			[0] object
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: ldnull
			IL_0002: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0007: brfalse.s IL_0013

			IL_0009: ldarg.0
			IL_000a: ldarg.2
			IL_000b: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
			IL_0010: stloc.0
			IL_0011: leave.s IL_003f

			IL_0013: ldarg.1
			IL_0014: ldnull
			IL_0015: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_001a: brfalse.s IL_0038

			IL_001c: ldarg.1
			IL_001d: callvirt instance bool [System.Runtime]System.Reflection.PropertyInfo::get_CanRead()
			IL_0022: brfalse.s IL_0038

			IL_0024: ldarg.1
			IL_0025: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
			IL_002a: ldlen
			IL_002b: brtrue.s IL_0038

			IL_002d: ldarg.1
			IL_002e: ldarg.2
			IL_002f: ldnull
			IL_0030: callvirt instance object [System.Runtime]System.Reflection.PropertyInfo::GetValue(object, object[])
			IL_0035: stloc.0
			IL_0036: leave.s IL_003f

			IL_0038: leave.s IL_003d
		} // end .try
		catch [System.Runtime]System.Object
		{
			IL_003a: pop
			IL_003b: leave.s IL_003d
		} // end handler

		IL_003d: ldnull
		IL_003e: ret

		IL_003f: ldloc.0
		IL_0040: ret
	} // end of method TestSpawn::Read

	.method private hidebysig static 
		object Invoke (
			class [System.Runtime]System.Reflection.MethodInfo m,
			object target,
			object[] args
		) cil managed 
	{
		// Method begins at RVA 0x5f20
		// Header size: 12
		// Code size: 26 (0x1a)
		.maxstack 3
		.locals init (
			[0] object,
			[1] class [System.Runtime]System.Reflection.TargetInvocationException
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: ldarg.2
			IL_0003: callvirt instance object [System.Runtime]System.Reflection.MethodBase::Invoke(object, object[])
			IL_0008: stloc.0
			IL_0009: leave.s IL_0018
		} // end .try
		catch [System.Runtime]System.Reflection.TargetInvocationException
		{
			IL_000b: stloc.1
			IL_000c: ldloc.1
			IL_000d: callvirt instance class [System.Runtime]System.Exception [System.Runtime]System.Exception::get_InnerException()
			IL_0012: dup
			IL_0013: brtrue.s IL_0017

			IL_0015: pop
			IL_0016: ldloc.1

			IL_0017: throw
		} // end handler

		IL_0018: ldloc.0
		IL_0019: ret
	} // end of method TestSpawn::Invoke

	.method private hidebysig static 
		object[] Defaults (
			class [System.Runtime]System.Reflection.ParameterInfo[] ps
		) cil managed 
	{
		// Method begins at RVA 0x5f58
		// Header size: 12
		// Code size: 117 (0x75)
		.maxstack 3
		.locals init (
			[0] object[],
			[1] int32,
			[2] class [System.Runtime]System.Reflection.ParameterInfo
		)

		IL_0000: ldarg.0
		IL_0001: ldlen
		IL_0002: conv.i4
		IL_0003: newarr [System.Runtime]System.Object
		IL_0008: stloc.0
		IL_0009: ldc.i4.0
		IL_000a: stloc.1
		IL_000b: br.s IL_006d
		// loop start (head: IL_006d)
			IL_000d: ldarg.0
			IL_000e: ldloc.1
			IL_000f: ldelem.ref
			IL_0010: stloc.2
			.try
			{
				IL_0011: ldloc.2
				IL_0012: callvirt instance bool [System.Runtime]System.Reflection.ParameterInfo::get_HasDefaultValue()
				IL_0017: brfalse.s IL_0046

				IL_0019: ldloc.2
				IL_001a: callvirt instance object [System.Runtime]System.Reflection.ParameterInfo::get_DefaultValue()
				IL_001f: brfalse.s IL_0046

				IL_0021: ldloc.2
				IL_0022: callvirt instance object [System.Runtime]System.Reflection.ParameterInfo::get_DefaultValue()
				IL_0027: ldsfld class [System.Runtime]System.DBNull [System.Runtime]System.DBNull::Value
				IL_002c: beq.s IL_0046

				IL_002e: ldloc.2
				IL_002f: callvirt instance object [System.Runtime]System.Reflection.ParameterInfo::get_DefaultValue()
				IL_0034: ldsfld object [System.Runtime]System.Type::Missing
				IL_0039: beq.s IL_0046

				IL_003b: ldloc.0
				IL_003c: ldloc.1
				IL_003d: ldloc.2
				IL_003e: callvirt instance object [System.Runtime]System.Reflection.ParameterInfo::get_DefaultValue()
				IL_0043: stelem.ref
				IL_0044: leave.s IL_0069

				IL_0046: leave.s IL_004b
			} // end .try
			catch [System.Runtime]System.Object
			{
				IL_0048: pop
				IL_0049: leave.s IL_004b
			} // end handler

			IL_004b: ldloc.0
			IL_004c: ldloc.1
			IL_004d: ldloc.2
			IL_004e: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_0053: callvirt instance bool [System.Runtime]System.Type::get_IsValueType()
			IL_0058: brtrue.s IL_005d

			IL_005a: ldnull
			IL_005b: br.s IL_0068

			IL_005d: ldloc.2
			IL_005e: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
			IL_0063: call object [System.Runtime]System.Activator::CreateInstance(class [System.Runtime]System.Type)

			IL_0068: stelem.ref

			IL_0069: ldloc.1
			IL_006a: ldc.i4.1
			IL_006b: add
			IL_006c: stloc.1

			IL_006d: ldloc.1
			IL_006e: ldarg.0
			IL_006f: ldlen
			IL_0070: conv.i4
			IL_0071: blt.s IL_000d
		// end loop

		IL_0073: ldloc.0
		IL_0074: ret
	} // end of method TestSpawn::Defaults

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.FieldInfo Field (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x5fec
		// Header size: 12
		// Code size: 111 (0x6f)
		.maxstack 3
		.locals init (
			[0] string,
			[1] class [System.Runtime]System.Reflection.FieldInfo,
			[2] class [System.Runtime]System.Reflection.FieldInfo,
			[3] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0007: brfalse.s IL_000b

		IL_0009: ldnull
		IL_000a: ret

		IL_000b: ldarg.0
		IL_000c: callvirt instance string [System.Runtime]System.Type::get_FullName()
		IL_0011: dup
		IL_0012: brtrue.s IL_001b

		IL_0014: pop
		IL_0015: ldarg.0
		IL_0016: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()

		IL_001b: ldstr "::"
		IL_0020: ldarg.1
		IL_0021: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0026: stloc.0
		IL_0027: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.FieldInfo> AgentTouchFix.TestSpawn::_fields
		IL_002c: ldloc.0
		IL_002d: ldloca.s 1
		IL_002f: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.FieldInfo>::TryGetValue(!0, !1&)
		IL_0034: brfalse.s IL_0038

		IL_0036: ldloc.1
		IL_0037: ret

		IL_0038: ldnull
		IL_0039: stloc.2
		IL_003a: ldarg.0
		IL_003b: stloc.3
		IL_003c: br.s IL_004f
		// loop start (head: IL_004f)
			IL_003e: ldloc.3
			IL_003f: ldarg.1
			IL_0040: ldc.i4.s 60
			IL_0042: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0047: stloc.2
			IL_0048: ldloc.3
			IL_0049: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_004e: stloc.3

			IL_004f: ldloc.3
			IL_0050: ldnull
			IL_0051: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0056: brfalse.s IL_0061

			IL_0058: ldloc.2
			IL_0059: ldnull
			IL_005a: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_005f: brtrue.s IL_003e
		// end loop

		IL_0061: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.FieldInfo> AgentTouchFix.TestSpawn::_fields
		IL_0066: ldloc.0
		IL_0067: ldloc.2
		IL_0068: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.FieldInfo>::set_Item(!0, !1)
		IL_006d: ldloc.2
		IL_006e: ret
	} // end of method TestSpawn::Field

	.method private hidebysig static 
		class [System.Runtime]System.Reflection.PropertyInfo Prop (
			class [System.Runtime]System.Type t,
			string name
		) cil managed 
	{
		// Method begins at RVA 0x6068
		// Header size: 12
		// Code size: 135 (0x87)
		.maxstack 3
		.locals init (
			[0] string,
			[1] class [System.Runtime]System.Reflection.PropertyInfo,
			[2] class [System.Runtime]System.Reflection.PropertyInfo,
			[3] class [System.Runtime]System.Type,
			[4] class [System.Runtime]System.Reflection.PropertyInfo
		)

		IL_0000: ldarg.0
		IL_0001: ldnull
		IL_0002: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0007: brfalse.s IL_000b

		IL_0009: ldnull
		IL_000a: ret

		IL_000b: ldarg.0
		IL_000c: callvirt instance string [System.Runtime]System.Type::get_FullName()
		IL_0011: dup
		IL_0012: brtrue.s IL_001b

		IL_0014: pop
		IL_0015: ldarg.0
		IL_0016: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()

		IL_001b: ldstr "::"
		IL_0020: ldarg.1
		IL_0021: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0026: stloc.0
		IL_0027: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.PropertyInfo> AgentTouchFix.TestSpawn::_props
		IL_002c: ldloc.0
		IL_002d: ldloca.s 1
		IL_002f: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.PropertyInfo>::TryGetValue(!0, !1&)
		IL_0034: brfalse.s IL_0038

		IL_0036: ldloc.1
		IL_0037: ret

		IL_0038: ldnull
		IL_0039: stloc.2
		IL_003a: ldarg.0
		IL_003b: stloc.3
		IL_003c: br.s IL_0067
		// loop start (head: IL_0067)
			IL_003e: ldloc.3
			IL_003f: ldarg.1
			IL_0040: ldc.i4.s 60
			IL_0042: callvirt instance class [System.Runtime]System.Reflection.PropertyInfo [System.Runtime]System.Type::GetProperty(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0047: stloc.s 4
			IL_0049: ldloc.s 4
			IL_004b: ldnull
			IL_004c: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_0051: brfalse.s IL_0060

			IL_0053: ldloc.s 4
			IL_0055: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.PropertyInfo::GetIndexParameters()
			IL_005a: ldlen
			IL_005b: brtrue.s IL_0060

			IL_005d: ldloc.s 4
			IL_005f: stloc.2

			IL_0060: ldloc.3
			IL_0061: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::get_BaseType()
			IL_0066: stloc.3

			IL_0067: ldloc.3
			IL_0068: ldnull
			IL_0069: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_006e: brfalse.s IL_0079

			IL_0070: ldloc.2
			IL_0071: ldnull
			IL_0072: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Equality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
			IL_0077: brtrue.s IL_003e
		// end loop

		IL_0079: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.PropertyInfo> AgentTouchFix.TestSpawn::_props
		IL_007e: ldloc.0
		IL_007f: ldloc.2
		IL_0080: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.PropertyInfo>::set_Item(!0, !1)
		IL_0085: ldloc.2
		IL_0086: ret
	} // end of method TestSpawn::Prop

	.method private hidebysig static 
		void Resolve () cil managed 
	{
		// Method begins at RVA 0x60fc
		// Header size: 12
		// Code size: 1380 (0x564)
		.maxstack 5
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Type,
			[2] class [System.Runtime]System.Reflection.FieldInfo,
			[3] bool
		)

		IL_0000: ldsfld bool AgentTouchFix.TestSpawn::_resolved
		IL_0005: brfalse.s IL_0008

		IL_0007: ret

		IL_0008: ldc.i4.1
		IL_0009: stsfld bool AgentTouchFix.TestSpawn::_resolved
		IL_000e: ldstr "Verse.Thing"
		IL_0013: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0018: stsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_001d: ldstr "Verse.ThingDef"
		IL_0022: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0027: stsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tDef
		IL_002c: ldstr "Verse.Pawn"
		IL_0031: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0036: stsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tPawn
		IL_003b: ldstr "Verse.Map"
		IL_0040: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0045: stsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_004a: ldstr "Verse.Find"
		IL_004f: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0054: stsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFind
		IL_0059: ldstr "Verse.BaseContent"
		IL_005e: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_0063: stsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tBaseContent
		IL_0068: call class [System.Runtime]System.Type AgentTouchFix.TestSpawn::ResolveFactionType()
		IL_006d: stsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFaction
		IL_0072: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFaction
		IL_0077: ldnull
		IL_0078: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_007d: brtrue.s IL_0092

		IL_007f: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFaction
		IL_0084: ldstr "OfPlayer"
		IL_0089: ldc.i4.0
		IL_008a: ldc.i4.0
		IL_008b: call class AgentTouchFix.Member AgentTouchFix.Member::Resolve(class [System.Runtime]System.Type, string, bool, bool)
		IL_0090: br.s IL_0093

		IL_0092: ldnull

		IL_0093: stsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
		IL_0098: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
		IL_009d: brtrue.s IL_00d3

		IL_009f: ldstr "testspawn: OfPlayer neither a field nor a property on "
		IL_00a4: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFaction
		IL_00a9: ldnull
		IL_00aa: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_00af: brtrue.s IL_00bd

		IL_00b1: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFaction
		IL_00b6: callvirt instance string [System.Runtime]System.Type::get_FullName()
		IL_00bb: br.s IL_00c2

		IL_00bd: ldstr "Verse.Faction / RimWorld.Faction (type not found)"

		IL_00c2: ldstr " - no pawn can match the player faction"
		IL_00c7: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_00cc: call void AgentTouchFix.Refl::Warn(string)
		IL_00d1: br.s IL_0128

		IL_00d3: ldc.i4.5
		IL_00d4: newarr [System.Runtime]System.String
		IL_00d9: dup
		IL_00da: ldc.i4.0
		IL_00db: ldstr "testspawn: OfPlayer resolved as "
		IL_00e0: stelem.ref
		IL_00e1: dup
		IL_00e2: ldc.i4.1
		IL_00e3: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
		IL_00e8: callvirt instance string AgentTouchFix.Member::get_Kind()
		IL_00ed: stelem.ref
		IL_00ee: dup
		IL_00ef: ldc.i4.2
		IL_00f0: ldstr " on "
		IL_00f5: stelem.ref
		IL_00f6: dup
		IL_00f7: ldc.i4.3
		IL_00f8: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
		IL_00fd: callvirt instance string AgentTouchFix.Member::get_DeclaringTypeName()
		IL_0102: stelem.ref
		IL_0103: dup
		IL_0104: ldc.i4.4
		IL_0105: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
		IL_010a: callvirt instance bool AgentTouchFix.Member::get_IsStatic()
		IL_010f: brtrue.s IL_0118

		IL_0111: ldstr " (instance)"
		IL_0116: br.s IL_011d

		IL_0118: ldstr " (static)"

		IL_011d: stelem.ref
		IL_011e: call string [System.Runtime]System.String::Concat(string[])
		IL_0123: call void AgentTouchFix.Refl::Info(string)

		IL_0128: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tDef
		IL_012d: ldnull
		IL_012e: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0133: brfalse.s IL_0185

		IL_0135: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tDef
		IL_013a: ldstr "defName"
		IL_013f: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_0144: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fDefName
		IL_0149: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tDef
		IL_014e: ldstr "defName"
		IL_0153: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0158: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pDefName
		IL_015d: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tDef
		IL_0162: ldstr "uiIcon"
		IL_0167: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_016c: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fUiIcon
		IL_0171: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tDef
		IL_0176: ldstr "uiIcon"
		IL_017b: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0180: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pUiIcon

		IL_0185: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_018a: ldnull
		IL_018b: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0190: brfalse IL_0249

		IL_0195: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_019a: ldstr "def"
		IL_019f: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_01a4: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fDef
		IL_01a9: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_01ae: ldstr "thingIDNumber"
		IL_01b3: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_01b8: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fId
		IL_01bd: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_01c2: ldstr "thingIDNumber"
		IL_01c7: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_01cc: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pId
		IL_01d1: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_01d6: ldstr "factionInt"
		IL_01db: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_01e0: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fFaction
		IL_01e5: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_01ea: ldstr "Faction"
		IL_01ef: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_01f4: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pFaction
		IL_01f9: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_01fe: ldstr "graphicInt"
		IL_0203: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_0208: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fGraphicInt
		IL_020d: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_0212: ldstr "Graphic"
		IL_0217: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_021c: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pGraphic
		IL_0221: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_0226: ldstr "DefaultGraphic"
		IL_022b: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0230: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pDefaultGraphic
		IL_0235: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_023a: ldstr "Rotation"
		IL_023f: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0244: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pRotation

		IL_0249: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tPawn
		IL_024e: ldnull
		IL_024f: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0254: brfalse.s IL_02bb

		IL_0256: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tPawn
		IL_025b: ldstr "equipment"
		IL_0260: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_0265: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fPawnEquipment
		IL_026a: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tPawn
		IL_026f: ldstr "equipment"
		IL_0274: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0279: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pPawnEquipment
		IL_027e: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fPawnEquipment
		IL_0283: ldnull
		IL_0284: call bool [System.Runtime]System.Reflection.FieldInfo::op_Equality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_0289: brtrue.s IL_0297

		IL_028b: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fPawnEquipment
		IL_0290: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.FieldInfo::get_FieldType()
		IL_0295: br.s IL_02a1

		IL_0297: ldstr "Verse.Pawn_EquipmentTracker"
		IL_029c: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)

		IL_02a1: stloc.0
		IL_02a2: ldloc.0
		IL_02a3: ldnull
		IL_02a4: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_02a9: brfalse.s IL_02bb

		IL_02ab: ldloc.0
		IL_02ac: ldstr "Primary"
		IL_02b1: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_02b6: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pPrimary

		IL_02bb: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_02c0: ldnull
		IL_02c1: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_02c6: brfalse IL_0350

		IL_02cb: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_02d0: ldstr "mapPawns"
		IL_02d5: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_02da: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fMapPawns
		IL_02df: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_02e4: ldstr "mapPawns"
		IL_02e9: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_02ee: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMapPawns
		IL_02f3: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fMapPawns
		IL_02f8: ldnull
		IL_02f9: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_02fe: brtrue.s IL_031c

		IL_0300: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMapPawns
		IL_0305: ldnull
		IL_0306: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_030b: brtrue.s IL_0310

		IL_030d: ldnull
		IL_030e: br.s IL_0326

		IL_0310: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMapPawns
		IL_0315: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.PropertyInfo::get_PropertyType()
		IL_031a: br.s IL_0326

		IL_031c: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fMapPawns
		IL_0321: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.FieldInfo::get_FieldType()

		IL_0326: stloc.1
		IL_0327: ldloc.1
		IL_0328: ldnull
		IL_0329: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_032e: brfalse.s IL_0350

		IL_0330: ldloc.1
		IL_0331: ldstr "pawnsSpawned"
		IL_0336: call class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::Field(class [System.Runtime]System.Type, string)
		IL_033b: stsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fPawnsSpawned
		IL_0340: ldloc.1
		IL_0341: ldstr "AllPawnsSpawned"
		IL_0346: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_034b: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pPawnsSpawned

		IL_0350: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFind
		IL_0355: ldnull
		IL_0356: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_035b: brfalse.s IL_0385

		IL_035d: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFind
		IL_0362: ldstr "Maps"
		IL_0367: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_036c: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMaps
		IL_0371: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFind
		IL_0376: ldstr "CurrentMap"
		IL_037b: call class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::Prop(class [System.Runtime]System.Type, string)
		IL_0380: stsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pCurrentMap

		IL_0385: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tBaseContent
		IL_038a: ldnull
		IL_038b: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0390: brfalse.s IL_03ce

		IL_0392: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tBaseContent
		IL_0397: ldstr "BadTex"
		IL_039c: ldc.i4.s 24
		IL_039e: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
		IL_03a3: dup
		IL_03a4: brtrue.s IL_03b8

		IL_03a6: pop
		IL_03a7: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tBaseContent
		IL_03ac: ldstr "BadTex"
		IL_03b1: ldc.i4.s 40
		IL_03b3: callvirt instance class [System.Runtime]System.Reflection.FieldInfo [System.Runtime]System.Type::GetField(string, valuetype [System.Runtime]System.Reflection.BindingFlags)

		IL_03b8: stloc.2
		IL_03b9: ldloc.2
		IL_03ba: ldnull
		IL_03bb: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_03c0: brfalse.s IL_03ce

		IL_03c2: ldloc.2
		IL_03c3: ldnull
		IL_03c4: callvirt instance object [System.Runtime]System.Reflection.FieldInfo::GetValue(object)
		IL_03c9: stsfld object AgentTouchFix.TestSpawn::_badTex

		IL_03ce: ldc.i4.s 22
		IL_03d0: newarr [System.Runtime]System.String
		IL_03d5: dup
		IL_03d6: ldc.i4.0
		IL_03d7: ldstr "testspawn: resolved thing="
		IL_03dc: stelem.ref
		IL_03dd: dup
		IL_03de: ldc.i4.1
		IL_03df: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tThing
		IL_03e4: ldnull
		IL_03e5: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_03ea: stloc.3
		IL_03eb: ldloca.s 3
		IL_03ed: call instance string [System.Runtime]System.Boolean::ToString()
		IL_03f2: stelem.ref
		IL_03f3: dup
		IL_03f4: ldc.i4.2
		IL_03f5: ldstr " def="
		IL_03fa: stelem.ref
		IL_03fb: dup
		IL_03fc: ldc.i4.3
		IL_03fd: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tDef
		IL_0402: ldnull
		IL_0403: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0408: stloc.3
		IL_0409: ldloca.s 3
		IL_040b: call instance string [System.Runtime]System.Boolean::ToString()
		IL_0410: stelem.ref
		IL_0411: dup
		IL_0412: ldc.i4.4
		IL_0413: ldstr " pawn="
		IL_0418: stelem.ref
		IL_0419: dup
		IL_041a: ldc.i4.5
		IL_041b: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tPawn
		IL_0420: ldnull
		IL_0421: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0426: stloc.3
		IL_0427: ldloca.s 3
		IL_0429: call instance string [System.Runtime]System.Boolean::ToString()
		IL_042e: stelem.ref
		IL_042f: dup
		IL_0430: ldc.i4.6
		IL_0431: ldstr " map="
		IL_0436: stelem.ref
		IL_0437: dup
		IL_0438: ldc.i4.7
		IL_0439: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tMap
		IL_043e: ldnull
		IL_043f: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0444: stloc.3
		IL_0445: ldloca.s 3
		IL_0447: call instance string [System.Runtime]System.Boolean::ToString()
		IL_044c: stelem.ref
		IL_044d: dup
		IL_044e: ldc.i4.8
		IL_044f: ldstr " find="
		IL_0454: stelem.ref
		IL_0455: dup
		IL_0456: ldc.i4.s 9
		IL_0458: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFind
		IL_045d: ldnull
		IL_045e: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0463: stloc.3
		IL_0464: ldloca.s 3
		IL_0466: call instance string [System.Runtime]System.Boolean::ToString()
		IL_046b: stelem.ref
		IL_046c: dup
		IL_046d: ldc.i4.s 10
		IL_046f: ldstr " mappawns="
		IL_0474: stelem.ref
		IL_0475: dup
		IL_0476: ldc.i4.s 11
		IL_0478: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fMapPawns
		IL_047d: ldnull
		IL_047e: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_0483: brtrue.s IL_0492

		IL_0485: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMapPawns
		IL_048a: ldnull
		IL_048b: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_0490: br.s IL_0493

		IL_0492: ldc.i4.1

		IL_0493: stloc.3
		IL_0494: ldloca.s 3
		IL_0496: call instance string [System.Runtime]System.Boolean::ToString()
		IL_049b: stelem.ref
		IL_049c: dup
		IL_049d: ldc.i4.s 12
		IL_049f: ldstr " allpawnsspawned="
		IL_04a4: stelem.ref
		IL_04a5: dup
		IL_04a6: ldc.i4.s 13
		IL_04a8: ldsfld class [System.Runtime]System.Reflection.FieldInfo AgentTouchFix.TestSpawn::_fPawnsSpawned
		IL_04ad: ldnull
		IL_04ae: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
		IL_04b3: brtrue.s IL_04c2

		IL_04b5: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pPawnsSpawned
		IL_04ba: ldnull
		IL_04bb: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_04c0: br.s IL_04c3

		IL_04c2: ldc.i4.1

		IL_04c3: stloc.3
		IL_04c4: ldloca.s 3
		IL_04c6: call instance string [System.Runtime]System.Boolean::ToString()
		IL_04cb: stelem.ref
		IL_04cc: dup
		IL_04cd: ldc.i4.s 14
		IL_04cf: ldstr " maps="
		IL_04d4: stelem.ref
		IL_04d5: dup
		IL_04d6: ldc.i4.s 15
		IL_04d8: ldsfld class [System.Runtime]System.Reflection.PropertyInfo AgentTouchFix.TestSpawn::_pMaps
		IL_04dd: ldnull
		IL_04de: call bool [System.Runtime]System.Reflection.PropertyInfo::op_Inequality(class [System.Runtime]System.Reflection.PropertyInfo, class [System.Runtime]System.Reflection.PropertyInfo)
		IL_04e3: stloc.3
		IL_04e4: ldloca.s 3
		IL_04e6: call instance string [System.Runtime]System.Boolean::ToString()
		IL_04eb: stelem.ref
		IL_04ec: dup
		IL_04ed: ldc.i4.s 16
		IL_04ef: ldstr " faction="
		IL_04f4: stelem.ref
		IL_04f5: dup
		IL_04f6: ldc.i4.s 17
		IL_04f8: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFaction
		IL_04fd: ldnull
		IL_04fe: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0503: brtrue.s IL_0511

		IL_0505: ldsfld class [System.Runtime]System.Type AgentTouchFix.TestSpawn::_tFaction
		IL_050a: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_050f: br.s IL_0516

		IL_0511: ldstr "none"

		IL_0516: stelem.ref
		IL_0517: dup
		IL_0518: ldc.i4.s 18
		IL_051a: ldstr " ofplayer="
		IL_051f: stelem.ref
		IL_0520: dup
		IL_0521: ldc.i4.s 19
		IL_0523: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
		IL_0528: brfalse.s IL_0536

		IL_052a: ldsfld class AgentTouchFix.Member AgentTouchFix.TestSpawn::_mOfPlayer
		IL_052f: callvirt instance string AgentTouchFix.Member::get_Kind()
		IL_0534: br.s IL_053b

		IL_0536: ldstr "none"

		IL_053b: stelem.ref
		IL_053c: dup
		IL_053d: ldc.i4.s 20
		IL_053f: ldstr " badTex="
		IL_0544: stelem.ref
		IL_0545: dup
		IL_0546: ldc.i4.s 21
		IL_0548: ldsfld object AgentTouchFix.TestSpawn::_badTex
		IL_054d: ldnull
		IL_054e: cgt.un
		IL_0550: stloc.3
		IL_0551: ldloca.s 3
		IL_0553: call instance string [System.Runtime]System.Boolean::ToString()
		IL_0558: stelem.ref
		IL_0559: call string [System.Runtime]System.String::Concat(string[])
		IL_055e: call void AgentTouchFix.Refl::Info(string)
		IL_0563: ret
	} // end of method TestSpawn::Resolve

	.method private hidebysig static 
		class [System.Runtime]System.Type ResolveFactionType () cil managed 
	{
		// Method begins at RVA 0x666c
		// Header size: 12
		// Code size: 57 (0x39)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Type
		)

		IL_0000: ldstr "Verse.Faction"
		IL_0005: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)
		IL_000a: dup
		IL_000b: brtrue.s IL_0018

		IL_000d: pop
		IL_000e: ldstr "RimWorld.Faction"
		IL_0013: call class [System.Runtime]System.Type AgentTouchFix.Refl::T(string)

		IL_0018: stloc.0
		IL_0019: ldloc.0
		IL_001a: ldnull
		IL_001b: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0020: brfalse.s IL_0037

		IL_0022: ldstr "testspawn: faction type "
		IL_0027: ldloc.0
		IL_0028: callvirt instance string [System.Runtime]System.Type::get_FullName()
		IL_002d: call string [System.Runtime]System.String::Concat(string, string)
		IL_0032: call void AgentTouchFix.Refl::Info(string)

		IL_0037: ldloc.0
		IL_0038: ret
	} // end of method TestSpawn::ResolveFactionType

	.method private hidebysig static 
		void WarnOnce (
			string m
		) cil managed 
	{
		// Method begins at RVA 0x66b1
		// Header size: 1
		// Code size: 30 (0x1e)
		.maxstack 8

		IL_0000: ldsflda int32 AgentTouchFix.TestSpawn::_warned
		IL_0005: ldc.i4.1
		IL_0006: call int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&, int32)
		IL_000b: brtrue.s IL_001d

		IL_000d: ldstr "testspawn: "
		IL_0012: ldarg.0
		IL_0013: call string [System.Runtime]System.String::Concat(string, string)
		IL_0018: call void AgentTouchFix.Refl::Warn(string)

		IL_001d: ret
	} // end of method TestSpawn::WarnOnce

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x66d0
		// Header size: 1
		// Code size: 31 (0x1f)
		.maxstack 8

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.FieldInfo>::.ctor()
		IL_0005: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.FieldInfo> AgentTouchFix.TestSpawn::_fields
		IL_000a: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.PropertyInfo>::.ctor()
		IL_000f: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.PropertyInfo> AgentTouchFix.TestSpawn::_props
		IL_0014: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.MethodInfo>::.ctor()
		IL_0019: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Reflection.MethodInfo> AgentTouchFix.TestSpawn::_matAt
		IL_001e: ret
	} // end of method TestSpawn::.cctor

} // end of class AgentTouchFix.TestSpawn

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.TestSpawnDecision
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal int32 LineCap = int32(20)
	.field assembly static literal int32 MaxCell = int32(200)
	.field assembly static literal string NoPlayerPawns = "no-player-pawns"

	// Methods
	.method assembly hidebysig static 
		bool HasRoom (
			int32 written,
			int32 cap
		) cil managed 
	{
		// Method begins at RVA 0x66f0
		// Header size: 1
		// Code size: 5 (0x5)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: clt
		IL_0004: ret
	} // end of method TestSpawnDecision::HasRoom

	.method assembly hidebysig static 
		bool Same (
			bool texNull,
			bool iconNull,
			bool referenceEqual
		) cil managed 
	{
		// Method begins at RVA 0x66f6
		// Header size: 1
		// Code size: 9 (0x9)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: or
		IL_0003: brfalse.s IL_0007

		IL_0005: ldc.i4.0
		IL_0006: ret

		IL_0007: ldarg.2
		IL_0008: ret
	} // end of method TestSpawnDecision::Same

	.method assembly hidebysig static 
		string ThingLine (
			string defName,
			int32 id,
			string graphicType,
			string texName,
			int32 width,
			int32 height,
			string uiIcon,
			bool same,
			int32 subGraphics
		) cil managed 
	{
		// Method begins at RVA 0x6700
		// Header size: 12
		// Code size: 171 (0xab)
		.maxstack 5

		IL_0000: ldc.i4.s 16
		IL_0002: newarr [System.Runtime]System.String
		IL_0007: dup
		IL_0008: ldc.i4.0
		IL_0009: ldstr "test: thing def="
		IL_000e: stelem.ref
		IL_000f: dup
		IL_0010: ldc.i4.1
		IL_0011: ldarg.0
		IL_0012: call string AgentTouchFix.TestSpawnDecision::Cell(string)
		IL_0017: stelem.ref
		IL_0018: dup
		IL_0019: ldc.i4.2
		IL_001a: ldstr " id="
		IL_001f: stelem.ref
		IL_0020: dup
		IL_0021: ldc.i4.3
		IL_0022: ldarg.1
		IL_0023: call string AgentTouchFix.TestSpawnDecision::Int(int32)
		IL_0028: stelem.ref
		IL_0029: dup
		IL_002a: ldc.i4.4
		IL_002b: ldstr " graphic="
		IL_0030: stelem.ref
		IL_0031: dup
		IL_0032: ldc.i4.5
		IL_0033: ldarg.2
		IL_0034: call string AgentTouchFix.TestSpawnDecision::Cell(string)
		IL_0039: stelem.ref
		IL_003a: dup
		IL_003b: ldc.i4.6
		IL_003c: ldstr " tex="
		IL_0041: stelem.ref
		IL_0042: dup
		IL_0043: ldc.i4.7
		IL_0044: ldarg.3
		IL_0045: call string AgentTouchFix.TestSpawnDecision::Cell(string)
		IL_004a: stelem.ref
		IL_004b: dup
		IL_004c: ldc.i4.8
		IL_004d: ldstr " size="
		IL_0052: stelem.ref
		IL_0053: dup
		IL_0054: ldc.i4.s 9
		IL_0056: ldarg.s width
		IL_0058: ldarg.s height
		IL_005a: call string AgentTouchFix.TestSpawnDecision::Size(int32, int32)
		IL_005f: stelem.ref
		IL_0060: dup
		IL_0061: ldc.i4.s 10
		IL_0063: ldstr " uiIcon="
		IL_0068: stelem.ref
		IL_0069: dup
		IL_006a: ldc.i4.s 11
		IL_006c: ldarg.s uiIcon
		IL_006e: call string AgentTouchFix.TestSpawnDecision::Cell(string)
		IL_0073: stelem.ref
		IL_0074: dup
		IL_0075: ldc.i4.s 12
		IL_0077: ldstr " same="
		IL_007c: stelem.ref
		IL_007d: dup
		IL_007e: ldc.i4.s 13
		IL_0080: ldarg.s same
		IL_0082: brtrue.s IL_008b

		IL_0084: ldstr "false"
		IL_0089: br.s IL_0090

		IL_008b: ldstr "true"

		IL_0090: stelem.ref
		IL_0091: dup
		IL_0092: ldc.i4.s 14
		IL_0094: ldstr " subgraphics="
		IL_0099: stelem.ref
		IL_009a: dup
		IL_009b: ldc.i4.s 15
		IL_009d: ldarg.s subGraphics
		IL_009f: call string AgentTouchFix.TestSpawnDecision::SubGraphicsText(int32)
		IL_00a4: stelem.ref
		IL_00a5: call string [System.Runtime]System.String::Concat(string[])
		IL_00aa: ret
	} // end of method TestSpawnDecision::ThingLine

	.method assembly hidebysig static 
		string SubGraphicsText (
			int32 count
		) cil managed 
	{
		// Method begins at RVA 0x67b7
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldc.i4.0
		IL_0002: blt.s IL_000b

		IL_0004: ldarg.0
		IL_0005: call string AgentTouchFix.TestSpawnDecision::Int(int32)
		IL_000a: ret

		IL_000b: ldstr "-"
		IL_0010: ret
	} // end of method TestSpawnDecision::SubGraphicsText

	.method assembly hidebysig static 
		string SkipLine (
			string reason
		) cil managed 
	{
		// Method begins at RVA 0x67c9
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: ldstr "test: skip "
		IL_0005: ldarg.0
		IL_0006: call string AgentTouchFix.TestSpawnDecision::Cell(string)
		IL_000b: call string [System.Runtime]System.String::Concat(string, string)
		IL_0010: ret
	} // end of method TestSpawnDecision::SkipLine

	.method assembly hidebysig static 
		string Cell (
			string 'value'
		) cil managed 
	{
		// Method begins at RVA 0x67dc
		// Header size: 12
		// Code size: 139 (0x8b)
		.maxstack 3
		.locals init (
			[0] char[],
			[1] string,
			[2] int32,
			[3] char
		)

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_000b

		IL_0003: ldarg.0
		IL_0004: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_0009: brtrue.s IL_0011

		IL_000b: ldstr "null"
		IL_0010: ret

		IL_0011: ldnull
		IL_0012: stloc.0
		IL_0013: ldc.i4.0
		IL_0014: stloc.2
		IL_0015: br.s IL_003c
		// loop start (head: IL_003c)
			IL_0017: ldarg.0
			IL_0018: ldloc.2
			IL_0019: callvirt instance char [System.Runtime]System.String::get_Chars(int32)
			IL_001e: stloc.3
			IL_001f: ldloc.3
			IL_0020: ldc.i4.s 32
			IL_0022: blt.s IL_0029

			IL_0024: ldloc.3
			IL_0025: ldc.i4.s 127
			IL_0027: bne.un.s IL_0038

			IL_0029: ldloc.0
			IL_002a: brtrue.s IL_0033

			IL_002c: ldarg.0
			IL_002d: callvirt instance char[] [System.Runtime]System.String::ToCharArray()
			IL_0032: stloc.0

			IL_0033: ldloc.0
			IL_0034: ldloc.2
			IL_0035: ldc.i4.s 32
			IL_0037: stelem.i2

			IL_0038: ldloc.2
			IL_0039: ldc.i4.1
			IL_003a: add
			IL_003b: stloc.2

			IL_003c: ldloc.2
			IL_003d: ldarg.0
			IL_003e: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_0043: blt.s IL_0017
		// end loop

		IL_0045: ldloc.0
		IL_0046: brfalse.s IL_0050

		IL_0048: ldloc.0
		IL_0049: newobj instance void [System.Runtime]System.String::.ctor(char[])
		IL_004e: br.s IL_0051

		IL_0050: ldarg.0

		IL_0051: callvirt instance string [System.Runtime]System.String::Trim()
		IL_0056: stloc.1
		IL_0057: ldloc.1
		IL_0058: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_005d: brtrue.s IL_0065

		IL_005f: ldstr "null"
		IL_0064: ret

		IL_0065: ldloc.1
		IL_0066: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_006b: ldc.i4 200
		IL_0070: ble.s IL_0089

		IL_0072: ldloc.1
		IL_0073: ldc.i4.0
		IL_0074: ldc.i4 200
		IL_0079: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)
		IL_007e: ldstr "~"
		IL_0083: call string [System.Runtime]System.String::Concat(string, string)
		IL_0088: stloc.1

		IL_0089: ldloc.1
		IL_008a: ret
	} // end of method TestSpawnDecision::Cell

	.method assembly hidebysig static 
		string Size (
			int32 width,
			int32 height
		) cil managed 
	{
		// Method begins at RVA 0x6873
		// Header size: 1
		// Code size: 37 (0x25)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldc.i4.0
		IL_0002: ble.s IL_0008

		IL_0004: ldarg.1
		IL_0005: ldc.i4.0
		IL_0006: bgt.s IL_000e

		IL_0008: ldstr "null"
		IL_000d: ret

		IL_000e: ldarg.0
		IL_000f: call string AgentTouchFix.TestSpawnDecision::Int(int32)
		IL_0014: ldstr "x"
		IL_0019: ldarg.1
		IL_001a: call string AgentTouchFix.TestSpawnDecision::Int(int32)
		IL_001f: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0024: ret
	} // end of method TestSpawnDecision::Size

	.method private hidebysig static 
		string Int (
			int32 'value'
		) cil managed 
	{
		// Method begins at RVA 0x6899
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarga.s 'value'
		IL_0002: call class [System.Runtime]System.Globalization.CultureInfo [System.Runtime]System.Globalization.CultureInfo::get_InvariantCulture()
		IL_0007: call instance string [System.Runtime]System.Int32::ToString(class [System.Runtime]System.IFormatProvider)
		IL_000c: ret
	} // end of method TestSpawnDecision::Int

} // end of class AgentTouchFix.TestSpawnDecision

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.TexStMath
	extends [System.Runtime]System.Object
{
	// Fields
	.field assembly static literal float32 IdentX = float32(0.0)
	.field assembly static literal float32 IdentY = float32(0.0)
	.field assembly static literal float32 IdentZ = float32(1)
	.field assembly static literal float32 IdentW = float32(1)

	// Methods
	.method assembly hidebysig static 
		void EngineTransform (
			float32& x,
			float32& y,
			float32& z,
			float32& w,
			bool flipV,
			bool scaleFirst
		) cil managed 
	{
		// Method begins at RVA 0x68a8
		// Header size: 12
		// Code size: 48 (0x30)
		.maxstack 3
		.locals init (
			[0] float32,
			[1] float32,
			[2] float32,
			[3] float32
		)

		IL_0000: ldarg.s flipV
		IL_0002: brfalse.s IL_0013

		IL_0004: ldarg.1
		IL_0005: ldc.r4 1
		IL_000a: ldarg.1
		IL_000b: ldind.r4
		IL_000c: sub
		IL_000d: stind.r4
		IL_000e: ldarg.3
		IL_000f: ldarg.3
		IL_0010: ldind.r4
		IL_0011: neg
		IL_0012: stind.r4

		IL_0013: ldarg.s scaleFirst
		IL_0015: brfalse.s IL_002f

		IL_0017: ldarg.2
		IL_0018: ldind.r4
		IL_0019: stloc.0
		IL_001a: ldarg.3
		IL_001b: ldind.r4
		IL_001c: stloc.1
		IL_001d: ldarg.0
		IL_001e: ldind.r4
		IL_001f: stloc.2
		IL_0020: ldarg.1
		IL_0021: ldind.r4
		IL_0022: stloc.3
		IL_0023: ldarg.0
		IL_0024: ldloc.0
		IL_0025: stind.r4
		IL_0026: ldarg.1
		IL_0027: ldloc.1
		IL_0028: stind.r4
		IL_0029: ldarg.2
		IL_002a: ldloc.2
		IL_002b: stind.r4
		IL_002c: ldarg.3
		IL_002d: ldloc.3
		IL_002e: stind.r4

		IL_002f: ret
	} // end of method TexStMath::EngineTransform

	.method assembly hidebysig static 
		void PropertyForIdentity (
			[out] float32& x,
			[out] float32& y,
			[out] float32& z,
			[out] float32& w,
			bool flipV,
			bool scaleFirst
		) cil managed 
	{
		// Method begins at RVA 0x68e4
		// Header size: 12
		// Code size: 76 (0x4c)
		.maxstack 3
		.locals init (
			[0] float32,
			[1] float32,
			[2] float32,
			[3] float32
		)

		IL_0000: ldarg.0
		IL_0001: ldc.r4 0.0
		IL_0006: stind.r4
		IL_0007: ldarg.1
		IL_0008: ldc.r4 0.0
		IL_000d: stind.r4
		IL_000e: ldarg.2
		IL_000f: ldc.r4 1
		IL_0014: stind.r4
		IL_0015: ldarg.3
		IL_0016: ldc.r4 1
		IL_001b: stind.r4
		IL_001c: ldarg.s scaleFirst
		IL_001e: brfalse.s IL_0038

		IL_0020: ldarg.2
		IL_0021: ldind.r4
		IL_0022: stloc.0
		IL_0023: ldarg.3
		IL_0024: ldind.r4
		IL_0025: stloc.1
		IL_0026: ldarg.0
		IL_0027: ldind.r4
		IL_0028: stloc.2
		IL_0029: ldarg.1
		IL_002a: ldind.r4
		IL_002b: stloc.3
		IL_002c: ldarg.0
		IL_002d: ldloc.0
		IL_002e: stind.r4
		IL_002f: ldarg.1
		IL_0030: ldloc.1
		IL_0031: stind.r4
		IL_0032: ldarg.2
		IL_0033: ldloc.2
		IL_0034: stind.r4
		IL_0035: ldarg.3
		IL_0036: ldloc.3
		IL_0037: stind.r4

		IL_0038: ldarg.s flipV
		IL_003a: brfalse.s IL_004b

		IL_003c: ldarg.1
		IL_003d: ldc.r4 1
		IL_0042: ldarg.1
		IL_0043: ldind.r4
		IL_0044: sub
		IL_0045: stind.r4
		IL_0046: ldarg.3
		IL_0047: ldarg.3
		IL_0048: ldind.r4
		IL_0049: neg
		IL_004a: stind.r4

		IL_004b: ret
	} // end of method TexStMath::PropertyForIdentity

} // end of class AgentTouchFix.TexStMath

.class private auto ansi abstract sealed beforefieldinit AgentTouchFix.UvFix
	extends [System.Runtime]System.Object
{
	// Fields
	.field private static int32 _grayIndex
	.field private static int32 _flipped
	.field private static bool _logged

	// Methods
	.method assembly hidebysig static 
		void Init () cil managed 
	{
		// Method begins at RVA 0x693c
		// Header size: 12
		// Code size: 433 (0x1b1)
		.maxstack 6
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.MethodInfo,
			[2] int32,
			[3] class [System.Runtime]System.Reflection.MethodInfo[],
			[4] int32,
			[5] class [System.Runtime]System.Reflection.MethodInfo,
			[6] class [System.Runtime]System.Reflection.ParameterInfo[],
			[7] bool,
			[8] object,
			[9] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldstr "Verse.Widgets"
			IL_0005: call class [System.Runtime]System.Type AgentTouchFix.UvFix::FindType(string)
			IL_000a: stloc.0
			IL_000b: ldloc.0
			IL_000c: ldnull
			IL_000d: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0012: brfalse.s IL_0023

			IL_0014: ldstr "grayfix: Verse.Widgets not found"
			IL_0019: call void AgentTouchFix.Refl::Warn(string)
			IL_001e: leave IL_01b0

			IL_0023: ldtoken AgentTouchFix.UvFix
			IL_0028: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_002d: ldstr "Prefix"
			IL_0032: ldc.i4.s 40
			IL_0034: call instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string, valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0039: stloc.1
			IL_003a: ldloc.1
			IL_003b: ldnull
			IL_003c: call bool [System.Runtime]System.Reflection.MethodInfo::op_Equality(class [System.Runtime]System.Reflection.MethodInfo, class [System.Runtime]System.Reflection.MethodInfo)
			IL_0041: brfalse.s IL_0052

			IL_0043: ldstr "grayfix: prefix missing"
			IL_0048: call void AgentTouchFix.Refl::Warn(string)
			IL_004d: leave IL_01b0

			IL_0052: ldc.i4.0
			IL_0053: stloc.2
			IL_0054: ldloc.0
			IL_0055: ldc.i4.s 24
			IL_0057: callvirt instance class [System.Runtime]System.Reflection.MethodInfo[] [System.Runtime]System.Type::GetMethods(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_005c: stloc.3
			IL_005d: ldc.i4.0
			IL_005e: stloc.s 4
			IL_0060: br IL_0147
			// loop start (head: IL_0147)
				IL_0065: ldloc.3
				IL_0066: ldloc.s 4
				IL_0068: ldelem.ref
				IL_0069: stloc.s 5
				IL_006b: ldloc.s 5
				IL_006d: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_0072: ldstr "ThingIcon"
				IL_0077: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_007c: brtrue IL_0141

				IL_0081: ldloc.s 5
				IL_0083: callvirt instance class [System.Runtime]System.Reflection.ParameterInfo[] [System.Runtime]System.Reflection.MethodBase::GetParameters()
				IL_0088: stloc.s 6
				IL_008a: ldloc.s 6
				IL_008c: ldlen
				IL_008d: conv.i4
				IL_008e: ldc.i4.7
				IL_008f: bne.un IL_0141

				IL_0094: ldloc.s 6
				IL_0096: ldc.i4.0
				IL_0097: ldelem.ref
				IL_0098: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
				IL_009d: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_00a2: ldstr "Rect"
				IL_00a7: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_00ac: brtrue IL_0141

				IL_00b1: ldloc.s 6
				IL_00b3: ldc.i4.1
				IL_00b4: ldelem.ref
				IL_00b5: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
				IL_00ba: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_00bf: ldstr "Thing"
				IL_00c4: call bool [System.Runtime]System.String::op_Inequality(string, string)
				IL_00c9: brtrue.s IL_0141

				IL_00cb: ldloc.s 6
				IL_00cd: ldc.i4.6
				IL_00ce: ldelem.ref
				IL_00cf: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.ParameterInfo::get_ParameterType()
				IL_00d4: ldtoken [System.Runtime]System.Boolean
				IL_00d9: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
				IL_00de: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_00e3: brtrue.s IL_0141

				IL_00e5: ldloc.s 6
				IL_00e7: ldc.i4.6
				IL_00e8: ldelem.ref
				IL_00e9: callvirt instance bool [System.Runtime]System.Reflection.ParameterInfo::get_HasDefaultValue()
				IL_00ee: brfalse.s IL_0116

				IL_00f0: ldloc.s 6
				IL_00f2: ldc.i4.6
				IL_00f3: ldelem.ref
				IL_00f4: callvirt instance object [System.Runtime]System.Reflection.ParameterInfo::get_DefaultValue()
				IL_00f9: stloc.s 8
				IL_00fb: ldloc.s 8
				IL_00fd: isinst [System.Runtime]System.Boolean
				IL_0102: brfalse.s IL_0110

				IL_0104: ldloc.s 8
				IL_0106: unbox.any [System.Runtime]System.Boolean
				IL_010b: stloc.s 7
				IL_010d: ldc.i4.1
				IL_010e: br.s IL_0111

				IL_0110: ldc.i4.0

				IL_0111: ldc.i4.0
				IL_0112: ceq
				IL_0114: br.s IL_0117

				IL_0116: ldc.i4.1

				IL_0117: ldloc.s 7
				IL_0119: or
				IL_011a: brtrue.s IL_0141

				IL_011c: ldc.i4.6
				IL_011d: stsfld int32 AgentTouchFix.UvFix::_grayIndex
				IL_0122: ldstr "sleepsheep.waylith.agenttouchfix.grayfix"
				IL_0127: newobj instance void ['0Harmony']HarmonyLib.Harmony::.ctor(string)
				IL_012c: ldloc.s 5
				IL_012e: ldloc.1
				IL_012f: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Reflection.MethodInfo)
				IL_0134: ldnull
				IL_0135: ldnull
				IL_0136: ldnull
				IL_0137: call instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
				IL_013c: pop
				IL_013d: ldloc.2
				IL_013e: ldc.i4.1
				IL_013f: add
				IL_0140: stloc.2

				IL_0141: ldloc.s 4
				IL_0143: ldc.i4.1
				IL_0144: add
				IL_0145: stloc.s 4

				IL_0147: ldloc.s 4
				IL_0149: ldloc.3
				IL_014a: ldlen
				IL_014b: conv.i4
				IL_014c: blt IL_0065
			// end loop

			IL_0151: ldstr "grayfix: patched "
			IL_0156: ldloca.s 2
			IL_0158: call instance string [System.Runtime]System.Int32::ToString()
			IL_015d: ldstr " ThingIcon(Rect,Thing,...) overload(s), grayscale at #"
			IL_0162: ldsflda int32 AgentTouchFix.UvFix::_grayIndex
			IL_0167: call instance string [System.Runtime]System.Int32::ToString()
			IL_016c: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_0171: call void AgentTouchFix.Refl::Info(string)
			IL_0176: ldloc.2
			IL_0177: brtrue.s IL_0183

			IL_0179: ldstr "grayfix: no matching overload - nothing patched"
			IL_017e: call void AgentTouchFix.Refl::Warn(string)

			IL_0183: leave.s IL_01b0
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0185: stloc.s 9
			IL_0187: ldstr "grayfix: install threw "
			IL_018c: ldloc.s 9
			IL_018e: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Exception::GetType()
			IL_0193: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0198: ldstr ": "
			IL_019d: ldloc.s 9
			IL_019f: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_01a4: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_01a9: call void AgentTouchFix.Refl::Warn(string)
			IL_01ae: leave.s IL_01b0
		} // end handler

		IL_01b0: ret
	} // end of method UvFix::Init

	.method private hidebysig static 
		bool Prefix (
			object[] __args
		) cil managed 
	{
		// Method begins at RVA 0x6b18
		// Header size: 12
		// Code size: 185 (0xb9)
		.maxstack 4
		.locals init (
			[0] bool,
			[1] bool,
			[2] object,
			[3] class [System.Runtime]System.Exception
		)

		.try
		{
			IL_0000: ldsfld int32 AgentTouchFix.UvFix::_grayIndex
			IL_0005: ldc.i4.0
			IL_0006: blt.s IL_0015

			IL_0008: ldarg.0
			IL_0009: brfalse.s IL_0015

			IL_000b: ldarg.0
			IL_000c: ldlen
			IL_000d: conv.i4
			IL_000e: ldsfld int32 AgentTouchFix.UvFix::_grayIndex
			IL_0013: bgt.s IL_001c

			IL_0015: ldc.i4.1
			IL_0016: stloc.1
			IL_0017: leave IL_00b7

			IL_001c: ldarg.0
			IL_001d: ldsfld int32 AgentTouchFix.UvFix::_grayIndex
			IL_0022: ldelem.ref
			IL_0023: stloc.2
			IL_0024: ldloc.2
			IL_0025: isinst [System.Runtime]System.Boolean
			IL_002a: brfalse.s IL_0036

			IL_002c: ldloc.2
			IL_002d: unbox.any [System.Runtime]System.Boolean
			IL_0032: stloc.0
			IL_0033: ldloc.0
			IL_0034: brtrue.s IL_003a

			IL_0036: ldc.i4.1
			IL_0037: stloc.1
			IL_0038: leave.s IL_00b7

			IL_003a: ldarg.0
			IL_003b: ldsfld int32 AgentTouchFix.UvFix::_grayIndex
			IL_0040: ldc.i4.0
			IL_0041: box [System.Runtime]System.Boolean
			IL_0046: stelem.ref
			IL_0047: ldsfld int32 AgentTouchFix.UvFix::_flipped
			IL_004c: ldc.i4.1
			IL_004d: add
			IL_004e: stsfld int32 AgentTouchFix.UvFix::_flipped
			IL_0053: ldsfld bool AgentTouchFix.UvFix::_logged
			IL_0058: brtrue.s IL_007e

			IL_005a: ldc.i4.1
			IL_005b: stsfld bool AgentTouchFix.UvFix::_logged
			IL_0060: ldstr "grayfix: first grayscale flip (icon "
			IL_0065: ldsflda int32 AgentTouchFix.UvFix::_flipped
			IL_006a: call instance string [System.Runtime]System.Int32::ToString()
			IL_006f: ldstr ")"
			IL_0074: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_0079: call void AgentTouchFix.Refl::Info(string)

			IL_007e: leave.s IL_00b5
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0080: stloc.3
			IL_0081: ldsfld bool AgentTouchFix.UvFix::_logged
			IL_0086: brtrue.s IL_00b3

			IL_0088: ldc.i4.1
			IL_0089: stsfld bool AgentTouchFix.UvFix::_logged
			IL_008e: ldstr "grayfix: prefix threw "
			IL_0093: ldloc.3
			IL_0094: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Exception::GetType()
			IL_0099: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_009e: ldstr ": "
			IL_00a3: ldloc.3
			IL_00a4: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_00a9: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_00ae: call void AgentTouchFix.Refl::Warn(string)

			IL_00b3: leave.s IL_00b5
		} // end handler

		IL_00b5: ldc.i4.1
		IL_00b6: ret

		IL_00b7: ldloc.1
		IL_00b8: ret
	} // end of method UvFix::Prefix

	.method private hidebysig static 
		class [System.Runtime]System.Type FindType (
			string name
		) cil managed 
	{
		// Method begins at RVA 0x6bf0
		// Header size: 12
		// Code size: 79 (0x4f)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Reflection.Assembly[],
			[2] int32,
			[3] class [System.Runtime]System.Reflection.Assembly,
			[4] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetType(string)
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: ldnull
		IL_0009: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_000e: brfalse.s IL_0012

		IL_0010: ldloc.0
		IL_0011: ret

		IL_0012: call class [System.Runtime]System.AppDomain [System.Runtime]System.AppDomain::get_CurrentDomain()
		IL_0017: callvirt instance class [System.Runtime]System.Reflection.Assembly[] [System.Runtime]System.AppDomain::GetAssemblies()
		IL_001c: stloc.1
		IL_001d: ldc.i4.0
		IL_001e: stloc.2
		IL_001f: br.s IL_0044
		// loop start (head: IL_0044)
			IL_0021: ldloc.1
			IL_0022: ldloc.2
			IL_0023: ldelem.ref
			IL_0024: stloc.3
			.try
			{
				IL_0025: ldloc.3
				IL_0026: ldarg.0
				IL_0027: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.Assembly::GetType(string)
				IL_002c: stloc.0
				IL_002d: ldloc.0
				IL_002e: ldnull
				IL_002f: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_0034: brfalse.s IL_003b

				IL_0036: ldloc.0
				IL_0037: stloc.s 4
				IL_0039: leave.s IL_004c

				IL_003b: leave.s IL_0040
			} // end .try
			catch [System.Runtime]System.Object
			{
				IL_003d: pop
				IL_003e: leave.s IL_0040
			} // end handler

			IL_0040: ldloc.2
			IL_0041: ldc.i4.1
			IL_0042: add
			IL_0043: stloc.2

			IL_0044: ldloc.2
			IL_0045: ldloc.1
			IL_0046: ldlen
			IL_0047: conv.i4
			IL_0048: blt.s IL_0021
		// end loop

		IL_004a: ldnull
		IL_004b: ret

		IL_004c: ldloc.s 4
		IL_004e: ret
	} // end of method UvFix::FindType

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x6c5c
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldc.i4.m1
		IL_0001: stsfld int32 AgentTouchFix.UvFix::_grayIndex
		IL_0006: ret
	} // end of method UvFix::.cctor

} // end of class AgentTouchFix.UvFix

