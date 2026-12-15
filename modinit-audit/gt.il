// IL code: Assembly-CSharp
.class public auto ansi abstract sealed beforefieldinit Verse.GenTypes
	extends [System.Runtime]System.Object
{
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
		01 00 00 00
	)
	// Nested Types
	.class nested public sequential ansi sealed beforefieldinit TypeCacheKey
		extends [System.Runtime]System.ValueType
		implements class [System.Runtime]System.IEquatable`1<valuetype Verse.GenTypes/TypeCacheKey>
	{
		// Fields
		.field public string typeName
		.field public string namespaceIfAmbiguous

		// Methods
		.method public hidebysig virtual 
			instance int32 GetHashCode () cil managed noinlining 
		{
			// Method begins at RVA 0x28a68
			// Header size: 1
			// Code size: 53 (0x35)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string Verse.GenTypes/TypeCacheKey::namespaceIfAmbiguous
			IL_0006: brtrue.s IL_0014

			IL_0008: ldarg.0
			IL_0009: ldfld string Verse.GenTypes/TypeCacheKey::typeName
			IL_000e: callvirt instance int32 [System.Runtime]System.Object::GetHashCode()
			IL_0013: ret

			IL_0014: ldc.i4.s 17
			IL_0016: ldc.i4.s 31
			IL_0018: mul
			IL_0019: ldarg.0
			IL_001a: ldfld string Verse.GenTypes/TypeCacheKey::typeName
			IL_001f: callvirt instance int32 [System.Runtime]System.Object::GetHashCode()
			IL_0024: add
			IL_0025: ldc.i4.s 31
			IL_0027: mul
			IL_0028: ldarg.0
			IL_0029: ldfld string Verse.GenTypes/TypeCacheKey::namespaceIfAmbiguous
			IL_002e: callvirt instance int32 [System.Runtime]System.Object::GetHashCode()
			IL_0033: add
			IL_0034: ret
		} // end of method TypeCacheKey::GetHashCode

		.method public final hidebysig newslot virtual 
			instance bool Equals (
				valuetype Verse.GenTypes/TypeCacheKey other
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28a9e
			// Header size: 1
			// Code size: 39 (0x27)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string Verse.GenTypes/TypeCacheKey::typeName
			IL_0006: ldarg.1
			IL_0007: ldfld string Verse.GenTypes/TypeCacheKey::typeName
			IL_000c: call bool [System.Runtime]System.String::Equals(string, string)
			IL_0011: brfalse.s IL_0025

			IL_0013: ldarg.0
			IL_0014: ldfld string Verse.GenTypes/TypeCacheKey::namespaceIfAmbiguous
			IL_0019: ldarg.1
			IL_001a: ldfld string Verse.GenTypes/TypeCacheKey::namespaceIfAmbiguous
			IL_001f: call bool [System.Runtime]System.String::Equals(string, string)
			IL_0024: ret

			IL_0025: ldc.i4.0
			IL_0026: ret
		} // end of method TypeCacheKey::Equals

		.method public hidebysig virtual 
			instance bool Equals (
				object obj
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28ac6
			// Header size: 1
			// Code size: 23 (0x17)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: isinst Verse.GenTypes/TypeCacheKey
			IL_0006: brfalse.s IL_0015

			IL_0008: ldarg.0
			IL_0009: ldarg.1
			IL_000a: unbox.any Verse.GenTypes/TypeCacheKey
			IL_000f: call instance bool Verse.GenTypes/TypeCacheKey::Equals(valuetype Verse.GenTypes/TypeCacheKey)
			IL_0014: ret

			IL_0015: ldc.i4.0
			IL_0016: ret
		} // end of method TypeCacheKey::Equals

		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				string typeName,
				[opt] string namespaceIfAmbigous
			) cil managed noinlining 
		{
			.param [2] = nullref
			// Method begins at RVA 0x28ade
			// Header size: 1
			// Code size: 15 (0xf)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: stfld string Verse.GenTypes/TypeCacheKey::typeName
			IL_0007: ldarg.0
			IL_0008: ldarg.2
			IL_0009: stfld string Verse.GenTypes/TypeCacheKey::namespaceIfAmbiguous
			IL_000e: ret
		} // end of method TypeCacheKey::.ctor

	} // end of class TypeCacheKey

	.class nested public auto ansi sealed serializable beforefieldinit '<>c'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public static initonly class Verse.GenTypes/'<>c' '<>9'
		.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> '<>9__6_0'
		.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> '<>9__18_0'

		// Methods
		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0x28aee
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void Verse.GenTypes/'<>c'::.ctor()
			IL_0005: stsfld class Verse.GenTypes/'<>c' Verse.GenTypes/'<>c'::'<>9'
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
			instance bool '<get_AllTypes>b__6_0' (
				class [System.Runtime]System.Type x
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28afa
			// Header size: 1
			// Code size: 24 (0x18)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldnull
			IL_0002: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0007: brfalse.s IL_0016

			IL_0009: ldarg.1
			IL_000a: callvirt instance class [System.Runtime]System.Reflection.ConstructorInfo [System.Runtime]System.Type::get_TypeInitializer()
			IL_000f: ldnull
			IL_0010: call bool [System.Runtime]System.Reflection.ConstructorInfo::op_Inequality(class [System.Runtime]System.Reflection.ConstructorInfo, class [System.Runtime]System.Reflection.ConstructorInfo)
			IL_0015: ret

			IL_0016: ldc.i4.0
			IL_0017: ret
		} // end of method '<>c'::'<get_AllTypes>b__6_0'

		.method public hidebysig 
			instance bool '<AllLeafSubclasses>b__18_0' (
				class [System.Runtime]System.Type 'type'
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28b13
			// Header size: 1
			// Code size: 15 (0xf)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::AllSubclasses(class [System.Runtime]System.Type)
			IL_0006: call bool Verse.GenCollection::Any<class [System.Runtime]System.Type>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
			IL_000b: ldc.i4.0
			IL_000c: ceq
			IL_000e: ret
		} // end of method '<>c'::'<AllLeafSubclasses>b__18_0'

	} // end of class <>c

	.class nested public auto ansi sealed serializable beforefieldinit '<>c__8`1'<([System.Runtime]System.Attribute) TAttr>
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public static initonly class Verse.GenTypes/'<>c__8`1'<!TAttr> '<>9'
		.field public static class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> '<>9__8_0'

		// Methods
		.method public hidebysig specialname rtspecialname static 
			void .cctor () cil managed noinlining 
		{
			// Method begins at RVA 0x28b23
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void class Verse.GenTypes/'<>c__8`1'<!TAttr>::.ctor()
			IL_0005: stsfld class Verse.GenTypes/'<>c__8`1'<!0> class Verse.GenTypes/'<>c__8`1'<!TAttr>::'<>9'
			IL_000a: ret
		} // end of method '<>c__8`1'::.cctor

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
		} // end of method '<>c__8`1'::.ctor

		.method public hidebysig 
			instance bool '<AllTypesWithAttribute>b__8_0' (
				class [System.Runtime]System.Type x
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28b2f
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: call bool Verse.GenAttribute::HasAttribute<!TAttr>(class [System.Runtime]System.Reflection.MemberInfo)
			IL_0006: ret
		} // end of method '<>c__8`1'::'<AllTypesWithAttribute>b__8_0'

	} // end of class <>c__8`1

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass10_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Runtime]System.Type baseType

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
		} // end of method '<>c__DisplayClass10_0'::.ctor

		.method public hidebysig 
			instance bool '<AllSubclasses>b__0' (
				class [System.Runtime]System.Type x
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28b37
			// Header size: 1
			// Code size: 13 (0xd)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldarg.0
			IL_0002: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass10_0'::baseType
			IL_0007: callvirt instance bool [System.Runtime]System.Type::IsSubclassOf(class [System.Runtime]System.Type)
			IL_000c: ret
		} // end of method '<>c__DisplayClass10_0'::'<AllSubclasses>b__0'

	} // end of class <>c__DisplayClass10_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass14_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Runtime]System.Type baseType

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
			instance bool '<AllSubclassesNonAbstract>b__0' (
				class [System.Runtime]System.Type x
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28b45
			// Header size: 1
			// Code size: 26 (0x1a)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldarg.0
			IL_0002: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass14_0'::baseType
			IL_0007: callvirt instance bool [System.Runtime]System.Type::IsSubclassOf(class [System.Runtime]System.Type)
			IL_000c: brfalse.s IL_0018

			IL_000e: ldarg.1
			IL_000f: callvirt instance bool [System.Runtime]System.Type::get_IsAbstract()
			IL_0014: ldc.i4.0
			IL_0015: ceq
			IL_0017: ret

			IL_0018: ldc.i4.0
			IL_0019: ret
		} // end of method '<>c__DisplayClass14_0'::'<AllSubclassesNonAbstract>b__0'

	} // end of class <>c__DisplayClass14_0

	.class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass16_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Runtime]System.Type baseType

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
		} // end of method '<>c__DisplayClass16_0'::.ctor

		.method public hidebysig 
			instance bool '<AllAssignableOfNonAbstract>b__0' (
				class [System.Runtime]System.Type x
			) cil managed noinlining 
		{
			// Method begins at RVA 0x28b60
			// Header size: 1
			// Code size: 26 (0x1a)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass16_0'::baseType
			IL_0006: ldarg.1
			IL_0007: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
			IL_000c: brfalse.s IL_0018

			IL_000e: ldarg.1
			IL_000f: callvirt instance bool [System.Runtime]System.Type::get_IsAbstract()
			IL_0014: ldc.i4.0
			IL_0015: ceq
			IL_0017: ret

			IL_0018: ldc.i4.0
			IL_0019: ret
		} // end of method '<>c__DisplayClass16_0'::'<AllAssignableOfNonAbstract>b__0'

	} // end of class <>c__DisplayClass16_0

	.class nested public auto ansi sealed beforefieldinit '<InstantiableDescendantsAndSelf>d__19'
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Type>,
		           [System.Runtime]System.Collections.IEnumerable,
		           class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Type>,
		           [System.Runtime]System.Collections.IEnumerator,
		           [System.Runtime]System.IDisposable
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public int32 '<>1__state'
		.field public class [System.Runtime]System.Type '<>2__current'
		.field public int32 '<>l__initialThreadId'
		.field public class [System.Runtime]System.Type baseType
		.field public class [System.Runtime]System.Type '<>3__baseType'
		.field public valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type> '<>7__wrap1'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				int32 '<>1__state'
			) cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x28b7b
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
			IL_000d: ldarg.0
			IL_000e: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0013: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>l__initialThreadId'
			IL_0018: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::.ctor

		.method private final hidebysig newslot virtual 
			instance void System.IDisposable.Dispose () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.IDisposable::Dispose()
			// Method begins at RVA 0x28b98
			// Header size: 12
			// Code size: 47 (0x2f)
			.maxstack 2
			.locals init (
				[0] int32
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
			IL_0006: stloc.0
			IL_0007: ldloc.0
			IL_0008: ldc.i4.s -3
			IL_000a: beq.s IL_0010

			IL_000c: ldloc.0
			IL_000d: ldc.i4.2
			IL_000e: bne.un.s IL_001a

			IL_0010: nop
			.try
			{
				IL_0011: leave.s IL_001a
			} // end .try
			finally
			{
				IL_0013: ldarg.0
				IL_0014: call instance void Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>m__Finally1'()
				IL_0019: endfinally
			} // end handler

			IL_001a: ldarg.0
			IL_001b: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type> Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>7__wrap1'
			IL_0020: initobj valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>
			IL_0026: ldarg.0
			IL_0027: ldc.i4.s -2
			IL_0029: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
			IL_002e: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::System.IDisposable.Dispose

		.method private final hidebysig newslot virtual 
			instance bool MoveNext () cil managed noinlining 
		{
			.override method instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
			// Method begins at RVA 0x28be4
			// Header size: 12
			// Code size: 204 (0xcc)
			.maxstack 2
			.locals init (
				[0] bool,
				[1] int32,
				[2] class [System.Runtime]System.Type
			)

			.try
			{
				IL_0000: ldarg.0
				IL_0001: ldfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
				IL_0006: stloc.1
				IL_0007: ldloc.1
				IL_0008: switch (IL_0020, IL_004b, IL_0098)

				IL_0019: ldc.i4.0
				IL_001a: stloc.0
				IL_001b: leave IL_00ca

				IL_0020: ldarg.0
				IL_0021: ldc.i4.m1
				IL_0022: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
				IL_0027: ldarg.0
				IL_0028: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::baseType
				IL_002d: callvirt instance bool [System.Runtime]System.Type::get_IsAbstract()
				IL_0032: brtrue.s IL_0052

				IL_0034: ldarg.0
				IL_0035: ldarg.0
				IL_0036: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::baseType
				IL_003b: stfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>2__current'
				IL_0040: ldarg.0
				IL_0041: ldc.i4.1
				IL_0042: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
				IL_0047: ldc.i4.1
				IL_0048: stloc.0
				IL_0049: leave.s IL_00ca

				IL_004b: ldarg.0
				IL_004c: ldc.i4.m1
				IL_004d: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'

				IL_0052: ldarg.0
				IL_0053: ldarg.0
				IL_0054: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::baseType
				IL_0059: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::AllSubclasses(class [System.Runtime]System.Type)
				IL_005e: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>::GetEnumerator()
				IL_0063: stfld valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type> Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>7__wrap1'
				IL_0068: ldarg.0
				IL_0069: ldc.i4.s -3
				IL_006b: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
				IL_0070: br.s IL_00a0

				IL_0072: ldarg.0
				IL_0073: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type> Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>7__wrap1'
				IL_0078: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>::get_Current()
				IL_007d: stloc.2
				IL_007e: ldloc.2
				IL_007f: callvirt instance bool [System.Runtime]System.Type::get_IsAbstract()
				IL_0084: brtrue.s IL_00a0

				IL_0086: ldarg.0
				IL_0087: ldloc.2
				IL_0088: stfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>2__current'
				IL_008d: ldarg.0
				IL_008e: ldc.i4.2
				IL_008f: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
				IL_0094: ldc.i4.1
				IL_0095: stloc.0
				IL_0096: leave.s IL_00ca

				IL_0098: ldarg.0
				IL_0099: ldc.i4.s -3
				IL_009b: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'

				IL_00a0: ldarg.0
				IL_00a1: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type> Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>7__wrap1'
				IL_00a6: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>::MoveNext()
				IL_00ab: brtrue.s IL_0072

				IL_00ad: ldarg.0
				IL_00ae: call instance void Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>m__Finally1'()
				IL_00b3: ldarg.0
				IL_00b4: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type> Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>7__wrap1'
				IL_00b9: initobj valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>
				IL_00bf: ldc.i4.0
				IL_00c0: stloc.0
				IL_00c1: leave.s IL_00ca
			} // end .try
			fault
			{
				IL_00c3: ldarg.0
				IL_00c4: call instance void Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::System.IDisposable.Dispose()
				IL_00c9: endfinally
			} // end handler

			IL_00ca: ldloc.0
			IL_00cb: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::MoveNext

		.method public hidebysig 
			instance void '<>m__Finally1' () cil managed noinlining 
		{
			// Method begins at RVA 0x28ccc
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldc.i4.m1
			IL_0002: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
			IL_0007: ldarg.0
			IL_0008: ldflda valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type> Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>7__wrap1'
			IL_000d: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>
			IL_0013: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_0018: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::'<>m__Finally1'

		.method private final hidebysig specialname newslot virtual 
			instance class [System.Runtime]System.Type 'System.Collections.Generic.IEnumerator<System.Type>.get_Current' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Type>::get_Current()
			// Method begins at RVA 0x28ce6
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>2__current'
			IL_0006: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::'System.Collections.Generic.IEnumerator<System.Type>.get_Current'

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
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::System.Collections.IEnumerator.Reset

		.method private final hidebysig specialname newslot virtual 
			instance object System.Collections.IEnumerator.get_Current () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
			// Method begins at RVA 0x28ce6
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>2__current'
			IL_0006: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::System.Collections.IEnumerator.get_Current

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Type> 'System.Collections.Generic.IEnumerable<System.Type>.GetEnumerator' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Type>::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0x28cf0
			// Header size: 12
			// Code size: 55 (0x37)
			.maxstack 2
			.locals init (
				[0] class Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
			IL_0006: ldc.i4.s -2
			IL_0008: bne.un.s IL_0022

			IL_000a: ldarg.0
			IL_000b: ldfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>l__initialThreadId'
			IL_0010: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0015: bne.un.s IL_0022

			IL_0017: ldarg.0
			IL_0018: ldc.i4.0
			IL_0019: stfld int32 Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>1__state'
			IL_001e: ldarg.0
			IL_001f: stloc.0
			IL_0020: br.s IL_0029

			IL_0022: ldc.i4.0
			IL_0023: newobj instance void Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::.ctor(int32)
			IL_0028: stloc.0

			IL_0029: ldloc.0
			IL_002a: ldarg.0
			IL_002b: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>3__baseType'
			IL_0030: stfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::baseType
			IL_0035: ldloc.0
			IL_0036: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::'System.Collections.Generic.IEnumerable<System.Type>.GetEnumerator'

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
			// Method begins at RVA 0x28d33
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Type> Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'System.Collections.Generic.IEnumerable<System.Type>.GetEnumerator'()
			IL_0006: ret
		} // end of method '<InstantiableDescendantsAndSelf>d__19'::System.Collections.IEnumerable.GetEnumerator

		// Properties
		.property instance class [System.Runtime]System.Type 'System.Collections.Generic.IEnumerator<System.Type>.Current'()
		{
			.get instance class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'System.Collections.Generic.IEnumerator<System.Type>.get_Current'()
		}
		.property instance object System.Collections.IEnumerator.Current()
		{
			.get instance object Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::System.Collections.IEnumerator.get_Current()
		}

	} // end of class <InstantiableDescendantsAndSelf>d__19

	.class nested public auto ansi sealed beforefieldinit '<get_AllActiveAssemblies>d__2'
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly>,
		           [System.Runtime]System.Collections.IEnumerable,
		           class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly>,
		           [System.Runtime]System.Collections.IEnumerator,
		           [System.Runtime]System.IDisposable
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public int32 '<>1__state'
		.field public class [System.Runtime]System.Reflection.Assembly '<>2__current'
		.field public int32 '<>l__initialThreadId'
		.field public class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> '<>7__wrap1'
		.field public class Verse.ModContentPack '<mod>5__3'
		.field public int32 '<i>5__4'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				int32 '<>1__state'
			) cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x28d3b
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
			IL_000d: ldarg.0
			IL_000e: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0013: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>l__initialThreadId'
			IL_0018: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::.ctor

		.method private final hidebysig newslot virtual 
			instance void System.IDisposable.Dispose () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.IDisposable::Dispose()
			// Method begins at RVA 0x28d58
			// Header size: 12
			// Code size: 49 (0x31)
			.maxstack 2
			.locals init (
				[0] int32
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
			IL_0006: stloc.0
			IL_0007: ldloc.0
			IL_0008: ldc.i4.s -3
			IL_000a: beq.s IL_0010

			IL_000c: ldloc.0
			IL_000d: ldc.i4.2
			IL_000e: bne.un.s IL_001a

			IL_0010: nop
			.try
			{
				IL_0011: leave.s IL_001a
			} // end .try
			finally
			{
				IL_0013: ldarg.0
				IL_0014: call instance void Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>m__Finally1'()
				IL_0019: endfinally
			} // end handler

			IL_001a: ldarg.0
			IL_001b: ldnull
			IL_001c: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>7__wrap1'
			IL_0021: ldarg.0
			IL_0022: ldnull
			IL_0023: stfld class Verse.ModContentPack Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<mod>5__3'
			IL_0028: ldarg.0
			IL_0029: ldc.i4.s -2
			IL_002b: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
			IL_0030: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::System.IDisposable.Dispose

		.method private final hidebysig newslot virtual 
			instance bool MoveNext () cil managed noinlining 
		{
			.override method instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
			// Method begins at RVA 0x28da8
			// Header size: 12
			// Code size: 272 (0x110)
			.maxstack 3
			.locals init (
				[0] bool,
				[1] int32,
				[2] int32
			)

			.try
			{
				IL_0000: ldarg.0
				IL_0001: ldfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
				IL_0006: stloc.1
				IL_0007: ldloc.1
				IL_0008: switch (IL_0020, IL_0040, IL_00aa)

				IL_0019: ldc.i4.0
				IL_001a: stloc.0
				IL_001b: leave IL_010e

				IL_0020: ldarg.0
				IL_0021: ldc.i4.m1
				IL_0022: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
				IL_0027: ldarg.0
				IL_0028: call class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Reflection.Assembly::GetExecutingAssembly()
				IL_002d: stfld class [System.Runtime]System.Reflection.Assembly Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>2__current'
				IL_0032: ldarg.0
				IL_0033: ldc.i4.1
				IL_0034: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
				IL_0039: ldc.i4.1
				IL_003a: stloc.0
				IL_003b: leave IL_010e

				IL_0040: ldarg.0
				IL_0041: ldc.i4.m1
				IL_0042: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
				IL_0047: ldarg.0
				IL_0048: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModContentPack> Verse.LoadedModManager::get_RunningMods()
				IL_004d: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class Verse.ModContentPack>::GetEnumerator()
				IL_0052: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>7__wrap1'
				IL_0057: ldarg.0
				IL_0058: ldc.i4.s -3
				IL_005a: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
				IL_005f: br IL_00e6

				IL_0064: ldarg.0
				IL_0065: ldarg.0
				IL_0066: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>7__wrap1'
				IL_006b: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack>::get_Current()
				IL_0070: stfld class Verse.ModContentPack Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<mod>5__3'
				IL_0075: ldarg.0
				IL_0076: ldc.i4.0
				IL_0077: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<i>5__4'
				IL_007c: br.s IL_00c2

				IL_007e: ldarg.0
				IL_007f: ldarg.0
				IL_0080: ldfld class Verse.ModContentPack Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<mod>5__3'
				IL_0085: ldfld class Verse.ModAssemblyHandler Verse.ModContentPack::assemblies
				IL_008a: ldfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly> Verse.ModAssemblyHandler::loadedAssemblies
				IL_008f: ldarg.0
				IL_0090: ldfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<i>5__4'
				IL_0095: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly>::get_Item(int32)
				IL_009a: stfld class [System.Runtime]System.Reflection.Assembly Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>2__current'
				IL_009f: ldarg.0
				IL_00a0: ldc.i4.2
				IL_00a1: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
				IL_00a6: ldc.i4.1
				IL_00a7: stloc.0
				IL_00a8: leave.s IL_010e

				IL_00aa: ldarg.0
				IL_00ab: ldc.i4.s -3
				IL_00ad: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
				IL_00b2: ldarg.0
				IL_00b3: ldfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<i>5__4'
				IL_00b8: stloc.2
				IL_00b9: ldarg.0
				IL_00ba: ldloc.2
				IL_00bb: ldc.i4.1
				IL_00bc: add
				IL_00bd: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<i>5__4'

				IL_00c2: ldarg.0
				IL_00c3: ldfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<i>5__4'
				IL_00c8: ldarg.0
				IL_00c9: ldfld class Verse.ModContentPack Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<mod>5__3'
				IL_00ce: ldfld class Verse.ModAssemblyHandler Verse.ModContentPack::assemblies
				IL_00d3: ldfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly> Verse.ModAssemblyHandler::loadedAssemblies
				IL_00d8: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly>::get_Count()
				IL_00dd: blt.s IL_007e

				IL_00df: ldarg.0
				IL_00e0: ldnull
				IL_00e1: stfld class Verse.ModContentPack Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<mod>5__3'

				IL_00e6: ldarg.0
				IL_00e7: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>7__wrap1'
				IL_00ec: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_00f1: brtrue IL_0064

				IL_00f6: ldarg.0
				IL_00f7: call instance void Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>m__Finally1'()
				IL_00fc: ldarg.0
				IL_00fd: ldnull
				IL_00fe: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>7__wrap1'
				IL_0103: ldc.i4.0
				IL_0104: stloc.0
				IL_0105: leave.s IL_010e
			} // end .try
			fault
			{
				IL_0107: ldarg.0
				IL_0108: call instance void Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::System.IDisposable.Dispose()
				IL_010d: endfinally
			} // end handler

			IL_010e: ldloc.0
			IL_010f: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::MoveNext

		.method public hidebysig 
			instance void '<>m__Finally1' () cil managed noinlining 
		{
			// Method begins at RVA 0x28ee0
			// Header size: 1
			// Code size: 27 (0x1b)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldc.i4.m1
			IL_0002: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
			IL_0007: ldarg.0
			IL_0008: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>7__wrap1'
			IL_000d: brfalse.s IL_001a

			IL_000f: ldarg.0
			IL_0010: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class Verse.ModContentPack> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>7__wrap1'
			IL_0015: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_001a: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::'<>m__Finally1'

		.method private final hidebysig specialname newslot virtual 
			instance class [System.Runtime]System.Reflection.Assembly 'System.Collections.Generic.IEnumerator<System.Reflection.Assembly>.get_Current' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly>::get_Current()
			// Method begins at RVA 0x28efc
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Runtime]System.Reflection.Assembly Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>2__current'
			IL_0006: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::'System.Collections.Generic.IEnumerator<System.Reflection.Assembly>.get_Current'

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
		} // end of method '<get_AllActiveAssemblies>d__2'::System.Collections.IEnumerator.Reset

		.method private final hidebysig specialname newslot virtual 
			instance object System.Collections.IEnumerator.get_Current () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
			// Method begins at RVA 0x28efc
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class [System.Runtime]System.Reflection.Assembly Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>2__current'
			IL_0006: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::System.Collections.IEnumerator.get_Current

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly> 'System.Collections.Generic.IEnumerable<System.Reflection.Assembly>.GetEnumerator' () cil managed noinlining 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly>::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0x28f04
			// Header size: 12
			// Code size: 43 (0x2b)
			.maxstack 2
			.locals init (
				[0] class Verse.GenTypes/'<get_AllActiveAssemblies>d__2'
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
			IL_0006: ldc.i4.s -2
			IL_0008: bne.un.s IL_0022

			IL_000a: ldarg.0
			IL_000b: ldfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>l__initialThreadId'
			IL_0010: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0015: bne.un.s IL_0022

			IL_0017: ldarg.0
			IL_0018: ldc.i4.0
			IL_0019: stfld int32 Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'<>1__state'
			IL_001e: ldarg.0
			IL_001f: stloc.0
			IL_0020: br.s IL_0029

			IL_0022: ldc.i4.0
			IL_0023: newobj instance void Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::.ctor(int32)
			IL_0028: stloc.0

			IL_0029: ldloc.0
			IL_002a: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::'System.Collections.Generic.IEnumerable<System.Reflection.Assembly>.GetEnumerator'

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
			// Method begins at RVA 0x28f3b
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly> Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'System.Collections.Generic.IEnumerable<System.Reflection.Assembly>.GetEnumerator'()
			IL_0006: ret
		} // end of method '<get_AllActiveAssemblies>d__2'::System.Collections.IEnumerable.GetEnumerator

		// Properties
		.property instance class [System.Runtime]System.Reflection.Assembly 'System.Collections.Generic.IEnumerator<System.Reflection.Assembly>.Current'()
		{
			.get instance class [System.Runtime]System.Reflection.Assembly Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::'System.Collections.Generic.IEnumerator<System.Reflection.Assembly>.get_Current'()
		}
		.property instance object System.Collections.IEnumerator.Current()
		{
			.get instance object Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::System.Collections.IEnumerator.get_Current()
		}

	} // end of class <get_AllActiveAssemblies>d__2


	// Fields
	.field public static initonly class [System.Collections]System.Collections.Generic.HashSet`1<string> IgnoredNamespaceNames
	.field public static class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> allTypesCached
	.field public static class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type> tmpAllTypesHashSet
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> cachedTypesWithAttribute
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> cachedSubclasses
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> cachedSubclassesNonAbstract
	.field public static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> cachedAssignableNonAbstract
	.field public static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type> typesInIgnoredNamespacesByName
	.field public static bool initializedTypesInIgnoredNamespaces
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<valuetype Verse.GenTypes/TypeCacheKey, class [System.Runtime]System.Type> typeCache
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> hasFlagsAttributeCache
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> isListCache
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> isDictionaryCache
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> isSlateRefCache
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> isListHashSetOrDictionaryCached
	.field public static class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> isDefCache
	.field public static object isDefCacheLock
	.field public static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> isSealedCache

	// Methods
	.method public hidebysig specialname static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly> get_AllActiveAssemblies () cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = (
			01 00 2c 56 65 72 73 65 2e 47 65 6e 54 79 70 65
			73 2b 3c 67 65 74 5f 41 6c 6c 41 63 74 69 76 65
			41 73 73 65 6d 62 6c 69 65 73 3e 64 5f 5f 32 00 00
		)
		// Method begins at RVA 0x278fb
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldc.i4.s -2
		IL_0002: newobj instance void Verse.GenTypes/'<get_AllActiveAssemblies>d__2'::.ctor(int32)
		IL_0007: ret
	} // end of method GenTypes::get_AllActiveAssemblies

	.method public hidebysig specialname static 
		class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> get_AllTypes () cil managed noinlining 
	{
		// Method begins at RVA 0x27904
		// Header size: 12
		// Code size: 302 (0x12e)
		.maxstack 5
		.locals init (
			[0] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly>,
			[1] class [System.Runtime]System.Reflection.Assembly,
			[2] class [System.Runtime]System.Type[],
			[3] class [System.Runtime]System.Reflection.ReflectionTypeLoadException,
			[4] class [System.Runtime]System.Type[],
			[5] class [System.Runtime]System.Exception,
			[6] int32
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::allTypesCached
		IL_0005: brtrue IL_0128

		IL_000a: newobj instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>::.ctor()
		IL_000f: stsfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::allTypesCached
		IL_0014: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type> Verse.GenTypes::tmpAllTypesHashSet
		IL_0019: callvirt instance void class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type>::Clear()
		IL_001e: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly> Verse.GenTypes::get_AllActiveAssemblies()
		IL_0023: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly>::GetEnumerator()
		IL_0028: stloc.0
		.try
		{
			IL_0029: br IL_0107
			// loop start (head: IL_0107)
				IL_002e: ldloc.0
				IL_002f: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly>::get_Current()
				IL_0034: stloc.1
				IL_0035: ldnull
				IL_0036: stloc.2
				.try
				{
					IL_0037: ldloc.1
					IL_0038: callvirt instance class [System.Runtime]System.Type[] [System.Runtime]System.Reflection.Assembly::GetTypes()
					IL_003d: stloc.2
					IL_003e: leave IL_00c8
				} // end .try
				catch [System.Runtime]System.Reflection.ReflectionTypeLoadException
				{
					IL_0043: stloc.3
					IL_0044: ldstr "Exception getting types in assembly "
					IL_0049: ldloc.1
					IL_004a: callvirt instance string [System.Runtime]System.Object::ToString()
					IL_004f: ldstr ". Some types may not work correctly. Exception: "
					IL_0054: ldloc.3
					IL_0055: dup
					IL_0056: brtrue.s IL_005c

					IL_0058: pop
					IL_0059: ldnull
					IL_005a: br.s IL_0061

					IL_005c: callvirt instance string [System.Runtime]System.Object::ToString()

					IL_0061: call string [System.Runtime]System.String::Concat(string, string, string, string)
					IL_0066: call void Verse.Log::Error(string)
					.try
					{
						IL_006b: ldloc.3
						IL_006c: callvirt instance class [System.Runtime]System.Type[] [System.Runtime]System.Reflection.ReflectionTypeLoadException::get_Types()
						IL_0071: stloc.s 4
						IL_0073: ldloc.s 4
						IL_0075: brfalse.s IL_00a3

						IL_0077: ldloc.s 4
						IL_0079: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> Verse.GenTypes/'<>c'::'<>9__6_0'
						IL_007e: dup
						IL_007f: brtrue.s IL_0098

						IL_0081: pop
						IL_0082: ldsfld class Verse.GenTypes/'<>c' Verse.GenTypes/'<>c'::'<>9'
						IL_0087: ldftn instance bool Verse.GenTypes/'<>c'::'<get_AllTypes>b__6_0'(class [System.Runtime]System.Type)
						IL_008d: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool>::.ctor(object, native int)
						IL_0092: dup
						IL_0093: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> Verse.GenTypes/'<>c'::'<>9__6_0'

						IL_0098: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
						IL_009d: call !!0[] [System.Linq]System.Linq.Enumerable::ToArray<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
						IL_00a2: stloc.2

						IL_00a3: leave.s IL_00c6
					} // end .try
					catch [System.Runtime]System.Exception
					{
						IL_00a5: stloc.s 5
						IL_00a7: ldstr "Could not resolve assembly types fallback. Exception: "
						IL_00ac: ldloc.s 5
						IL_00ae: dup
						IL_00af: brtrue.s IL_00b5

						IL_00b1: pop
						IL_00b2: ldnull
						IL_00b3: br.s IL_00ba

						IL_00b5: callvirt instance string [System.Runtime]System.Object::ToString()

						IL_00ba: call string [System.Runtime]System.String::Concat(string, string)
						IL_00bf: call void Verse.Log::Error(string)
						IL_00c4: leave.s IL_00c6
					} // end handler

					IL_00c6: leave.s IL_00c8
				} // end handler

				IL_00c8: ldloc.2
				IL_00c9: brfalse.s IL_0107

				IL_00cb: ldc.i4.0
				IL_00cc: stloc.s 6
				IL_00ce: br.s IL_0100
				// loop start (head: IL_0100)
					IL_00d0: ldloc.2
					IL_00d1: ldloc.s 6
					IL_00d3: ldelem.ref
					IL_00d4: ldnull
					IL_00d5: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
					IL_00da: brfalse.s IL_00fa

					IL_00dc: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type> Verse.GenTypes::tmpAllTypesHashSet
					IL_00e1: ldloc.2
					IL_00e2: ldloc.s 6
					IL_00e4: ldelem.ref
					IL_00e5: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type>::Add(!0)
					IL_00ea: brfalse.s IL_00fa

					IL_00ec: ldsfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::allTypesCached
					IL_00f1: ldloc.2
					IL_00f2: ldloc.s 6
					IL_00f4: ldelem.ref
					IL_00f5: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>::Add(!0)

					IL_00fa: ldloc.s 6
					IL_00fc: ldc.i4.1
					IL_00fd: add
					IL_00fe: stloc.s 6

					IL_0100: ldloc.s 6
					IL_0102: ldloc.2
					IL_0103: ldlen
					IL_0104: conv.i4
					IL_0105: blt.s IL_00d0
				// end loop

				IL_0107: ldloc.0
				IL_0108: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_010d: brtrue IL_002e
			// end loop

			IL_0112: leave.s IL_011e
		} // end .try
		finally
		{
			IL_0114: ldloc.0
			IL_0115: brfalse.s IL_011d

			IL_0117: ldloc.0
			IL_0118: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_011d: endfinally
		} // end handler

		IL_011e: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type> Verse.GenTypes::tmpAllTypesHashSet
		IL_0123: callvirt instance void class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type>::Clear()

		IL_0128: ldsfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::allTypesCached
		IL_012d: ret
	} // end of method GenTypes::get_AllTypes

	.method public hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> AllTypesWithAttribute<([System.Runtime]System.Attribute) TAttr> () cil managed noinlining 
	{
		// Method begins at RVA 0x27a68
		// Header size: 12
		// Code size: 101 (0x65)
		.maxstack 3
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>,
			[1] class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedTypesWithAttribute
		IL_0005: ldtoken !!TAttr
		IL_000a: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000f: ldloca.s 0
		IL_0011: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::TryGetValue(!0, !1&)
		IL_0016: brfalse.s IL_001a

		IL_0018: ldloc.0
		IL_0019: ret

		IL_001a: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::get_AllTypes()
		IL_001f: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::AsParallel<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0024: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> class Verse.GenTypes/'<>c__8`1'<!!TAttr>::'<>9__8_0'
		IL_0029: dup
		IL_002a: brtrue.s IL_0043

		IL_002c: pop
		IL_002d: ldsfld class Verse.GenTypes/'<>c__8`1'<!0> class Verse.GenTypes/'<>c__8`1'<!!TAttr>::'<>9'
		IL_0032: ldftn instance bool class Verse.GenTypes/'<>c__8`1'<!!TAttr>::'<AllTypesWithAttribute>b__8_0'(class [System.Runtime]System.Type)
		IL_0038: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool>::.ctor(object, native int)
		IL_003d: dup
		IL_003e: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> class Verse.GenTypes/'<>c__8`1'<!!TAttr>::'<>9__8_0'

		IL_0043: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::Where<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0048: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::ToList<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>)
		IL_004d: stloc.1
		IL_004e: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedTypesWithAttribute
		IL_0053: ldtoken !!TAttr
		IL_0058: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_005d: ldloc.1
		IL_005e: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Add(!0, !1)
		IL_0063: ldloc.1
		IL_0064: ret
	} // end of method GenTypes::AllTypesWithAttribute

	.method public hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> AllSubclasses (
			class [System.Runtime]System.Type baseType
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x27adc
		// Header size: 12
		// Code size: 96 (0x60)
		.maxstack 5
		.locals init (
			[0] class Verse.GenTypes/'<>c__DisplayClass10_0'
		)

		IL_0000: newobj instance void Verse.GenTypes/'<>c__DisplayClass10_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldarg.0
		IL_0008: stfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass10_0'::baseType
		IL_000d: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclasses
		IL_0012: ldloc.0
		IL_0013: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass10_0'::baseType
		IL_0018: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::ContainsKey(!0)
		IL_001d: brtrue.s IL_004f

		IL_001f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclasses
		IL_0024: ldloc.0
		IL_0025: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass10_0'::baseType
		IL_002a: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::get_AllTypes()
		IL_002f: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::AsParallel<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0034: ldloc.0
		IL_0035: ldftn instance bool Verse.GenTypes/'<>c__DisplayClass10_0'::'<AllSubclasses>b__0'(class [System.Runtime]System.Type)
		IL_003b: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool>::.ctor(object, native int)
		IL_0040: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::Where<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0045: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::ToList<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>)
		IL_004a: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Add(!0, !1)

		IL_004f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclasses
		IL_0054: ldloc.0
		IL_0055: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass10_0'::baseType
		IL_005a: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::get_Item(!0)
		IL_005f: ret
	} // end of method GenTypes::AllSubclasses

	.method public hidebysig static 
		bool SameOrSubclassOf<T> (
			class [System.Runtime]System.Type baseType
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x27b48
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldtoken !!T
		IL_0006: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000b: call bool Verse.GenTypes::SameOrSubclassOf(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0010: ret
	} // end of method GenTypes::SameOrSubclassOf

	.method public hidebysig static 
		bool SameOrSubclassOf (
			class [System.Runtime]System.Type baseType,
			class [System.Runtime]System.Type parentType
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x27b5a
		// Header size: 1
		// Code size: 19 (0x13)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0007: brtrue.s IL_0011

		IL_0009: ldarg.0
		IL_000a: ldarg.1
		IL_000b: callvirt instance bool [System.Runtime]System.Type::IsSubclassOf(class [System.Runtime]System.Type)
		IL_0010: ret

		IL_0011: ldc.i4.1
		IL_0012: ret
	} // end of method GenTypes::SameOrSubclassOf

	.method public hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> AllSubclassesNonAbstract (
			class [System.Runtime]System.Type baseType
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x27b70
		// Header size: 12
		// Code size: 96 (0x60)
		.maxstack 5
		.locals init (
			[0] class Verse.GenTypes/'<>c__DisplayClass14_0'
		)

		IL_0000: newobj instance void Verse.GenTypes/'<>c__DisplayClass14_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldarg.0
		IL_0008: stfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass14_0'::baseType
		IL_000d: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclassesNonAbstract
		IL_0012: ldloc.0
		IL_0013: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass14_0'::baseType
		IL_0018: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::ContainsKey(!0)
		IL_001d: brtrue.s IL_004f

		IL_001f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclassesNonAbstract
		IL_0024: ldloc.0
		IL_0025: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass14_0'::baseType
		IL_002a: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::get_AllTypes()
		IL_002f: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::AsParallel<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0034: ldloc.0
		IL_0035: ldftn instance bool Verse.GenTypes/'<>c__DisplayClass14_0'::'<AllSubclassesNonAbstract>b__0'(class [System.Runtime]System.Type)
		IL_003b: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool>::.ctor(object, native int)
		IL_0040: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::Where<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0045: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::ToList<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>)
		IL_004a: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Add(!0, !1)

		IL_004f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclassesNonAbstract
		IL_0054: ldloc.0
		IL_0055: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass14_0'::baseType
		IL_005a: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::get_Item(!0)
		IL_005f: ret
	} // end of method GenTypes::AllSubclassesNonAbstract

	.method public hidebysig static 
		class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> AllAssignableOfNonAbstract (
			class [System.Runtime]System.Type baseType
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x27bdc
		// Header size: 12
		// Code size: 96 (0x60)
		.maxstack 5
		.locals init (
			[0] class Verse.GenTypes/'<>c__DisplayClass16_0'
		)

		IL_0000: newobj instance void Verse.GenTypes/'<>c__DisplayClass16_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldarg.0
		IL_0008: stfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass16_0'::baseType
		IL_000d: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedAssignableNonAbstract
		IL_0012: ldloc.0
		IL_0013: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass16_0'::baseType
		IL_0018: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::ContainsKey(!0)
		IL_001d: brtrue.s IL_004f

		IL_001f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedAssignableNonAbstract
		IL_0024: ldloc.0
		IL_0025: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass16_0'::baseType
		IL_002a: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::get_AllTypes()
		IL_002f: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::AsParallel<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0034: ldloc.0
		IL_0035: ldftn instance bool Verse.GenTypes/'<>c__DisplayClass16_0'::'<AllAssignableOfNonAbstract>b__0'(class [System.Runtime]System.Type)
		IL_003b: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool>::.ctor(object, native int)
		IL_0040: call class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::Where<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_0045: call class [System.Collections]System.Collections.Generic.List`1<!!0> [System.Linq.Parallel]System.Linq.ParallelEnumerable::ToList<class [System.Runtime]System.Type>(class [System.Linq.Parallel]System.Linq.ParallelQuery`1<!!0>)
		IL_004a: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Add(!0, !1)

		IL_004f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedAssignableNonAbstract
		IL_0054: ldloc.0
		IL_0055: ldfld class [System.Runtime]System.Type Verse.GenTypes/'<>c__DisplayClass16_0'::baseType
		IL_005a: callvirt instance !1 class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::get_Item(!0)
		IL_005f: ret
	} // end of method GenTypes::AllAssignableOfNonAbstract

	.method public hidebysig static 
		void ClearCache () cil managed noinlining 
	{
		// Method begins at RVA 0x27c48
		// Header size: 12
		// Code size: 79 (0x4f)
		.maxstack 1

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclasses
		IL_0005: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Clear()
		IL_000a: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclassesNonAbstract
		IL_000f: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Clear()
		IL_0014: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedAssignableNonAbstract
		IL_0019: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Clear()
		IL_001e: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedTypesWithAttribute
		IL_0023: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::Clear()
		IL_0028: ldnull
		IL_0029: stsfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::allTypesCached
		IL_002e: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type> Verse.GenTypes::typesInIgnoredNamespacesByName
		IL_0033: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type>::Clear()
		IL_0038: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSealedCache
		IL_003d: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::Clear()
		IL_0042: ldc.i4.0
		IL_0043: stsfld bool Verse.GenTypes::initializedTypesInIgnoredNamespaces
		IL_0048: ldnull
		IL_0049: stsfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> RimWorld.AlertsReadout::allAlertTypesCached
		IL_004e: ret
	} // end of method GenTypes::ClearCache

	.method public hidebysig static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Type> AllLeafSubclasses (
			class [System.Runtime]System.Type baseType
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x27ca3
		// Header size: 1
		// Code size: 43 (0x2b)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::AllSubclasses(class [System.Runtime]System.Type)
		IL_0006: ldsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> Verse.GenTypes/'<>c'::'<>9__18_0'
		IL_000b: dup
		IL_000c: brtrue.s IL_0025

		IL_000e: pop
		IL_000f: ldsfld class Verse.GenTypes/'<>c' Verse.GenTypes/'<>c'::'<>9'
		IL_0014: ldftn instance bool Verse.GenTypes/'<>c'::'<AllLeafSubclasses>b__18_0'(class [System.Runtime]System.Type)
		IL_001a: newobj instance void class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool>::.ctor(object, native int)
		IL_001f: dup
		IL_0020: stsfld class [System.Runtime]System.Func`2<class [System.Runtime]System.Type, bool> Verse.GenTypes/'<>c'::'<>9__18_0'

		IL_0025: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Where<class [System.Runtime]System.Type>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
		IL_002a: ret
	} // end of method GenTypes::AllLeafSubclasses

	.method public hidebysig static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Type> InstantiableDescendantsAndSelf (
			class [System.Runtime]System.Type baseType
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = (
			01 00 34 56 65 72 73 65 2e 47 65 6e 54 79 70 65
			73 2b 3c 49 6e 73 74 61 6e 74 69 61 62 6c 65 44
			65 73 63 65 6e 64 61 6e 74 73 41 6e 64 53 65 6c
			66 3e 64 5f 5f 31 39 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x27ccf
		// Header size: 1
		// Code size: 15 (0xf)
		.maxstack 8

		IL_0000: ldc.i4.s -2
		IL_0002: newobj instance void Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::.ctor(int32)
		IL_0007: dup
		IL_0008: ldarg.0
		IL_0009: stfld class [System.Runtime]System.Type Verse.GenTypes/'<InstantiableDescendantsAndSelf>d__19'::'<>3__baseType'
		IL_000e: ret
	} // end of method GenTypes::InstantiableDescendantsAndSelf

	.method public hidebysig static 
		class [System.Runtime]System.Type TryGetTypeInIgnoredNamespace (
			string typeName
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27ce0
		// Header size: 12
		// Code size: 121 (0x79)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>,
			[2] class [System.Runtime]System.Type
		)

		IL_0000: ldsfld bool Verse.GenTypes::initializedTypesInIgnoredNamespaces
		IL_0005: brtrue.s IL_0066

		IL_0007: call class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::get_AllTypes()
		IL_000c: callvirt instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>::GetEnumerator()
		IL_0011: stloc.1
		.try
		{
			IL_0012: br.s IL_0047
			// loop start (head: IL_0047)
				IL_0014: ldloca.s 1
				IL_0016: call instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>::get_Current()
				IL_001b: stloc.2
				IL_001c: ldloc.2
				IL_001d: callvirt instance string [System.Runtime]System.Type::get_Namespace()
				IL_0022: brfalse.s IL_0036

				IL_0024: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.GenTypes::IgnoredNamespaceNames
				IL_0029: ldloc.2
				IL_002a: callvirt instance string [System.Runtime]System.Type::get_Namespace()
				IL_002f: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Contains(!0)
				IL_0034: brfalse.s IL_0047

				IL_0036: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type> Verse.GenTypes::typesInIgnoredNamespacesByName
				IL_003b: ldloc.2
				IL_003c: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
				IL_0041: ldloc.2
				IL_0042: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type>::set_Item(!0, !1)

				IL_0047: ldloca.s 1
				IL_0049: call instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>::MoveNext()
				IL_004e: brtrue.s IL_0014
			// end loop

			IL_0050: leave.s IL_0060
		} // end .try
		finally
		{
			IL_0052: ldloca.s 1
			IL_0054: constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class [System.Runtime]System.Type>
			IL_005a: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_005f: endfinally
		} // end handler

		IL_0060: ldc.i4.1
		IL_0061: stsfld bool Verse.GenTypes::initializedTypesInIgnoredNamespaces

		IL_0066: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type> Verse.GenTypes::typesInIgnoredNamespacesByName
		IL_006b: ldarg.0
		IL_006c: ldloca.s 0
		IL_006e: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type>::TryGetValue(!0, !1&)
		IL_0073: brfalse.s IL_0077

		IL_0075: ldloc.0
		IL_0076: ret

		IL_0077: ldnull
		IL_0078: ret
	} // end of method GenTypes::TryGetTypeInIgnoredNamespace

	.method public hidebysig static 
		class [System.Runtime]System.Type GetTypeInAnyAssembly (
			string typeName,
			[opt] string namespaceIfAmbiguous
		) cil managed noinlining 
	{
		.param [2] = nullref
		// Method begins at RVA 0x27d78
		// Header size: 12
		// Code size: 82 (0x52)
		.maxstack 3
		.locals init (
			[0] valuetype Verse.GenTypes/TypeCacheKey,
			[1] class [System.Runtime]System.Type,
			[2] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.1
		IL_0001: brfalse.s IL_0010

		IL_0003: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.GenTypes::IgnoredNamespaceNames
		IL_0008: ldarg.1
		IL_0009: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Contains(!0)
		IL_000e: brfalse.s IL_0022

		IL_0010: ldarg.0
		IL_0011: call class [System.Runtime]System.Type Verse.GenTypes::TryGetTypeInIgnoredNamespace(string)
		IL_0016: stloc.2
		IL_0017: ldloc.2
		IL_0018: ldnull
		IL_0019: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_001e: brfalse.s IL_0022

		IL_0020: ldloc.2
		IL_0021: ret

		IL_0022: ldloca.s 0
		IL_0024: ldarg.0
		IL_0025: ldarg.1
		IL_0026: call instance void Verse.GenTypes/TypeCacheKey::.ctor(string, string)
		IL_002b: ldnull
		IL_002c: stloc.1
		IL_002d: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<valuetype Verse.GenTypes/TypeCacheKey, class [System.Runtime]System.Type> Verse.GenTypes::typeCache
		IL_0032: ldloc.0
		IL_0033: ldloca.s 1
		IL_0035: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<valuetype Verse.GenTypes/TypeCacheKey, class [System.Runtime]System.Type>::TryGetValue(!0, !1&)
		IL_003a: brtrue.s IL_0050

		IL_003c: ldarg.0
		IL_003d: ldarg.1
		IL_003e: call class [System.Runtime]System.Type Verse.GenTypes::GetTypeInAnyAssemblyInt(string, string)
		IL_0043: stloc.1
		IL_0044: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<valuetype Verse.GenTypes/TypeCacheKey, class [System.Runtime]System.Type> Verse.GenTypes::typeCache
		IL_0049: ldloc.0
		IL_004a: ldloc.1
		IL_004b: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<valuetype Verse.GenTypes/TypeCacheKey, class [System.Runtime]System.Type>::Add(!0, !1)

		IL_0050: ldloc.1
		IL_0051: ret
	} // end of method GenTypes::GetTypeInAnyAssembly

	.method public hidebysig static 
		bool HasFlagsAttribute (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27dd8
		// Header size: 12
		// Code size: 48 (0x30)
		.maxstack 3
		.locals init (
			[0] bool,
			[1] bool
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::hasFlagsAttributeCache
		IL_0005: ldarg.0
		IL_0006: ldloca.s 0
		IL_0008: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::TryGetValue(!0, !1&)
		IL_000d: brfalse.s IL_0011

		IL_000f: ldloc.0
		IL_0010: ret

		IL_0011: ldarg.0
		IL_0012: ldtoken [System.Runtime]System.FlagsAttribute
		IL_0017: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_001c: call bool [System.Runtime]System.Attribute::IsDefined(class [System.Runtime]System.Reflection.MemberInfo, class [System.Runtime]System.Type)
		IL_0021: stloc.1
		IL_0022: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::hasFlagsAttributeCache
		IL_0027: ldarg.0
		IL_0028: ldloc.1
		IL_0029: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::Add(!0, !1)
		IL_002e: ldloc.1
		IL_002f: ret
	} // end of method GenTypes::HasFlagsAttribute

	.method public hidebysig static 
		bool IsList (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27e14
		// Header size: 12
		// Code size: 48 (0x30)
		.maxstack 3
		.locals init (
			[0] bool,
			[1] bool
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isListCache
		IL_0005: ldarg.0
		IL_0006: ldloca.s 0
		IL_0008: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::TryGetValue(!0, !1&)
		IL_000d: brfalse.s IL_0011

		IL_000f: ldloc.0
		IL_0010: ret

		IL_0011: ldarg.0
		IL_0012: ldtoken [System.Collections]System.Collections.Generic.List`1
		IL_0017: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_001c: call bool Verse.GenGeneric::HasGenericDefinition(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0021: stloc.1
		IL_0022: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isListCache
		IL_0027: ldarg.0
		IL_0028: ldloc.1
		IL_0029: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::Add(!0, !1)
		IL_002e: ldloc.1
		IL_002f: ret
	} // end of method GenTypes::IsList

	.method public hidebysig static 
		bool IsDictionary (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27e50
		// Header size: 12
		// Code size: 48 (0x30)
		.maxstack 3
		.locals init (
			[0] bool,
			[1] bool
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isDictionaryCache
		IL_0005: ldarg.0
		IL_0006: ldloca.s 0
		IL_0008: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::TryGetValue(!0, !1&)
		IL_000d: brfalse.s IL_0011

		IL_000f: ldloc.0
		IL_0010: ret

		IL_0011: ldarg.0
		IL_0012: ldtoken [System.Collections]System.Collections.Generic.Dictionary`2
		IL_0017: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_001c: call bool Verse.GenGeneric::HasGenericDefinition(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0021: stloc.1
		IL_0022: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isDictionaryCache
		IL_0027: ldarg.0
		IL_0028: ldloc.1
		IL_0029: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::Add(!0, !1)
		IL_002e: ldloc.1
		IL_002f: ret
	} // end of method GenTypes::IsDictionary

	.method public hidebysig static 
		bool IsSlateRef (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27e8c
		// Header size: 12
		// Code size: 48 (0x30)
		.maxstack 3
		.locals init (
			[0] bool,
			[1] bool
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSlateRefCache
		IL_0005: ldarg.0
		IL_0006: ldloca.s 0
		IL_0008: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::TryGetValue(!0, !1&)
		IL_000d: brfalse.s IL_0011

		IL_000f: ldloc.0
		IL_0010: ret

		IL_0011: ldtoken RimWorld.QuestGen.ISlateRef
		IL_0016: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_001b: ldarg.0
		IL_001c: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
		IL_0021: stloc.1
		IL_0022: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSlateRefCache
		IL_0027: ldarg.0
		IL_0028: ldloc.1
		IL_0029: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::Add(!0, !1)
		IL_002e: ldloc.1
		IL_002f: ret
	} // end of method GenTypes::IsSlateRef

	.method public hidebysig static 
		bool IsListHashSetOrDictionary (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27ec8
		// Header size: 12
		// Code size: 104 (0x68)
		.maxstack 3
		.locals init (
			[0] bool,
			[1] bool,
			[2] class [System.Runtime]System.Type
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isListHashSetOrDictionaryCached
		IL_0005: ldarg.0
		IL_0006: ldloca.s 0
		IL_0008: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::TryGetValue(!0, !1&)
		IL_000d: brfalse.s IL_0011

		IL_000f: ldloc.0
		IL_0010: ret

		IL_0011: ldc.i4.0
		IL_0012: stloc.1
		IL_0013: ldarg.0
		IL_0014: callvirt instance bool [System.Runtime]System.Type::get_IsGenericType()
		IL_0019: brfalse.s IL_005a

		IL_001b: ldarg.0
		IL_001c: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::GetGenericTypeDefinition()
		IL_0021: stloc.2
		IL_0022: ldloc.2
		IL_0023: ldtoken [System.Collections]System.Collections.Generic.List`1
		IL_0028: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_002d: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0032: brtrue.s IL_0058

		IL_0034: ldloc.2
		IL_0035: ldtoken [System.Collections]System.Collections.Generic.HashSet`1
		IL_003a: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_003f: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0044: brtrue.s IL_0058

		IL_0046: ldloc.2
		IL_0047: ldtoken [System.Collections]System.Collections.Generic.Dictionary`2
		IL_004c: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0051: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0056: brfalse.s IL_005a

		IL_0058: ldc.i4.1
		IL_0059: stloc.1

		IL_005a: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isListHashSetOrDictionaryCached
		IL_005f: ldarg.0
		IL_0060: ldloc.1
		IL_0061: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::Add(!0, !1)
		IL_0066: ldloc.1
		IL_0067: ret
	} // end of method GenTypes::IsListHashSetOrDictionary

	.method public hidebysig static 
		bool IsDef (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27f3c
		// Header size: 12
		// Code size: 48 (0x30)
		.maxstack 3
		.locals init (
			[0] bool,
			[1] bool
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isDefCache
		IL_0005: ldarg.0
		IL_0006: ldloca.s 0
		IL_0008: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::TryGetValue(!0, !1&)
		IL_000d: brfalse.s IL_0011

		IL_000f: ldloc.0
		IL_0010: ret

		IL_0011: ldtoken Verse.Def
		IL_0016: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_001b: ldarg.0
		IL_001c: callvirt instance bool [System.Runtime]System.Type::IsAssignableFrom(class [System.Runtime]System.Type)
		IL_0021: stloc.1
		IL_0022: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isDefCache
		IL_0027: ldarg.0
		IL_0028: ldloc.1
		IL_0029: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::Add(!0, !1)
		IL_002e: ldloc.1
		IL_002f: ret
	} // end of method GenTypes::IsDef

	.method public hidebysig static 
		bool IsDefThreaded (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x27f78
		// Header size: 12
		// Code size: 37 (0x25)
		.maxstack 2
		.locals init (
			[0] object,
			[1] bool,
			[2] bool
		)

		IL_0000: ldsfld object Verse.GenTypes::isDefCacheLock
		IL_0005: stloc.0
		IL_0006: ldc.i4.0
		IL_0007: stloc.1
		.try
		{
			IL_0008: ldloc.0
			IL_0009: ldloca.s 1
			IL_000b: call void [System.Threading]System.Threading.Monitor::Enter(object, bool&)
			IL_0010: ldarg.0
			IL_0011: call bool Verse.GenTypes::IsDef(class [System.Runtime]System.Type)
			IL_0016: stloc.2
			IL_0017: leave.s IL_0023
		} // end .try
		finally
		{
			IL_0019: ldloc.1
			IL_001a: brfalse.s IL_0022

			IL_001c: ldloc.0
			IL_001d: call void [System.Threading]System.Threading.Monitor::Exit(object)

			IL_0022: endfinally
		} // end handler

		IL_0023: ldloc.2
		IL_0024: ret
	} // end of method GenTypes::IsDefThreaded

	.method public hidebysig static 
		class [System.Runtime]System.Type GetTypeInAnyAssemblyInt (
			string typeName,
			[opt] string namespaceIfAmbiguous
		) cil managed noinlining 
	{
		.param [2] = nullref
		// Method begins at RVA 0x27fbc
		// Header size: 12
		// Code size: 159 (0x9f)
		.maxstack 3
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] valuetype [System.Collections]System.Collections.Generic.HashSet`1/Enumerator<string>,
			[2] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: call class [System.Runtime]System.Type Verse.GenTypes::GetTypeInAnyAssemblyRaw(string)
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: ldnull
		IL_0009: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_000e: brfalse.s IL_0012

		IL_0010: ldloc.0
		IL_0011: ret

		IL_0012: ldarg.1
		IL_0013: call bool Verse.GenText::NullOrEmpty(string)
		IL_0018: brtrue.s IL_0044

		IL_001a: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.GenTypes::IgnoredNamespaceNames
		IL_001f: ldarg.1
		IL_0020: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Contains(!0)
		IL_0025: brfalse.s IL_0044

		IL_0027: ldarg.1
		IL_0028: ldstr "."
		IL_002d: ldarg.0
		IL_002e: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_0033: call class [System.Runtime]System.Type Verse.GenTypes::GetTypeInAnyAssemblyRaw(string)
		IL_0038: stloc.0
		IL_0039: ldloc.0
		IL_003a: ldnull
		IL_003b: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0040: brfalse.s IL_0044

		IL_0042: ldloc.0
		IL_0043: ret

		IL_0044: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.GenTypes::IgnoredNamespaceNames
		IL_0049: callvirt instance valuetype [System.Collections]System.Collections.Generic.HashSet`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.HashSet`1<string>::GetEnumerator()
		IL_004e: stloc.1
		.try
		{
			IL_004f: br.s IL_0076
			// loop start (head: IL_0076)
				IL_0051: ldloca.s 1
				IL_0053: call instance !0 valuetype [System.Collections]System.Collections.Generic.HashSet`1/Enumerator<string>::get_Current()
				IL_0058: ldstr "."
				IL_005d: ldarg.0
				IL_005e: call string [System.Runtime]System.String::Concat(string, string, string)
				IL_0063: call class [System.Runtime]System.Type Verse.GenTypes::GetTypeInAnyAssemblyRaw(string)
				IL_0068: stloc.0
				IL_0069: ldloc.0
				IL_006a: ldnull
				IL_006b: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_0070: brfalse.s IL_0076

				IL_0072: ldloc.0
				IL_0073: stloc.2
				IL_0074: leave.s IL_009d

				IL_0076: ldloca.s 1
				IL_0078: call instance bool valuetype [System.Collections]System.Collections.Generic.HashSet`1/Enumerator<string>::MoveNext()
				IL_007d: brtrue.s IL_0051
			// end loop

			IL_007f: leave.s IL_008f
		} // end .try
		finally
		{
			IL_0081: ldloca.s 1
			IL_0083: constrained. valuetype [System.Collections]System.Collections.Generic.HashSet`1/Enumerator<string>
			IL_0089: callvirt instance void [System.Runtime]System.IDisposable::Dispose()
			IL_008e: endfinally
		} // end handler

		IL_008f: ldarg.0
		IL_0090: ldloca.s 0
		IL_0092: call bool Verse.GenTypes::TryGetMixedAssemblyGenericType(string, class [System.Runtime]System.Type&)
		IL_0097: brfalse.s IL_009b

		IL_0099: ldloc.0
		IL_009a: ret

		IL_009b: ldnull
		IL_009c: ret

		IL_009d: ldloc.2
		IL_009e: ret
	} // end of method GenTypes::GetTypeInAnyAssemblyInt

	.method public hidebysig static 
		bool TryGetMixedAssemblyGenericType (
			string typeName,
			[out] class [System.Runtime]System.Type& 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x28078
		// Header size: 12
		// Code size: 384 (0x180)
		.maxstack 5
		.locals init (
			[0] class [System.Text.RegularExpressions]System.Text.RegularExpressions.Match,
			[1] string,
			[2] class [System.Collections]System.Collections.Generic.List`1<string>,
			[3] class [System.Runtime]System.Type[],
			[4] class [System.Runtime]System.Type,
			[5] class [System.Runtime]System.Collections.IEnumerator,
			[6] class [System.Text.RegularExpressions]System.Text.RegularExpressions.Match,
			[7] class [System.Runtime]System.IDisposable,
			[8] int32,
			[9] class [System.Runtime]System.Type,
			[10] bool,
			[11] class [System.Runtime]System.Exception
		)

		IL_0000: ldarg.1
		IL_0001: ldarg.0
		IL_0002: call class [System.Runtime]System.Type Verse.GenTypes::GetTypeInAnyAssemblyRaw(string)
		IL_0007: stind.ref
		IL_0008: ldarg.1
		IL_0009: ldind.ref
		IL_000a: ldnull
		IL_000b: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0010: brfalse IL_0174

		IL_0015: ldarg.0
		IL_0016: ldstr "`"
		IL_001b: callvirt instance bool [System.Runtime]System.String::Contains(string)
		IL_0020: brfalse IL_0174
		.try
		{
			IL_0025: ldarg.0
			IL_0026: ldstr "(?<MainType>.+`(?<ParamCount>[0-9]+))(?<Types>\\[.*\\])"
			IL_002b: call class [System.Text.RegularExpressions]System.Text.RegularExpressions.Match [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex::Match(string, string)
			IL_0030: stloc.0
			IL_0031: ldloc.0
			IL_0032: callvirt instance bool [System.Text.RegularExpressions]System.Text.RegularExpressions.Group::get_Success()
			IL_0037: brfalse IL_0145

			IL_003c: ldloc.0
			IL_003d: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection [System.Text.RegularExpressions]System.Text.RegularExpressions.Match::get_Groups()
			IL_0042: ldstr "ParamCount"
			IL_0047: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.Group [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection::get_Item(string)
			IL_004c: callvirt instance string [System.Text.RegularExpressions]System.Text.RegularExpressions.Capture::get_Value()
			IL_0051: call int32 [System.Runtime]System.Int32::Parse(string)
			IL_0056: ldloc.0
			IL_0057: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection [System.Text.RegularExpressions]System.Text.RegularExpressions.Match::get_Groups()
			IL_005c: ldstr "Types"
			IL_0061: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.Group [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection::get_Item(string)
			IL_0066: callvirt instance string [System.Text.RegularExpressions]System.Text.RegularExpressions.Capture::get_Value()
			IL_006b: stloc.1
			IL_006c: newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor(int32)
			IL_0071: stloc.2
			IL_0072: ldloc.1
			IL_0073: ldstr "\\[(?<Type>.*?)\\],?"
			IL_0078: call class [System.Text.RegularExpressions]System.Text.RegularExpressions.MatchCollection [System.Text.RegularExpressions]System.Text.RegularExpressions.Regex::Matches(string, string)
			IL_007d: callvirt instance class [System.Runtime]System.Collections.IEnumerator [System.Text.RegularExpressions]System.Text.RegularExpressions.MatchCollection::GetEnumerator()
			IL_0082: stloc.s 5
			.try
			{
				IL_0084: br.s IL_00be
				// loop start (head: IL_00be)
					IL_0086: ldloc.s 5
					IL_0088: callvirt instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
					IL_008d: castclass [System.Text.RegularExpressions]System.Text.RegularExpressions.Match
					IL_0092: stloc.s 6
					IL_0094: ldloc.s 6
					IL_0096: callvirt instance bool [System.Text.RegularExpressions]System.Text.RegularExpressions.Group::get_Success()
					IL_009b: brfalse.s IL_00be

					IL_009d: ldloc.2
					IL_009e: ldloc.s 6
					IL_00a0: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection [System.Text.RegularExpressions]System.Text.RegularExpressions.Match::get_Groups()
					IL_00a5: ldstr "Type"
					IL_00aa: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.Group [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection::get_Item(string)
					IL_00af: callvirt instance string [System.Text.RegularExpressions]System.Text.RegularExpressions.Capture::get_Value()
					IL_00b4: callvirt instance string [System.Runtime]System.String::Trim()
					IL_00b9: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)

					IL_00be: ldloc.s 5
					IL_00c0: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
					IL_00c5: brtrue.s IL_0086
				// end loop

				IL_00c7: leave.s IL_00de
			} // end .try
			finally
			{
				IL_00c9: ldloc.s 5
				IL_00cb: isinst [System.Runtime]System.IDisposable
				IL_00d0: stloc.s 7
				IL_00d2: ldloc.s 7
				IL_00d4: brfalse.s IL_00dd

				IL_00d6: ldloc.s 7
				IL_00d8: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

				IL_00dd: endfinally
			} // end handler

			IL_00de: ldloc.2
			IL_00df: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
			IL_00e4: newarr [System.Runtime]System.Type
			IL_00e9: stloc.3
			IL_00ea: ldc.i4.0
			IL_00eb: stloc.s 8
			IL_00ed: br.s IL_0113
			// loop start (head: IL_0113)
				IL_00ef: ldloc.2
				IL_00f0: ldloc.s 8
				IL_00f2: callvirt instance !0 class [System.Collections]System.Collections.Generic.List`1<string>::get_Item(int32)
				IL_00f7: ldloca.s 9
				IL_00f9: call bool Verse.GenTypes::TryGetMixedAssemblyGenericType(string, class [System.Runtime]System.Type&)
				IL_00fe: brfalse.s IL_0108

				IL_0100: ldloc.3
				IL_0101: ldloc.s 8
				IL_0103: ldloc.s 9
				IL_0105: stelem.ref
				IL_0106: br.s IL_010d

				IL_0108: ldc.i4.0
				IL_0109: stloc.s 10
				IL_010b: leave.s IL_017d

				IL_010d: ldloc.s 8
				IL_010f: ldc.i4.1
				IL_0110: add
				IL_0111: stloc.s 8

				IL_0113: ldloc.s 8
				IL_0115: ldloc.2
				IL_0116: callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
				IL_011b: blt.s IL_00ef
			// end loop

			IL_011d: ldloc.0
			IL_011e: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection [System.Text.RegularExpressions]System.Text.RegularExpressions.Match::get_Groups()
			IL_0123: ldstr "MainType"
			IL_0128: callvirt instance class [System.Text.RegularExpressions]System.Text.RegularExpressions.Group [System.Text.RegularExpressions]System.Text.RegularExpressions.GroupCollection::get_Item(string)
			IL_012d: callvirt instance string [System.Text.RegularExpressions]System.Text.RegularExpressions.Capture::get_Value()
			IL_0132: ldloca.s 4
			IL_0134: call bool Verse.GenTypes::TryGetMixedAssemblyGenericType(string, class [System.Runtime]System.Type&)
			IL_0139: brfalse.s IL_0145

			IL_013b: ldarg.1
			IL_013c: ldloc.s 4
			IL_013e: ldloc.3
			IL_013f: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Type::MakeGenericType(class [System.Runtime]System.Type[])
			IL_0144: stind.ref

			IL_0145: leave.s IL_0174
		} // end .try
		catch [System.Runtime]System.Exception
		{
			IL_0147: stloc.s 11
			IL_0149: ldstr "Error in TryGetMixedAssemblyGenericType with typeName="
			IL_014e: ldarg.0
			IL_014f: ldstr ": "
			IL_0154: ldloc.s 11
			IL_0156: dup
			IL_0157: brtrue.s IL_015d

			IL_0159: pop
			IL_015a: ldnull
			IL_015b: br.s IL_0162

			IL_015d: callvirt instance string [System.Runtime]System.Object::ToString()

			IL_0162: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_0167: ldarg.0
			IL_0168: callvirt instance int32 [System.Runtime]System.Object::GetHashCode()
			IL_016d: call void Verse.Log::ErrorOnce(string, int32)
			IL_0172: leave.s IL_0174
		} // end handler

		IL_0174: ldarg.1
		IL_0175: ldind.ref
		IL_0176: ldnull
		IL_0177: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_017c: ret

		IL_017d: ldloc.s 10
		IL_017f: ret
	} // end of method GenTypes::TryGetMixedAssemblyGenericType

	.method public hidebysig static 
		class [System.Runtime]System.Type GetTypeInAnyAssemblyRaw (
			string typeName
		) cil managed noinlining 
	{
		// Method begins at RVA 0x28238
		// Header size: 12
		// Code size: 1428 (0x594)
		.maxstack 4
		.locals init (
			[0] class [System.Runtime]System.Type,
			[1] class [System.Runtime]System.Type,
			[2] uint32,
			[3] class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly>,
			[4] class [System.Runtime]System.Type,
			[5] class [System.Runtime]System.Type
		)

		IL_0000: ldarg.0
		IL_0001: call uint32 '<PrivateImplementationDetails>'::ComputeStringHash(string)
		IL_0006: stloc.2
		IL_0007: ldloc.2
		IL_0008: ldc.i4 -1995902059 // 0x8908f395
		IL_000d: bgt.un IL_00da

		IL_0012: ldloc.2
		IL_0013: ldc.i4 1092586446
		IL_0018: bgt.un.s IL_006e

		IL_001a: ldloc.2
		IL_001b: ldc.i4 431052896
		IL_0020: bgt.un.s IL_0048

		IL_0022: ldloc.2
		IL_0023: ldc.i4 296283782
		IL_0028: beq IL_03af

		IL_002d: ldloc.2
		IL_002e: ldc.i4 398550328
		IL_0033: beq IL_02c8

		IL_0038: ldloc.2
		IL_0039: ldc.i4 431052896
		IL_003e: beq IL_0385

		IL_0043: br IL_0517

		IL_0048: ldloc.2
		IL_0049: ldc.i4 513669818
		IL_004e: beq IL_02f2

		IL_0053: ldloc.2
		IL_0054: ldc.i4 520654156
		IL_0059: beq IL_02b3

		IL_005e: ldloc.2
		IL_005f: ldc.i4 1092586446
		IL_0064: beq IL_0331

		IL_0069: br IL_0517

		IL_006e: ldloc.2
		IL_006f: ldc.i4 1454009365
		IL_0074: bgt.un.s IL_009c

		IL_0076: ldloc.2
		IL_0077: ldc.i4 1189328644
		IL_007c: beq IL_035b

		IL_0081: ldloc.2
		IL_0082: ldc.i4 1299622921
		IL_0087: beq IL_03d9

		IL_008c: ldloc.2
		IL_008d: ldc.i4 1454009365
		IL_0092: beq IL_039a

		IL_0097: br IL_0517

		IL_009c: ldloc.2
		IL_009d: ldc.i4 1630192034
		IL_00a2: bgt.un.s IL_00bf

		IL_00a4: ldloc.2
		IL_00a5: ldc.i4 1603400371
		IL_00aa: beq IL_02dd

		IL_00af: ldloc.2
		IL_00b0: ldc.i4 1630192034
		IL_00b5: beq IL_01f6

		IL_00ba: br IL_0517

		IL_00bf: ldloc.2
		IL_00c0: ldc.i4 1683620383
		IL_00c5: beq IL_025f

		IL_00ca: ldloc.2
		IL_00cb: ldc.i4 -1995902059 // 0x8908f395
		IL_00d0: beq IL_0346

		IL_00d5: br IL_0517

		IL_00da: ldloc.2
		IL_00db: ldc.i4 -1471413475 // 0xa84c031d
		IL_00e0: bgt.un.s IL_014e

		IL_00e2: ldloc.2
		IL_00e3: ldc.i4 -1779859874 // 0x95e97e5e
		IL_00e8: bgt.un.s IL_0110

		IL_00ea: ldloc.2
		IL_00eb: ldc.i4 -1823552985 // 0x934eca27
		IL_00f0: beq IL_031c

		IL_00f5: ldloc.2
		IL_00f6: ldc.i4 -1785990525 // 0x958bf283
		IL_00fb: beq IL_0370

		IL_0100: ldloc.2
		IL_0101: ldc.i4 -1779859874 // 0x95e97e5e
		IL_0106: beq IL_01b7

		IL_010b: br IL_0517

		IL_0110: ldloc.2
		IL_0111: ldc.i4 -1595207928 // 0xa0eb0f08
		IL_0116: bgt.un.s IL_0133

		IL_0118: ldloc.2
		IL_0119: ldc.i4 -1627741842 // 0x9efaa16e
		IL_011e: beq IL_024a

		IL_0123: ldloc.2
		IL_0124: ldc.i4 -1595207928 // 0xa0eb0f08
		IL_0129: beq IL_0220

		IL_012e: br IL_0517

		IL_0133: ldloc.2
		IL_0134: ldc.i4 -1497080443 // 0xa6c45d85
		IL_0139: beq IL_020b

		IL_013e: ldloc.2
		IL_013f: ldc.i4 -1471413475 // 0xa84c031d
		IL_0144: beq IL_0289

		IL_0149: br IL_0517

		IL_014e: ldloc.2
		IL_014f: ldc.i4 -1008299482 // 0xc3e69226
		IL_0154: bgt.un.s IL_017c

		IL_0156: ldloc.2
		IL_0157: ldc.i4 -1172149291 // 0xba226bd5
		IL_015c: beq IL_01e1

		IL_0161: ldloc.2
		IL_0162: ldc.i4 -1024663725 // 0xc2ecdf53
		IL_0167: beq IL_0235

		IL_016c: ldloc.2
		IL_016d: ldc.i4 -1008299482 // 0xc3e69226
		IL_0172: beq IL_03c4

		IL_0177: br IL_0517

		IL_017c: ldloc.2
		IL_017d: ldc.i4 -879216991 // 0xcb9836a1
		IL_0182: bgt.un.s IL_019c

		IL_0184: ldloc.2
		IL_0185: ldc.i4 -929786563 // 0xc894953d
		IL_018a: beq IL_029e

		IL_018f: ldloc.2
		IL_0190: ldc.i4 -879216991 // 0xcb9836a1
		IL_0195: beq.s IL_01cc

		IL_0197: br IL_0517

		IL_019c: ldloc.2
		IL_019d: ldc.i4 -298852002 // 0xee2fe15e
		IL_01a2: beq IL_0307

		IL_01a7: ldloc.2
		IL_01a8: ldc.i4 -206502776 // 0xf3b10488
		IL_01ad: beq IL_0274

		IL_01b2: br IL_0517

		IL_01b7: ldarg.0
		IL_01b8: ldstr "int"
		IL_01bd: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_01c2: brtrue IL_03ee

		IL_01c7: br IL_0517

		IL_01cc: ldarg.0
		IL_01cd: ldstr "uint"
		IL_01d2: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_01d7: brtrue IL_03f9

		IL_01dc: br IL_0517

		IL_01e1: ldarg.0
		IL_01e2: ldstr "short"
		IL_01e7: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_01ec: brtrue IL_0404

		IL_01f1: br IL_0517

		IL_01f6: ldarg.0
		IL_01f7: ldstr "ushort"
		IL_01fc: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0201: brtrue IL_040f

		IL_0206: br IL_0517

		IL_020b: ldarg.0
		IL_020c: ldstr "float"
		IL_0211: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0216: brtrue IL_041a

		IL_021b: br IL_0517

		IL_0220: ldarg.0
		IL_0221: ldstr "double"
		IL_0226: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_022b: brtrue IL_0425

		IL_0230: br IL_0517

		IL_0235: ldarg.0
		IL_0236: ldstr "long"
		IL_023b: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0240: brtrue IL_0430

		IL_0245: br IL_0517

		IL_024a: ldarg.0
		IL_024b: ldstr "ulong"
		IL_0250: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0255: brtrue IL_043b

		IL_025a: br IL_0517

		IL_025f: ldarg.0
		IL_0260: ldstr "byte"
		IL_0265: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_026a: brtrue IL_0446

		IL_026f: br IL_0517

		IL_0274: ldarg.0
		IL_0275: ldstr "sbyte"
		IL_027a: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_027f: brtrue IL_0451

		IL_0284: br IL_0517

		IL_0289: ldarg.0
		IL_028a: ldstr "char"
		IL_028f: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0294: brtrue IL_045c

		IL_0299: br IL_0517

		IL_029e: ldarg.0
		IL_029f: ldstr "bool"
		IL_02a4: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_02a9: brtrue IL_0467

		IL_02ae: br IL_0517

		IL_02b3: ldarg.0
		IL_02b4: ldstr "decimal"
		IL_02b9: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_02be: brtrue IL_0472

		IL_02c3: br IL_0517

		IL_02c8: ldarg.0
		IL_02c9: ldstr "string"
		IL_02ce: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_02d3: brtrue IL_047d

		IL_02d8: br IL_0517

		IL_02dd: ldarg.0
		IL_02de: ldstr "int?"
		IL_02e3: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_02e8: brtrue IL_0488

		IL_02ed: br IL_0517

		IL_02f2: ldarg.0
		IL_02f3: ldstr "uint?"
		IL_02f8: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_02fd: brtrue IL_0493

		IL_0302: br IL_0517

		IL_0307: ldarg.0
		IL_0308: ldstr "short?"
		IL_030d: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0312: brtrue IL_049e

		IL_0317: br IL_0517

		IL_031c: ldarg.0
		IL_031d: ldstr "ushort?"
		IL_0322: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0327: brtrue IL_04a9

		IL_032c: br IL_0517

		IL_0331: ldarg.0
		IL_0332: ldstr "float?"
		IL_0337: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_033c: brtrue IL_04b4

		IL_0341: br IL_0517

		IL_0346: ldarg.0
		IL_0347: ldstr "double?"
		IL_034c: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0351: brtrue IL_04bf

		IL_0356: br IL_0517

		IL_035b: ldarg.0
		IL_035c: ldstr "long?"
		IL_0361: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0366: brtrue IL_04ca

		IL_036b: br IL_0517

		IL_0370: ldarg.0
		IL_0371: ldstr "ulong?"
		IL_0376: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_037b: brtrue IL_04d5

		IL_0380: br IL_0517

		IL_0385: ldarg.0
		IL_0386: ldstr "byte?"
		IL_038b: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_0390: brtrue IL_04e0

		IL_0395: br IL_0517

		IL_039a: ldarg.0
		IL_039b: ldstr "sbyte?"
		IL_03a0: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_03a5: brtrue IL_04eb

		IL_03aa: br IL_0517

		IL_03af: ldarg.0
		IL_03b0: ldstr "char?"
		IL_03b5: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_03ba: brtrue IL_04f6

		IL_03bf: br IL_0517

		IL_03c4: ldarg.0
		IL_03c5: ldstr "bool?"
		IL_03ca: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_03cf: brtrue IL_0501

		IL_03d4: br IL_0517

		IL_03d9: ldarg.0
		IL_03da: ldstr "decimal?"
		IL_03df: call bool [System.Runtime]System.String::op_Equality(string, string)
		IL_03e4: brtrue IL_050c

		IL_03e9: br IL_0517

		IL_03ee: ldtoken [System.Runtime]System.Int32
		IL_03f3: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_03f8: ret

		IL_03f9: ldtoken [System.Runtime]System.UInt32
		IL_03fe: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0403: ret

		IL_0404: ldtoken [System.Runtime]System.Int16
		IL_0409: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_040e: ret

		IL_040f: ldtoken [System.Runtime]System.UInt16
		IL_0414: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0419: ret

		IL_041a: ldtoken [System.Runtime]System.Single
		IL_041f: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0424: ret

		IL_0425: ldtoken [System.Runtime]System.Double
		IL_042a: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_042f: ret

		IL_0430: ldtoken [System.Runtime]System.Int64
		IL_0435: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_043a: ret

		IL_043b: ldtoken [System.Runtime]System.UInt64
		IL_0440: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0445: ret

		IL_0446: ldtoken [System.Runtime]System.Byte
		IL_044b: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0450: ret

		IL_0451: ldtoken [System.Runtime]System.SByte
		IL_0456: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_045b: ret

		IL_045c: ldtoken [System.Runtime]System.Char
		IL_0461: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0466: ret

		IL_0467: ldtoken [System.Runtime]System.Boolean
		IL_046c: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0471: ret

		IL_0472: ldtoken [System.Runtime]System.Decimal
		IL_0477: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_047c: ret

		IL_047d: ldtoken [System.Runtime]System.String
		IL_0482: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0487: ret

		IL_0488: ldtoken valuetype [System.Runtime]System.Nullable`1<int32>
		IL_048d: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0492: ret

		IL_0493: ldtoken valuetype [System.Runtime]System.Nullable`1<uint32>
		IL_0498: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_049d: ret

		IL_049e: ldtoken valuetype [System.Runtime]System.Nullable`1<int16>
		IL_04a3: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04a8: ret

		IL_04a9: ldtoken valuetype [System.Runtime]System.Nullable`1<uint16>
		IL_04ae: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04b3: ret

		IL_04b4: ldtoken valuetype [System.Runtime]System.Nullable`1<float32>
		IL_04b9: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04be: ret

		IL_04bf: ldtoken valuetype [System.Runtime]System.Nullable`1<float64>
		IL_04c4: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04c9: ret

		IL_04ca: ldtoken valuetype [System.Runtime]System.Nullable`1<int64>
		IL_04cf: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04d4: ret

		IL_04d5: ldtoken valuetype [System.Runtime]System.Nullable`1<uint64>
		IL_04da: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04df: ret

		IL_04e0: ldtoken valuetype [System.Runtime]System.Nullable`1<uint8>
		IL_04e5: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04ea: ret

		IL_04eb: ldtoken valuetype [System.Runtime]System.Nullable`1<int8>
		IL_04f0: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_04f5: ret

		IL_04f6: ldtoken valuetype [System.Runtime]System.Nullable`1<char>
		IL_04fb: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0500: ret

		IL_0501: ldtoken valuetype [System.Runtime]System.Nullable`1<bool>
		IL_0506: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_050b: ret

		IL_050c: ldtoken valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime]System.Decimal>
		IL_0511: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0516: ret

		IL_0517: ldtoken Verse.GenTypes
		IL_051c: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0521: callvirt instance class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Type::get_Assembly()
		IL_0526: ldarg.0
		IL_0527: ldc.i4.0
		IL_0528: ldc.i4.1
		IL_0529: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.Assembly::GetType(string, bool, bool)
		IL_052e: stloc.0
		IL_052f: ldloc.0
		IL_0530: ldnull
		IL_0531: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0536: brfalse.s IL_053a

		IL_0538: ldloc.0
		IL_0539: ret

		IL_053a: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly> Verse.GenTypes::get_AllActiveAssemblies()
		IL_053f: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly>::GetEnumerator()
		IL_0544: stloc.3
		.try
		{
			IL_0545: br.s IL_0567
			// loop start (head: IL_0567)
				IL_0547: ldloc.3
				IL_0548: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class [System.Runtime]System.Reflection.Assembly>::get_Current()
				IL_054d: ldarg.0
				IL_054e: ldc.i4.0
				IL_054f: ldc.i4.1
				IL_0550: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.Assembly::GetType(string, bool, bool)
				IL_0555: stloc.s 4
				IL_0557: ldloc.s 4
				IL_0559: ldnull
				IL_055a: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
				IL_055f: brfalse.s IL_0567

				IL_0561: ldloc.s 4
				IL_0563: stloc.s 5
				IL_0565: leave.s IL_0591

				IL_0567: ldloc.3
				IL_0568: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_056d: brtrue.s IL_0547
			// end loop

			IL_056f: leave.s IL_057b
		} // end .try
		finally
		{
			IL_0571: ldloc.3
			IL_0572: brfalse.s IL_057a

			IL_0574: ldloc.3
			IL_0575: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_057a: endfinally
		} // end handler

		IL_057b: ldarg.0
		IL_057c: ldc.i4.0
		IL_057d: ldc.i4.1
		IL_057e: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetType(string, bool, bool)
		IL_0583: stloc.1
		IL_0584: ldloc.1
		IL_0585: ldnull
		IL_0586: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_058b: brfalse.s IL_058f

		IL_058d: ldloc.1
		IL_058e: ret

		IL_058f: ldnull
		IL_0590: ret

		IL_0591: ldloc.s 5
		IL_0593: ret
	} // end of method GenTypes::GetTypeInAnyAssemblyRaw

	.method public hidebysig static 
		string GetTypeNameWithoutIgnoredNamespaces (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x287e8
		// Header size: 1
		// Code size: 47 (0x2f)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: callvirt instance bool [System.Runtime]System.Type::get_IsGenericType()
		IL_0006: brfalse.s IL_000f

		IL_0008: ldarg.0
		IL_0009: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_000e: ret

		IL_000f: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.GenTypes::IgnoredNamespaceNames
		IL_0014: ldarg.0
		IL_0015: callvirt instance string [System.Runtime]System.Type::get_Namespace()
		IL_001a: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Contains(!0)
		IL_001f: brfalse.s IL_0028

		IL_0021: ldarg.0
		IL_0022: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
		IL_0027: ret

		IL_0028: ldarg.0
		IL_0029: callvirt instance string [System.Runtime]System.Type::get_FullName()
		IL_002e: ret
	} // end of method GenTypes::GetTypeNameWithoutIgnoredNamespaces

	.method public hidebysig static 
		bool IsCustomType (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		// Method begins at RVA 0x28818
		// Header size: 12
		// Code size: 55 (0x37)
		.maxstack 2
		.locals init (
			[0] string
		)

		IL_0000: ldarg.0
		IL_0001: callvirt instance string [System.Runtime]System.Type::get_Namespace()
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: brfalse.s IL_0035

		IL_000a: ldloc.0
		IL_000b: ldstr "System"
		IL_0010: callvirt instance bool [System.Runtime]System.String::StartsWith(string)
		IL_0015: brtrue.s IL_0033

		IL_0017: ldloc.0
		IL_0018: ldstr "UnityEngine"
		IL_001d: callvirt instance bool [System.Runtime]System.String::StartsWith(string)
		IL_0022: brtrue.s IL_0033

		IL_0024: ldloc.0
		IL_0025: ldstr "Steamworks"
		IL_002a: callvirt instance bool [System.Runtime]System.String::StartsWith(string)
		IL_002f: ldc.i4.0
		IL_0030: ceq
		IL_0032: ret

		IL_0033: ldc.i4.0
		IL_0034: ret

		IL_0035: ldc.i4.1
		IL_0036: ret
	} // end of method GenTypes::IsCustomType

	.method public hidebysig static 
		bool Isnt<T> (
			object obj
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2885b
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: isinst !!T
		IL_0006: ldnull
		IL_0007: cgt.un
		IL_0009: ldc.i4.0
		IL_000a: ceq
		IL_000c: ret
	} // end of method GenTypes::Isnt

	.method public hidebysig static 
		bool Isnt<class T> (
			object obj,
			[out] !!T& casted
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x28869
		// Header size: 1
		// Code size: 32 (0x20)
		.maxstack 8

		IL_0000: ldarg.1
		IL_0001: ldarg.0
		IL_0002: isinst !!T
		IL_0007: unbox.any !!T
		IL_000c: stobj !!T
		IL_0011: ldarg.1
		IL_0012: ldobj !!T
		IL_0017: box !!T
		IL_001c: ldnull
		IL_001d: ceq
		IL_001f: ret
	} // end of method GenTypes::Isnt

	.method public hidebysig static 
		bool IsSealedWithCache (
			class [System.Runtime]System.Type 'type'
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2888c
		// Header size: 12
		// Code size: 72 (0x48)
		.maxstack 4
		.locals init (
			[0] class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>,
			[1] bool,
			[2] bool,
			[3] bool,
			[4] bool
		)

		IL_0000: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSealedCache
		IL_0005: stloc.0
		IL_0006: ldc.i4.0
		IL_0007: stloc.1
		.try
		{
			IL_0008: ldloc.0
			IL_0009: ldloca.s 1
			IL_000b: call void [System.Threading]System.Threading.Monitor::Enter(object, bool&)
			IL_0010: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSealedCache
			IL_0015: ldarg.0
			IL_0016: ldloca.s 2
			IL_0018: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::TryGetValue(!0, !1&)
			IL_001d: brfalse.s IL_0023

			IL_001f: ldloc.2
			IL_0020: stloc.3
			IL_0021: leave.s IL_0046

			IL_0023: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSealedCache
			IL_0028: ldarg.0
			IL_0029: ldarg.0
			IL_002a: callvirt instance bool [System.Runtime]System.Type::get_IsSealed()
			IL_002f: dup
			IL_0030: stloc.s 4
			IL_0032: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::set_Item(!0, !1)
			IL_0037: ldloc.s 4
			IL_0039: stloc.3
			IL_003a: leave.s IL_0046
		} // end .try
		finally
		{
			IL_003c: ldloc.1
			IL_003d: brfalse.s IL_0045

			IL_003f: ldloc.0
			IL_0040: call void [System.Threading]System.Threading.Monitor::Exit(object)

			IL_0045: endfinally
		} // end handler

		IL_0046: ldloc.3
		IL_0047: ret
	} // end of method GenTypes::IsSealedWithCache

	.method public hidebysig static 
		bool IsMethodOverriden (
			class [System.Runtime]System.Type 'type',
			string 'method'
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x288f0
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Type::GetMethod(string)
		IL_0007: call bool Verse.GenTypes::IsOverriden(class [System.Runtime]System.Reflection.MethodInfo)
		IL_000c: ret
	} // end of method GenTypes::IsMethodOverriden

	.method public hidebysig static 
		bool IsOverriden (
			class [System.Runtime]System.Reflection.MethodInfo 'method'
		) cil managed noinlining 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.ExtensionAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x288fe
		// Header size: 1
		// Code size: 33 (0x21)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: callvirt instance bool [System.Runtime]System.Reflection.MethodBase::get_IsVirtual()
		IL_0006: brfalse.s IL_001f

		IL_0008: ldarg.0
		IL_0009: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MemberInfo::get_DeclaringType()
		IL_000e: ldarg.0
		IL_000f: callvirt instance class [System.Runtime]System.Reflection.MethodInfo [System.Runtime]System.Reflection.MethodInfo::GetBaseDefinition()
		IL_0014: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Reflection.MemberInfo::get_DeclaringType()
		IL_0019: call bool [System.Runtime]System.Type::op_Inequality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_001e: ret

		IL_001f: ldc.i4.0
		IL_0020: ret
	} // end of method GenTypes::IsOverriden

	.method public hidebysig specialname rtspecialname static 
		void .cctor () cil managed noinlining 
	{
		// Method begins at RVA 0x28920
		// Header size: 12
		// Code size: 316 (0x13c)
		.maxstack 3

		IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.HashSet`1<string>::.ctor()
		IL_0005: dup
		IL_0006: ldstr "RimWorld"
		IL_000b: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0010: pop
		IL_0011: dup
		IL_0012: ldstr "Verse"
		IL_0017: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_001c: pop
		IL_001d: dup
		IL_001e: ldstr "LudeonTK"
		IL_0023: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0028: pop
		IL_0029: dup
		IL_002a: ldstr "Verse.AI"
		IL_002f: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0034: pop
		IL_0035: dup
		IL_0036: ldstr "Verse.AI.Group"
		IL_003b: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0040: pop
		IL_0041: dup
		IL_0042: ldstr "Verse.Sound"
		IL_0047: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_004c: pop
		IL_004d: dup
		IL_004e: ldstr "Verse.Grammar"
		IL_0053: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0058: pop
		IL_0059: dup
		IL_005a: ldstr "RimWorld.Planet"
		IL_005f: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0064: pop
		IL_0065: dup
		IL_0066: ldstr "RimWorld.BaseGen"
		IL_006b: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0070: pop
		IL_0071: dup
		IL_0072: ldstr "RimWorld.QuestGen"
		IL_0077: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_007c: pop
		IL_007d: dup
		IL_007e: ldstr "RimWorld.SketchGen"
		IL_0083: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0088: pop
		IL_0089: dup
		IL_008a: ldstr "System"
		IL_008f: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
		IL_0094: pop
		IL_0095: stsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> Verse.GenTypes::IgnoredNamespaceNames
		IL_009a: newobj instance void class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type>::.ctor()
		IL_009f: stsfld class [System.Collections]System.Collections.Generic.HashSet`1<class [System.Runtime]System.Type> Verse.GenTypes::tmpAllTypesHashSet
		IL_00a4: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::.ctor()
		IL_00a9: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedTypesWithAttribute
		IL_00ae: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::.ctor()
		IL_00b3: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclasses
		IL_00b8: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::.ctor()
		IL_00bd: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedSubclassesNonAbstract
		IL_00c2: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>>::.ctor()
		IL_00c7: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type>> Verse.GenTypes::cachedAssignableNonAbstract
		IL_00cc: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type>::.ctor()
		IL_00d1: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class [System.Runtime]System.Type> Verse.GenTypes::typesInIgnoredNamespacesByName
		IL_00d6: ldc.i4.0
		IL_00d7: stsfld bool Verse.GenTypes::initializedTypesInIgnoredNamespaces
		IL_00dc: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<valuetype Verse.GenTypes/TypeCacheKey>::get_Default()
		IL_00e1: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<valuetype Verse.GenTypes/TypeCacheKey, class [System.Runtime]System.Type>::.ctor(class [System.Runtime]System.Collections.Generic.IEqualityComparer`1<!0>)
		IL_00e6: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<valuetype Verse.GenTypes/TypeCacheKey, class [System.Runtime]System.Type> Verse.GenTypes::typeCache
		IL_00eb: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::.ctor()
		IL_00f0: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::hasFlagsAttributeCache
		IL_00f5: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::.ctor()
		IL_00fa: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isListCache
		IL_00ff: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::.ctor()
		IL_0104: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isDictionaryCache
		IL_0109: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::.ctor()
		IL_010e: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSlateRefCache
		IL_0113: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::.ctor()
		IL_0118: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isListHashSetOrDictionaryCached
		IL_011d: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::.ctor()
		IL_0122: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isDefCache
		IL_0127: newobj instance void [System.Runtime]System.Object::.ctor()
		IL_012c: stsfld object Verse.GenTypes::isDefCacheLock
		IL_0131: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool>::.ctor()
		IL_0136: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<class [System.Runtime]System.Type, bool> Verse.GenTypes::isSealedCache
		IL_013b: ret
	} // end of method GenTypes::.cctor

	// Properties
	.property class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly> AllActiveAssemblies()
	{
		.get class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [System.Runtime]System.Reflection.Assembly> Verse.GenTypes::get_AllActiveAssemblies()
	}
	.property class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> AllTypes()
	{
		.get class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Type> Verse.GenTypes::get_AllTypes()
	}

} // end of class Verse.GenTypes
