// IL code: Assembly-CSharp
.class public auto ansi abstract sealed beforefieldinit Verse.StaticConstructorOnStartupUtility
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
		.field public static initonly class Verse.StaticConstructorOnStartupUtility/'<>c' '<>9'
		.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.Reflection.FieldInfo, bool> '<>9__2_1'

		// Methods
		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0x321fa
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void Verse.StaticConstructorOnStartupUtility/'<>c'::.ctor()
			IL_0005: stsfld class Verse.StaticConstructorOnStartupUtility/'<>c' Verse.StaticConstructorOnStartupUtility/'<>c'::'<>9'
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
			instance bool '<ReportProbablyMissingAttributes>b__2_1' (
				class [System.Runtime]System.Reflection.FieldInfo x
			) cil managed noinlining 
		{
			// Method begins at RVA 0x32208
			// Header size: 12
			// Code size: 131 (0x83)
			.maxstack 2
			.locals init (
				[0] class [System.Runtime]System.Type
			)

			IL_0000: ldarg.1
			IL_0001: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.FieldInfo::get_FieldType()
			IL_0006: stloc.0
			IL_0007: ldloc.0
			IL_0008: callvirt instance bool [System.Runtime]System.Type::get_IsArray()
			IL_000d: brfalse.s IL_0016

			IL_000f: ldloc.0
			IL_0010: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::GetElementType()
			IL_0015: stloc.0

			IL_0016: ldtoken [UnityStubs]UnityEngine.Texture
			IL_001b: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0020: ldloc.0
			IL_0021: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_0026: brtrue.s IL_0081

			IL_0028: ldtoken [UnityStubs]UnityEngine.Material
			IL_002d: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0032: ldloc.0
			IL_0033: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_0038: brtrue.s IL_0081

			IL_003a: ldtoken [UnityStubs]UnityEngine.Shader
			IL_003f: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0044: ldloc.0
			IL_0045: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_004a: brtrue.s IL_0081

			IL_004c: ldtoken Verse.Graphic
			IL_0051: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0056: ldloc.0
			IL_0057: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_005c: brtrue.s IL_0081

			IL_005e: ldtoken [UnityStubs]UnityEngine.GameObject
			IL_0063: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0068: ldloc.0
			IL_0069: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_006e: brtrue.s IL_0081

			IL_0070: ldtoken [UnityStubs]UnityEngine.MaterialPropertyBlock
			IL_0075: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_007a: ldloc.0
			IL_007b: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_0080: ret

			IL_0081: ldc.i4.1
			IL_0082: ret
		} // end of method '<>c'::'<ReportProbablyMissingAttributes>b__2_1'

	} // end of class <>c

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass2_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public valuetype [System.Runtime]System.Reflection.BindingFlags bindingFlags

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
		} // end of method '<>c__DisplayClass2_0'::.ctor

		.method public hidebysig 
			instance void '<ReportProbablyMissingAttributes>b__0' (
				class [System.Runtime]System.Type t
			) cil managed noinlining 
		{
			// Method begins at RVA 0x32298
			// Header size: 12
			// Code size: 148 (0x94)
			.maxstack 4
			.locals init (
				[0] class [System.Runtime]System.Reflection.FieldInfo
			)

			IL_0000: ldarg.1
			IL_0001: call bool Verse.GenAttribute::HasAttribute<class Verse.StaticConstructorOnStartup>(class [System.Runtime]System.Reflection.MemberInfo)
			IL_0006: brfalse.s IL_0009

			IL_0008: ret

			IL_0009: ldarg.1
			IL_000a: ldarg.0
			IL_000b: ldfld valuetype [System.Runtime]System.Reflection.BindingFlags Verse.StaticConstructorOnStartupUtility/'<>c__DisplayClass2_0'::bindingFlags
			IL_0010: callvirt instance class [System.Runtime]System.Reflection.FieldInfo[] [System.Runtime]System.Type::GetFields(valuetype [System.Runtime]System.Reflection.BindingFlags)
			IL_0015: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Reflection.FieldInfo, bool> Verse.StaticConstructorOnStartupUtility/'<>c'::'<>9__2_1'
			IL_001a: dup
			IL_001b: brtrue.s IL_0034

			IL_001d: pop
			IL_001e: ldsfld class Verse.StaticConstructorOnStartupUtility/'<>c' Verse.StaticConstructorOnStartupUtility/'<>c'::'<>9'
			IL_0023: ldftn instance bool Verse.StaticConstructorOnStartupUtility/'<>c'::'<ReportProbablyMissingAttributes>b__2_1'(class [System.Runtime]System.Reflection.FieldInfo)
			IL_0029: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Reflection.FieldInfo, bool>::.ctor(object, native int)
			IL_002e: dup
			IL_002f: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Reflection.FieldInfo, bool> Verse.StaticConstructorOnStartupUtility/'<>c'::'<>9__2_1'

			IL_0034: call !!0 [System.Linq]System.Linq.Enumerable::FirstOrDefault<class [System.Runtime]System.Reflection.FieldInfo>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
			IL_0039: stloc.0
			IL_003a: ldloc.0
			IL_003b: ldnull
			IL_003c: call bool [System.Runtime]System.Reflection.FieldInfo::op_Inequality(class [System.Runtime]System.Reflection.FieldInfo, class [System.Runtime]System.Reflection.FieldInfo)
			IL_0041: brfalse.s IL_0093

			IL_0043: ldc.i4.7
			IL_0044: newarr [System.Runtime]System.String
			IL_0049: dup
			IL_004a: ldc.i4.0
			IL_004b: ldstr "Type "
			IL_0050: stelem.ref
			IL_0051: dup
			IL_0052: ldc.i4.1
			IL_0053: ldarg.1
			IL_0054: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0059: stelem.ref
			IL_005a: dup
			IL_005b: ldc.i4.2
			IL_005c: ldstr " probably needs a StaticConstructorOnStartup attribute, because it has a field "
			IL_0061: stelem.ref
			IL_0062: dup
			IL_0063: ldc.i4.3
			IL_0064: ldloc.0
			IL_0065: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_006a: stelem.ref
			IL_006b: dup
			IL_006c: ldc.i4.4
			IL_006d: ldstr " of type "
			IL_0072: stelem.ref
			IL_0073: dup
			IL_0074: ldc.i4.5
			IL_0075: ldloc.0
			IL_0076: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.FieldInfo::get_FieldType()
			IL_007b: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_0080: stelem.ref
			IL_0081: dup
			IL_0082: ldc.i4.6
			IL_0083: ldstr ". All assets must be loaded in the main thread."
			IL_0088: stelem.ref
			IL_0089: call string [System.Runtime]System.String::Concat(string[])
			IL_008e: call void Verse.Log::Warning(string)

			IL_0093: ret
		} // end of method '<>c__DisplayClass2_0'::'<ReportProbablyMissingAttributes>b__0'

	} // end of class <>c__DisplayClass2_0


	// Fields
	.field public static bool coreStaticAssetsLoaded

	// Methods
	.method public hidebysig static 
		void CallAll () cil managed noinlining 
	{
		// Method begins at RVA 0x3211c
		// Header size: 12
		// Code size: 130 (0x82)
		.maxstack 5
		.locals init (
			[0] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>,
			[1] class [System.Runtime]System.Type,
			[2] class [System.Runtime]System.Exception
		)

		IL_0000: ldstr "StaticConstructorOnStartupUtility.CallAll()"
		IL_0005: call void Verse.DeepProfiler::Start(string)
		IL_000a: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::AllTypesWithAttribute<class Verse.StaticConstructorOnStartup>()
		IL_000f: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>::GetEnumerator()
		IL_0014: stloc.0
		.try
		{
			IL_0015: br.s IL_005d
			// loop start (head: IL_005d)
				IL_0017: ldloca.s 0
				IL_0019: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>::get_Current()
				IL_001e: stloc.1
				.try
				{
					IL_001f: ldloc.1
					IL_0020: callvirt instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
					IL_0025: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::RunClassConstructor(valuetype [System.Runtime]System.RuntimeTypeHandle)
					IL_002a: leave.s IL_005d
				} // end .try
				catch [System.Runtime]System.Exception
				{
					IL_002c: stloc.2
					IL_002d: ldstr "Error in static constructor of "
					IL_0032: ldloc.1
					IL_0033: dup
					IL_0034: brtrue.s IL_003a

					IL_0036: pop
					IL_0037: ldnull
					IL_0038: br.s IL_003f

					IL_003a: callvirt instance string [System.Runtime]System.Object::ToString()

					IL_003f: ldstr ": "
					IL_0044: ldloc.2
					IL_0045: dup
					IL_0046: brtrue.s IL_004c

					IL_0048: pop
					IL_0049: ldnull
					IL_004a: br.s IL_0051

					IL_004c: callvirt instance string [System.Runtime]System.Object::ToString()

					IL_0051: call string [System.Runtime]System.String::Concat(string, string, string, string)
					IL_0056: call void Verse.Log::Error(string)
					IL_005b: leave.s IL_005d
				} // end handler

				IL_005d: ldloca.s 0
				IL_005f: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>::MoveNext()
				IL_0064: brtrue.s IL_0017
			// end loop

			IL_0066: leave.s IL_0076
		} // end .try
		finally
		{
			IL_0068: ldloca.s 0
			IL_006a: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>
			IL_0070: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0075: endfinally
		} // end handler

		IL_0076: call void Verse.DeepProfiler::End()
		IL_007b: ldc.i4.1
		IL_007c: stsfld bool Verse.StaticConstructorOnStartupUtility::coreStaticAssetsLoaded
		IL_0081: ret
	} // end of method StaticConstructorOnStartupUtility::CallAll

	.method public hidebysig static 
		void ReportProbablyMissingAttributes () cil managed noinlining 
	{
		// Method begins at RVA 0x321c8
		// Header size: 12
		// Code size: 38 (0x26)
		.maxstack 3
		.locals init (
			[0] class Verse.StaticConstructorOnStartupUtility/'<>c__DisplayClass2_0'
		)

		IL_0000: newobj instance void Verse.StaticConstructorOnStartupUtility/'<>c__DisplayClass2_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldc.i4.s 56
		IL_0009: stfld valuetype [System.Runtime]System.Reflection.BindingFlags Verse.StaticConstructorOnStartupUtility/'<>c__DisplayClass2_0'::bindingFlags
		IL_000e: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::get_AllTypes()
		IL_0013: ldloc.0
		IL_0014: ldftn instance void Verse.StaticConstructorOnStartupUtility/'<>c__DisplayClass2_0'::'<ReportProbablyMissingAttributes>b__0'(class [System.Runtime]System.Type)
		IL_001a: newobj instance void class [System.Runtime]System.Action`1<class [System.Runtime]System.Type>::.ctor(object, native int)
		IL_001f: call valuetype [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelLoopResult [System.Threading.Tasks.Parallel]System.Threading.Tasks.Parallel::ForEach<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Action`1<!!0>)
		IL_0024: pop
		IL_0025: ret
	} // end of method StaticConstructorOnStartupUtility::ReportProbablyMissingAttributes

} // end of class Verse.StaticConstructorOnStartupUtility
