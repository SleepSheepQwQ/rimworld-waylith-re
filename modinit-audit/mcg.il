// IL code: PortUI
.class public auto ansi abstract sealed beforefieldinit PortUI.Mods.ModCrashGuard
	extends [System.Runtime]System.Object
{
	// Nested Types
	.class nested public auto ansi sealed beforefieldinit Failure
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.IEquatable`1<class PortUI.Mods.ModCrashGuard/Failure>
	{
		// Fields
		.field private initonly string '<Package>k__BackingField'
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.field private initonly string '<Name>k__BackingField'
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.field private initonly string '<Phase>k__BackingField'
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.field private initonly string '<Details>k__BackingField'
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				string Package,
				string Name,
				string Phase,
				string Details
			) cil managed 
		{
			// Method begins at RVA 0x123d7
			// Header size: 1
			// Code size: 36 (0x24)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_0007: ldarg.0
			IL_0008: ldarg.2
			IL_0009: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_000e: ldarg.0
			IL_000f: ldarg.3
			IL_0010: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_0015: ldarg.0
			IL_0016: ldarg.s Details
			IL_0018: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_001d: ldarg.0
			IL_001e: call instance void [System.Runtime]System.Object::.ctor()
			IL_0023: ret
		} // end of method Failure::.ctor

		.method private hidebysig specialname 
			instance class [System.Runtime]System.Type get_EqualityContract () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 01 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x123fc
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: ldtoken PortUI.Mods.ModCrashGuard/Failure
			IL_0005: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_000a: ret
		} // end of method Failure::get_EqualityContract

		.method public hidebysig specialname 
			instance string get_Package () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12408
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_0006: ret
		} // end of method Failure::get_Package

		.method public hidebysig specialname 
			instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) set_Package (
				string 'value'
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12410
			// Header size: 1
			// Code size: 8 (0x8)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_0007: ret
		} // end of method Failure::set_Package

		.method public hidebysig specialname 
			instance string get_Name () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12419
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_0006: ret
		} // end of method Failure::get_Name

		.method public hidebysig specialname 
			instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) set_Name (
				string 'value'
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12421
			// Header size: 1
			// Code size: 8 (0x8)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_0007: ret
		} // end of method Failure::set_Name

		.method public hidebysig specialname 
			instance string get_Phase () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x1242a
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_0006: ret
		} // end of method Failure::get_Phase

		.method public hidebysig specialname 
			instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) set_Phase (
				string 'value'
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12432
			// Header size: 1
			// Code size: 8 (0x8)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_0007: ret
		} // end of method Failure::set_Phase

		.method public hidebysig specialname 
			instance string get_Details () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x1243b
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_0006: ret
		} // end of method Failure::get_Details

		.method public hidebysig specialname 
			instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) set_Details (
				string 'value'
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12443
			// Header size: 1
			// Code size: 8 (0x8)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_0007: ret
		} // end of method Failure::set_Details

		.method public hidebysig virtual 
			instance string ToString () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 01 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x1244c
			// Header size: 12
			// Code size: 64 (0x40)
			.maxstack 2
			.locals init (
				[0] class [System.Runtime]System.Text.StringBuilder
			)

			IL_0000: newobj instance void [System.Runtime]System.Text.StringBuilder::.ctor()
			IL_0005: stloc.0
			IL_0006: ldloc.0
			IL_0007: ldstr "Failure"
			IL_000c: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
			IL_0011: pop
			IL_0012: ldloc.0
			IL_0013: ldstr " { "
			IL_0018: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
			IL_001d: pop
			IL_001e: ldarg.0
			IL_001f: ldloc.0
			IL_0020: call instance bool PortUI.Mods.ModCrashGuard/Failure::PrintMembers(class [System.Runtime]System.Text.StringBuilder)
			IL_0025: brfalse.s IL_0030

			IL_0027: ldloc.0
			IL_0028: ldc.i4.s 32
			IL_002a: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
			IL_002f: pop

			IL_0030: ldloc.0
			IL_0031: ldc.i4.s 125
			IL_0033: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
			IL_0038: pop
			IL_0039: ldloc.0
			IL_003a: callvirt instance string [System.Runtime]System.Object::ToString()
			IL_003f: ret
		} // end of method Failure::ToString

		.method private hidebysig 
			instance bool PrintMembers (
				class [System.Runtime]System.Text.StringBuilder builder
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 01 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12498
			// Header size: 12
			// Code size: 107 (0x6b)
			.maxstack 2

			IL_0000: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack()
			IL_0005: ldarg.1
			IL_0006: ldstr "Package = "
			IL_000b: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
			IL_0010: pop
			IL_0011: ldarg.1
			IL_0012: ldarg.0
			IL_0013: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
			IL_0018: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(object)
			IL_001d: pop
			IL_001e: ldarg.1
			IL_001f: ldstr ", Name = "
			IL_0024: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
			IL_0029: pop
			IL_002a: ldarg.1
			IL_002b: ldarg.0
			IL_002c: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Name()
			IL_0031: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(object)
			IL_0036: pop
			IL_0037: ldarg.1
			IL_0038: ldstr ", Phase = "
			IL_003d: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
			IL_0042: pop
			IL_0043: ldarg.1
			IL_0044: ldarg.0
			IL_0045: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Phase()
			IL_004a: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(object)
			IL_004f: pop
			IL_0050: ldarg.1
			IL_0051: ldstr ", Details = "
			IL_0056: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
			IL_005b: pop
			IL_005c: ldarg.1
			IL_005d: ldarg.0
			IL_005e: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Details()
			IL_0063: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(object)
			IL_0068: pop
			IL_0069: ldc.i4.1
			IL_006a: ret
		} // end of method Failure::PrintMembers

		.method public hidebysig specialname static 
			bool op_Inequality (
				class PortUI.Mods.ModCrashGuard/Failure left,
				class PortUI.Mods.ModCrashGuard/Failure right
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 02 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x1250f
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: call bool PortUI.Mods.ModCrashGuard/Failure::op_Equality(class PortUI.Mods.ModCrashGuard/Failure, class PortUI.Mods.ModCrashGuard/Failure)
			IL_0007: ldc.i4.0
			IL_0008: ceq
			IL_000a: ret
		} // end of method Failure::op_Inequality

		.method public hidebysig specialname static 
			bool op_Equality (
				class PortUI.Mods.ModCrashGuard/Failure left,
				class PortUI.Mods.ModCrashGuard/Failure right
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 02 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x1251b
			// Header size: 1
			// Code size: 19 (0x13)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: beq.s IL_0011

			IL_0004: ldarg.0
			IL_0005: brfalse.s IL_000f

			IL_0007: ldarg.0
			IL_0008: ldarg.1
			IL_0009: callvirt instance bool PortUI.Mods.ModCrashGuard/Failure::Equals(class PortUI.Mods.ModCrashGuard/Failure)
			IL_000e: ret

			IL_000f: ldc.i4.0
			IL_0010: ret

			IL_0011: ldc.i4.1
			IL_0012: ret
		} // end of method Failure::op_Equality

		.method public hidebysig virtual 
			instance int32 GetHashCode () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12530
			// Header size: 12
			// Code size: 109 (0x6d)
			.maxstack 3

			IL_0000: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<class [System.Runtime]System.Type>::get_Default()
			IL_0005: ldarg.0
			IL_0006: call instance class [System.Runtime]System.Type PortUI.Mods.ModCrashGuard/Failure::get_EqualityContract()
			IL_000b: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<class [System.Runtime]System.Type>::GetHashCode(!0)
			IL_0010: ldc.i4 -1521134295 // 0xa5555529
			IL_0015: mul
			IL_0016: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_001b: ldarg.0
			IL_001c: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_0021: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::GetHashCode(!0)
			IL_0026: add
			IL_0027: ldc.i4 -1521134295 // 0xa5555529
			IL_002c: mul
			IL_002d: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_0032: ldarg.0
			IL_0033: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_0038: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::GetHashCode(!0)
			IL_003d: add
			IL_003e: ldc.i4 -1521134295 // 0xa5555529
			IL_0043: mul
			IL_0044: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_0049: ldarg.0
			IL_004a: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_004f: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::GetHashCode(!0)
			IL_0054: add
			IL_0055: ldc.i4 -1521134295 // 0xa5555529
			IL_005a: mul
			IL_005b: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_0060: ldarg.0
			IL_0061: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_0066: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::GetHashCode(!0)
			IL_006b: add
			IL_006c: ret
		} // end of method Failure::GetHashCode

		.method public hidebysig virtual 
			instance bool Equals (
				object obj
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 02 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x125a9
			// Header size: 1
			// Code size: 13 (0xd)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: isinst PortUI.Mods.ModCrashGuard/Failure
			IL_0007: call instance bool PortUI.Mods.ModCrashGuard/Failure::Equals(class PortUI.Mods.ModCrashGuard/Failure)
			IL_000c: ret
		} // end of method Failure::Equals

		.method public final hidebysig newslot virtual 
			instance bool Equals (
				class PortUI.Mods.ModCrashGuard/Failure other
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 02 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x125b8
			// Header size: 12
			// Code size: 125 (0x7d)
			.maxstack 3

			IL_0000: ldarg.0
			IL_0001: ldarg.1
			IL_0002: beq.s IL_007b

			IL_0004: ldarg.1
			IL_0005: brfalse.s IL_0079

			IL_0007: ldarg.0
			IL_0008: call instance class [System.Runtime]System.Type PortUI.Mods.ModCrashGuard/Failure::get_EqualityContract()
			IL_000d: ldarg.1
			IL_000e: callvirt instance class [System.Runtime]System.Type PortUI.Mods.ModCrashGuard/Failure::get_EqualityContract()
			IL_0013: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
			IL_0018: brfalse.s IL_0079

			IL_001a: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_001f: ldarg.0
			IL_0020: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_0025: ldarg.1
			IL_0026: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_002b: callvirt instance bool class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::Equals(!0, !0)
			IL_0030: brfalse.s IL_0079

			IL_0032: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_0037: ldarg.0
			IL_0038: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_003d: ldarg.1
			IL_003e: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_0043: callvirt instance bool class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::Equals(!0, !0)
			IL_0048: brfalse.s IL_0079

			IL_004a: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_004f: ldarg.0
			IL_0050: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_0055: ldarg.1
			IL_0056: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_005b: callvirt instance bool class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::Equals(!0, !0)
			IL_0060: brfalse.s IL_0079

			IL_0062: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::get_Default()
			IL_0067: ldarg.0
			IL_0068: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_006d: ldarg.1
			IL_006e: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_0073: callvirt instance bool class [System.Collections]System.Collections.Generic.EqualityComparer`1<string>::Equals(!0, !0)
			IL_0078: ret

			IL_0079: ldc.i4.0
			IL_007a: ret

			IL_007b: ldc.i4.1
			IL_007c: ret
		} // end of method Failure::Equals

		.method public hidebysig 
			instance class PortUI.Mods.ModCrashGuard/Failure '<Clone>$' () cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 01 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12641
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: newobj instance void PortUI.Mods.ModCrashGuard/Failure::.ctor(class PortUI.Mods.ModCrashGuard/Failure)
			IL_0006: ret
		} // end of method Failure::'<Clone>$'

		.method private hidebysig specialname rtspecialname 
			instance void .ctor (
				class PortUI.Mods.ModCrashGuard/Failure original
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			.param [1]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
					01 00 01 00 00
				)
			// Method begins at RVA 0x12649
			// Header size: 1
			// Code size: 55 (0x37)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_000d: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Package>k__BackingField'
			IL_0012: ldarg.0
			IL_0013: ldarg.1
			IL_0014: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_0019: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Name>k__BackingField'
			IL_001e: ldarg.0
			IL_001f: ldarg.1
			IL_0020: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_0025: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Phase>k__BackingField'
			IL_002a: ldarg.0
			IL_002b: ldarg.1
			IL_002c: ldfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_0031: stfld string PortUI.Mods.ModCrashGuard/Failure::'<Details>k__BackingField'
			IL_0036: ret
		} // end of method Failure::.ctor

		.method public hidebysig 
			instance void Deconstruct (
				[out] string& Package,
				[out] string& Name,
				[out] string& Phase,
				[out] string& Details
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12681
			// Header size: 1
			// Code size: 34 (0x22)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldarg.0
			IL_0002: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
			IL_0007: stind.ref
			IL_0008: ldarg.2
			IL_0009: ldarg.0
			IL_000a: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Name()
			IL_000f: stind.ref
			IL_0010: ldarg.3
			IL_0011: ldarg.0
			IL_0012: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Phase()
			IL_0017: stind.ref
			IL_0018: ldarg.s Details
			IL_001a: ldarg.0
			IL_001b: call instance string PortUI.Mods.ModCrashGuard/Failure::get_Details()
			IL_0020: stind.ref
			IL_0021: ret
		} // end of method Failure::Deconstruct

		// Properties
		.property instance class [System.Runtime]System.Type EqualityContract()
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
				01 00 01 00 00
			)
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
				01 00 00 00
			)
			.get instance class [System.Runtime]System.Type PortUI.Mods.ModCrashGuard/Failure::get_EqualityContract()
		}
		.property instance string Package()
		{
			.get instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
			.set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) PortUI.Mods.ModCrashGuard/Failure::set_Package(string)
		}
		.property instance string Name()
		{
			.get instance string PortUI.Mods.ModCrashGuard/Failure::get_Name()
			.set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) PortUI.Mods.ModCrashGuard/Failure::set_Name(string)
		}
		.property instance string Phase()
		{
			.get instance string PortUI.Mods.ModCrashGuard/Failure::get_Phase()
			.set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) PortUI.Mods.ModCrashGuard/Failure::set_Phase(string)
		}
		.property instance string Details()
		{
			.get instance string PortUI.Mods.ModCrashGuard/Failure::get_Details()
			.set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) PortUI.Mods.ModCrashGuard/Failure::set_Details(string)
		}

	} // end of class Failure

	.class nested private auto ansi sealed beforefieldinit GuiState
		extends [System.Runtime]System.Object
	{
		// Fields
		.field assembly class [UnityStubs]UnityStubs.Gui.IGuiBackend Backend
		.field assembly int32 Groups
		.field assembly valuetype [UnityStubs]UnityEngine.Color Color
		.field assembly valuetype [UnityStubs]UnityEngine.Color Content
		.field assembly valuetype [UnityStubs]UnityEngine.Color Background
		.field assembly bool Enabled
		.field assembly bool Wrap
		.field assembly valuetype ['Assembly-CSharp']Verse.GameFont Font
		.field assembly valuetype [UnityStubs]UnityEngine.TextAnchor Anchor
		.field assembly valuetype [UnityStubs]UnityEngine.Matrix4x4 Matrix

		// Methods
		.method assembly hidebysig static 
			class PortUI.Mods.ModCrashGuard/GuiState Capture () cil managed 
		{
			// Method begins at RVA 0x126a4
			// Header size: 12
			// Code size: 128 (0x80)
			.maxstack 4

			IL_0000: newobj instance void PortUI.Mods.ModCrashGuard/GuiState::.ctor()
			IL_0005: dup
			IL_0006: call class [UnityStubs]UnityStubs.Gui.IGuiBackend [UnityStubs]UnityStubs.Gui.GuiBackend::get_Current()
			IL_000b: stfld class [UnityStubs]UnityStubs.Gui.IGuiBackend PortUI.Mods.ModCrashGuard/GuiState::Backend
			IL_0010: dup
			IL_0011: call class [UnityStubs]UnityStubs.Gui.IGuiBackend [UnityStubs]UnityStubs.Gui.GuiBackend::get_Current()
			IL_0016: dup
			IL_0017: brtrue.s IL_001d

			IL_0019: pop
			IL_001a: ldc.i4.0
			IL_001b: br.s IL_0022

			IL_001d: callvirt instance int32 [UnityStubs]UnityStubs.Gui.IGuiBackend::get_GroupCount()

			IL_0022: stfld int32 PortUI.Mods.ModCrashGuard/GuiState::Groups
			IL_0027: dup
			IL_0028: call valuetype [UnityStubs]UnityEngine.Color [UnityStubs]UnityEngine.GUI::get_color()
			IL_002d: stfld valuetype [UnityStubs]UnityEngine.Color PortUI.Mods.ModCrashGuard/GuiState::Color
			IL_0032: dup
			IL_0033: call valuetype [UnityStubs]UnityEngine.Color [UnityStubs]UnityEngine.GUI::get_contentColor()
			IL_0038: stfld valuetype [UnityStubs]UnityEngine.Color PortUI.Mods.ModCrashGuard/GuiState::Content
			IL_003d: dup
			IL_003e: call valuetype [UnityStubs]UnityEngine.Color [UnityStubs]UnityEngine.GUI::get_backgroundColor()
			IL_0043: stfld valuetype [UnityStubs]UnityEngine.Color PortUI.Mods.ModCrashGuard/GuiState::Background
			IL_0048: dup
			IL_0049: call bool [UnityStubs]UnityEngine.GUI::get_enabled()
			IL_004e: stfld bool PortUI.Mods.ModCrashGuard/GuiState::Enabled
			IL_0053: dup
			IL_0054: call bool ['Assembly-CSharp']Verse.Text::get_WordWrap()
			IL_0059: stfld bool PortUI.Mods.ModCrashGuard/GuiState::Wrap
			IL_005e: dup
			IL_005f: call valuetype ['Assembly-CSharp']Verse.GameFont ['Assembly-CSharp']Verse.Text::get_Font()
			IL_0064: stfld valuetype ['Assembly-CSharp']Verse.GameFont PortUI.Mods.ModCrashGuard/GuiState::Font
			IL_0069: dup
			IL_006a: call valuetype [UnityStubs]UnityEngine.TextAnchor ['Assembly-CSharp']Verse.Text::get_Anchor()
			IL_006f: stfld valuetype [UnityStubs]UnityEngine.TextAnchor PortUI.Mods.ModCrashGuard/GuiState::Anchor
			IL_0074: dup
			IL_0075: call valuetype [UnityStubs]UnityEngine.Matrix4x4 [UnityStubs]UnityEngine.GUI::get_matrix()
			IL_007a: stfld valuetype [UnityStubs]UnityEngine.Matrix4x4 PortUI.Mods.ModCrashGuard/GuiState::Matrix
			IL_007f: ret
		} // end of method GuiState::Capture

		.method assembly hidebysig 
			instance void Restore () cil managed 
		{
			// Method begins at RVA 0x12730
			// Header size: 12
			// Code size: 129 (0x81)
			.maxstack 2

			IL_0000: ldarg.0
			IL_0001: ldfld class [UnityStubs]UnityStubs.Gui.IGuiBackend PortUI.Mods.ModCrashGuard/GuiState::Backend
			IL_0006: brfalse.s IL_0028

			IL_0008: br.s IL_0015
			// loop start (head: IL_0015)
				IL_000a: ldarg.0
				IL_000b: ldfld class [UnityStubs]UnityStubs.Gui.IGuiBackend PortUI.Mods.ModCrashGuard/GuiState::Backend
				IL_0010: callvirt instance void [UnityStubs]UnityStubs.Gui.IGuiBackend::PopGroup()

				IL_0015: ldarg.0
				IL_0016: ldfld class [UnityStubs]UnityStubs.Gui.IGuiBackend PortUI.Mods.ModCrashGuard/GuiState::Backend
				IL_001b: callvirt instance int32 [UnityStubs]UnityStubs.Gui.IGuiBackend::get_GroupCount()
				IL_0020: ldarg.0
				IL_0021: ldfld int32 PortUI.Mods.ModCrashGuard/GuiState::Groups
				IL_0026: bgt.s IL_000a
			// end loop

			IL_0028: ldarg.0
			IL_0029: ldfld valuetype [UnityStubs]UnityEngine.Matrix4x4 PortUI.Mods.ModCrashGuard/GuiState::Matrix
			IL_002e: call void [UnityStubs]UnityEngine.GUI::set_matrix(valuetype [UnityStubs]UnityEngine.Matrix4x4)
			IL_0033: ldarg.0
			IL_0034: ldfld valuetype [UnityStubs]UnityEngine.Color PortUI.Mods.ModCrashGuard/GuiState::Color
			IL_0039: call void [UnityStubs]UnityEngine.GUI::set_color(valuetype [UnityStubs]UnityEngine.Color)
			IL_003e: ldarg.0
			IL_003f: ldfld valuetype [UnityStubs]UnityEngine.Color PortUI.Mods.ModCrashGuard/GuiState::Content
			IL_0044: call void [UnityStubs]UnityEngine.GUI::set_contentColor(valuetype [UnityStubs]UnityEngine.Color)
			IL_0049: ldarg.0
			IL_004a: ldfld valuetype [UnityStubs]UnityEngine.Color PortUI.Mods.ModCrashGuard/GuiState::Background
			IL_004f: call void [UnityStubs]UnityEngine.GUI::set_backgroundColor(valuetype [UnityStubs]UnityEngine.Color)
			IL_0054: ldarg.0
			IL_0055: ldfld bool PortUI.Mods.ModCrashGuard/GuiState::Enabled
			IL_005a: call void [UnityStubs]UnityEngine.GUI::set_enabled(bool)
			IL_005f: ldarg.0
			IL_0060: ldfld bool PortUI.Mods.ModCrashGuard/GuiState::Wrap
			IL_0065: call void ['Assembly-CSharp']Verse.Text::set_WordWrap(bool)
			IL_006a: ldarg.0
			IL_006b: ldfld valuetype ['Assembly-CSharp']Verse.GameFont PortUI.Mods.ModCrashGuard/GuiState::Font
			IL_0070: call void ['Assembly-CSharp']Verse.Text::set_Font(valuetype ['Assembly-CSharp']Verse.GameFont)
			IL_0075: ldarg.0
			IL_0076: ldfld valuetype [UnityStubs]UnityEngine.TextAnchor PortUI.Mods.ModCrashGuard/GuiState::Anchor
			IL_007b: call void ['Assembly-CSharp']Verse.Text::set_Anchor(valuetype [UnityStubs]UnityEngine.TextAnchor)
			IL_0080: ret
		} // end of method GuiState::Restore

		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x127bd
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method GuiState::.ctor

	} // end of class GuiState

	.class nested private auto ansi sealed beforefieldinit SaveState
		extends [System.Runtime]System.Object
	{
		// Fields
		.field assembly string File
		.field assembly string Backup
		.field assembly string Package
		.field assembly string Name
		.field assembly bool Existed
		.field assembly valuetype ['Assembly-CSharp']Verse.LoadSaveMode BeforeMode

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x127c5
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method SaveState::.ctor

	} // end of class SaveState

	.class nested public auto ansi sealed beforefieldinit FailureWindow
		extends ['Assembly-CSharp']Verse.Window
	{
		// Fields
		.field private initonly class PortUI.Mods.ModCrashGuard/Failure failure
		.field private valuetype [UnityStubs]UnityEngine.Vector2 scroll

		// Methods
		.method public hidebysig specialname virtual 
			instance valuetype [UnityStubs]UnityEngine.Vector2 get_InitialSize () cil managed 
		{
			// Method begins at RVA 0x127cd
			// Header size: 1
			// Code size: 44 (0x2c)
			.maxstack 8

			IL_0000: ldc.i4 820
			IL_0005: ldsfld int32 ['Assembly-CSharp']Verse.UI::screenWidth
			IL_000a: ldc.i4.s 24
			IL_000c: sub
			IL_000d: call int32 [UnityStubs]UnityEngine.Mathf::Min(int32, int32)
			IL_0012: conv.r4
			IL_0013: ldc.i4 620
			IL_0018: ldsfld int32 ['Assembly-CSharp']Verse.UI::screenHeight
			IL_001d: ldc.i4.s 24
			IL_001f: sub
			IL_0020: call int32 [UnityStubs]UnityEngine.Mathf::Min(int32, int32)
			IL_0025: conv.r4
			IL_0026: newobj instance void [UnityStubs]UnityEngine.Vector2::.ctor(float32, float32)
			IL_002b: ret
		} // end of method FailureWindow::get_InitialSize

		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				class PortUI.Mods.ModCrashGuard/Failure failure
			) cil managed 
		{
			// Method begins at RVA 0x127fa
			// Header size: 1
			// Code size: 36 (0x24)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldnull
			IL_0002: call instance void ['Assembly-CSharp']Verse.Window::.ctor(class ['Assembly-CSharp']Verse.IWindowDrawing)
			IL_0007: ldarg.0
			IL_0008: ldarg.1
			IL_0009: stfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_000e: ldarg.0
			IL_000f: ldc.i4.1
			IL_0010: stfld bool ['Assembly-CSharp']Verse.Window::doCloseX
			IL_0015: ldarg.0
			IL_0016: ldc.i4.1
			IL_0017: stfld bool ['Assembly-CSharp']Verse.Window::forcePause
			IL_001c: ldarg.0
			IL_001d: ldc.i4.1
			IL_001e: stfld bool ['Assembly-CSharp']Verse.Window::absorbInputAroundWindow
			IL_0023: ret
		} // end of method FailureWindow::.ctor

		.method public hidebysig virtual 
			instance void DoWindowContents (
				valuetype [UnityStubs]UnityEngine.Rect rect
			) cil managed 
		{
			// Method begins at RVA 0x12820
			// Header size: 12
			// Code size: 881 (0x371)
			.maxstack 6
			.locals init (
				[0] bool,
				[1] valuetype ['Assembly-CSharp']Verse.GameFont,
				[2] string,
				[3] float32,
				[4] valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>,
				[5] string
			)

			IL_0000: call bool PortUI.LegacyMobileControls::get_Russian()
			IL_0005: stloc.0
			IL_0006: call valuetype ['Assembly-CSharp']Verse.GameFont ['Assembly-CSharp']Verse.Text::get_Font()
			IL_000b: stloc.1
			IL_000c: ldc.i4.2
			IL_000d: call void ['Assembly-CSharp']Verse.Text::set_Font(valuetype ['Assembly-CSharp']Verse.GameFont)
			IL_0012: ldc.r4 0.0
			IL_0017: ldc.r4 0.0
			IL_001c: ldarga.s rect
			IL_001e: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_0023: ldc.r4 36
			IL_0028: sub
			IL_0029: ldc.r4 40
			IL_002e: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
			IL_0033: ldarg.0
			IL_0034: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_0039: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Phase()
			IL_003e: ldstr "Отчёт"
			IL_0043: callvirt instance bool [System.Runtime]System.String::Contains(string)
			IL_0048: brtrue.s IL_0072

			IL_004a: ldarg.0
			IL_004b: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_0050: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Phase()
			IL_0055: ldstr "Проверка"
			IL_005a: callvirt instance bool [System.Runtime]System.String::Contains(string)
			IL_005f: brtrue.s IL_0072

			IL_0061: ldloc.0
			IL_0062: brtrue.s IL_006b

			IL_0064: ldstr "Mod error"
			IL_0069: br.s IL_0081

			IL_006b: ldstr "Ошибка мода"
			IL_0070: br.s IL_0081

			IL_0072: ldloc.0
			IL_0073: brtrue.s IL_007c

			IL_0075: ldstr "Mod compatibility"
			IL_007a: br.s IL_0081

			IL_007c: ldstr "Совместимость модов"

			IL_0081: call void ['Assembly-CSharp']Verse.Widgets::Label(valuetype [UnityStubs]UnityEngine.Rect, string)
			IL_0086: ldc.i4.1
			IL_0087: call void ['Assembly-CSharp']Verse.Text::set_Font(valuetype ['Assembly-CSharp']Verse.GameFont)
			IL_008c: ldc.r4 0.0
			IL_0091: ldc.r4 44
			IL_0096: ldarga.s rect
			IL_0098: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_009d: ldc.r4 70
			IL_00a2: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
			IL_00a7: ldc.i4.5
			IL_00a8: newarr [System.Runtime]System.String
			IL_00ad: dup
			IL_00ae: ldc.i4.0
			IL_00af: ldarg.0
			IL_00b0: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_00b5: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Name()
			IL_00ba: stelem.ref
			IL_00bb: dup
			IL_00bc: ldc.i4.1
			IL_00bd: ldstr " ["
			IL_00c2: stelem.ref
			IL_00c3: dup
			IL_00c4: ldc.i4.2
			IL_00c5: ldarg.0
			IL_00c6: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_00cb: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
			IL_00d0: stelem.ref
			IL_00d1: dup
			IL_00d2: ldc.i4.3
			IL_00d3: ldstr "]\n"
			IL_00d8: stelem.ref
			IL_00d9: dup
			IL_00da: ldc.i4.4
			IL_00db: ldarg.0
			IL_00dc: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_00e1: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Phase()
			IL_00e6: stelem.ref
			IL_00e7: call string [System.Runtime]System.String::Concat(string[])
			IL_00ec: call void ['Assembly-CSharp']Verse.Widgets::Label(valuetype [UnityStubs]UnityEngine.Rect, string)
			IL_00f1: ldarg.0
			IL_00f2: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_00f7: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Details()
			IL_00fc: callvirt instance int32 [System.Runtime]System.String::get_Length()
			IL_0101: ldc.i4 16000
			IL_0106: bgt.s IL_0115

			IL_0108: ldarg.0
			IL_0109: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_010e: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Details()
			IL_0113: br.s IL_012b

			IL_0115: ldarg.0
			IL_0116: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_011b: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Details()
			IL_0120: ldc.i4.0
			IL_0121: ldc.i4 16000
			IL_0126: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)

			IL_012b: stloc.2
			IL_012c: ldloc.2
			IL_012d: ldarga.s rect
			IL_012f: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_0134: ldc.r4 20
			IL_0139: sub
			IL_013a: call float32 ['Assembly-CSharp']Verse.Text::CalcHeight(string, float32)
			IL_013f: stloc.3
			IL_0140: ldc.r4 0.0
			IL_0145: ldc.r4 118
			IL_014a: ldarga.s rect
			IL_014c: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_0151: ldarga.s rect
			IL_0153: call instance float32 [UnityStubs]UnityEngine.Rect::get_height()
			IL_0158: ldc.r4 244
			IL_015d: sub
			IL_015e: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
			IL_0163: ldarg.0
			IL_0164: ldflda valuetype [UnityStubs]UnityEngine.Vector2 PortUI.Mods.ModCrashGuard/FailureWindow::scroll
			IL_0169: ldc.r4 0.0
			IL_016e: ldc.r4 0.0
			IL_0173: ldarga.s rect
			IL_0175: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_017a: ldc.r4 20
			IL_017f: sub
			IL_0180: ldloc.3
			IL_0181: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
			IL_0186: ldc.i4.1
			IL_0187: call void ['Assembly-CSharp']Verse.Widgets::BeginScrollView(valuetype [UnityStubs]UnityEngine.Rect, valuetype [UnityStubs]UnityEngine.Vector2&, valuetype [UnityStubs]UnityEngine.Rect, bool)
			IL_018c: ldc.r4 0.0
			IL_0191: ldc.r4 0.0
			IL_0196: ldarga.s rect
			IL_0198: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_019d: ldc.r4 20
			IL_01a2: sub
			IL_01a3: ldloc.3
			IL_01a4: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
			IL_01a9: ldloc.2
			IL_01aa: call void ['Assembly-CSharp']Verse.Widgets::Label(valuetype [UnityStubs]UnityEngine.Rect, string)
			IL_01af: call void ['Assembly-CSharp']Verse.Widgets::EndScrollView()
			IL_01b4: ldc.r4 0.0
			IL_01b9: ldarga.s rect
			IL_01bb: call instance float32 [UnityStubs]UnityEngine.Rect::get_height()
			IL_01c0: ldc.r4 116
			IL_01c5: sub
			IL_01c6: ldarga.s rect
			IL_01c8: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_01cd: ldc.r4 50
			IL_01d2: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
			IL_01d7: ldloc.0
			IL_01d8: brtrue.s IL_01e1

			IL_01da: ldstr "Copy report"
			IL_01df: br.s IL_01e6

			IL_01e1: ldstr "Скопировать отчёт"

			IL_01e6: ldc.i4.1
			IL_01e7: ldc.i4.1
			IL_01e8: ldc.i4.1
			IL_01e9: ldloca.s 4
			IL_01eb: initobj valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>
			IL_01f1: ldloc.s 4
			IL_01f3: call bool ['Assembly-CSharp']Verse.Widgets::ButtonText(valuetype [UnityStubs]UnityEngine.Rect, string, bool, bool, bool, valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>)
			IL_01f8: brfalse.s IL_025a

			IL_01fa: ldc.i4.7
			IL_01fb: newarr [System.Runtime]System.String
			IL_0200: dup
			IL_0201: ldc.i4.0
			IL_0202: ldarg.0
			IL_0203: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_0208: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Name()
			IL_020d: stelem.ref
			IL_020e: dup
			IL_020f: ldc.i4.1
			IL_0210: ldstr " ["
			IL_0215: stelem.ref
			IL_0216: dup
			IL_0217: ldc.i4.2
			IL_0218: ldarg.0
			IL_0219: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_021e: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
			IL_0223: stelem.ref
			IL_0224: dup
			IL_0225: ldc.i4.3
			IL_0226: ldstr "]\n"
			IL_022b: stelem.ref
			IL_022c: dup
			IL_022d: ldc.i4.4
			IL_022e: ldarg.0
			IL_022f: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_0234: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Phase()
			IL_0239: stelem.ref
			IL_023a: dup
			IL_023b: ldc.i4.5
			IL_023c: ldstr "\n"
			IL_0241: stelem.ref
			IL_0242: dup
			IL_0243: ldc.i4.6
			IL_0244: ldarg.0
			IL_0245: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_024a: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Details()
			IL_024f: stelem.ref
			IL_0250: call string [System.Runtime]System.String::Concat(string[])
			IL_0255: call void PortUI.Mods.ModCrashGuard/FailureWindow::Copy(string)

			IL_025a: ldarg.0
			IL_025b: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_0260: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
			IL_0265: call bool [System.Runtime]System.String::IsNullOrWhiteSpace(string)
			IL_026a: brtrue IL_036a

			IL_026f: ldarg.0
			IL_0270: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
			IL_0275: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
			IL_027a: ldstr "ludeon."
			IL_027f: ldc.i4.5
			IL_0280: callvirt instance bool [System.Runtime]System.String::StartsWith(string, valuetype [System.Runtime]System.StringComparison)
			IL_0285: brtrue IL_036a

			IL_028a: ldc.r4 0.0
			IL_028f: ldarga.s rect
			IL_0291: call instance float32 [UnityStubs]UnityEngine.Rect::get_height()
			IL_0296: ldc.r4 58
			IL_029b: sub
			IL_029c: ldarga.s rect
			IL_029e: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
			IL_02a3: ldc.r4 50
			IL_02a8: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
			IL_02ad: ldloc.0
			IL_02ae: brtrue.s IL_02b7

			IL_02b0: ldstr "Disable mod for next launch"
			IL_02b5: br.s IL_02bc

			IL_02b7: ldstr "Отключить мод для следующего запуска"

			IL_02bc: ldc.i4.1
			IL_02bd: ldc.i4.1
			IL_02be: ldc.i4.1
			IL_02bf: ldloca.s 4
			IL_02c1: initobj valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>
			IL_02c7: ldloc.s 4
			IL_02c9: call bool ['Assembly-CSharp']Verse.Widgets::ButtonText(valuetype [UnityStubs]UnityEngine.Rect, string, bool, bool, bool, valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>)
			IL_02ce: brfalse IL_036a
			.try
			{
				IL_02d3: ldstr "Ports1de.ModConfig"
				IL_02d8: call object [System.Runtime]System.AppContext::GetData(string)
				IL_02dd: isinst [System.Runtime]System.String
				IL_02e2: stloc.s 5
				IL_02e4: ldloc.s 5
				IL_02e6: brtrue.s IL_02f3

				IL_02e8: ldstr "Mod config path unavailable"
				IL_02ed: newobj instance void [System.Runtime]System.InvalidOperationException::.ctor(string)
				IL_02f2: throw

				IL_02f3: ldloc.s 5
				IL_02f5: ldstr ".before-mobile-mod-bridge"
				IL_02fa: call string [System.Runtime]System.String::Concat(string, string)
				IL_02ff: call bool [System.Runtime]System.IO.File::Exists(string)
				IL_0304: brtrue.s IL_0322

				IL_0306: ldloc.s 5
				IL_0308: call bool [System.Runtime]System.IO.File::Exists(string)
				IL_030d: brfalse.s IL_0322

				IL_030f: ldloc.s 5
				IL_0311: ldloc.s 5
				IL_0313: ldstr ".before-mobile-mod-bridge"
				IL_0318: call string [System.Runtime]System.String::Concat(string, string)
				IL_031d: call void [System.Runtime]System.IO.File::Copy(string, string)

				IL_0322: ldloc.s 5
				IL_0324: ldarg.0
				IL_0325: ldfld class PortUI.Mods.ModCrashGuard/Failure PortUI.Mods.ModCrashGuard/FailureWindow::failure
				IL_032a: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Package()
				IL_032f: call bool [ModCompatibility]Ports1de.ModCompatibility.ModCatalog::Disable(string, string)
				IL_0334: pop
				IL_0335: ldloc.0
				IL_0336: brtrue.s IL_033f

				IL_0338: ldstr "The mod will be disabled next launch. Close and reopen the app."
				IL_033d: br.s IL_0344

				IL_033f: ldstr "Мод будет отключён при следующем запуске. Закрой и снова открой приложение."

				IL_0344: ldsfld class ['Assembly-CSharp']Verse.MessageTypeDef ['Assembly-CSharp']RimWorld.MessageTypeDefOf::TaskCompletion
				IL_0349: ldc.i4.0
				IL_034a: call void ['Assembly-CSharp']Verse.Messages::Message(string, class ['Assembly-CSharp']Verse.MessageTypeDef, bool)
				IL_034f: ldarg.0
				IL_0350: ldc.i4.1
				IL_0351: callvirt instance void ['Assembly-CSharp']Verse.Window::Close(bool)
				IL_0356: leave.s IL_036a
			} // end .try
			catch [System.Runtime]System.Exception
			{
				IL_0358: callvirt instance string [System.Runtime]System.Exception::get_Message()
				IL_035d: ldsfld class ['Assembly-CSharp']Verse.MessageTypeDef ['Assembly-CSharp']RimWorld.MessageTypeDefOf::RejectInput
				IL_0362: ldc.i4.0
				IL_0363: call void ['Assembly-CSharp']Verse.Messages::Message(string, class ['Assembly-CSharp']Verse.MessageTypeDef, bool)
				IL_0368: leave.s IL_036a
			} // end handler

			IL_036a: ldloc.1
			IL_036b: call void ['Assembly-CSharp']Verse.Text::set_Font(valuetype ['Assembly-CSharp']Verse.GameFont)
			IL_0370: ret
		} // end of method FailureWindow::DoWindowContents

		.method private hidebysig static 
			void Copy (
				string text
			) cil managed 
		{
			// Method begins at RVA 0x12bb0
			// Header size: 12
			// Code size: 34 (0x22)
			.maxstack 2
			.locals init (
				[0] class [System.Runtime]System.Action`1<string>
			)

			IL_0000: ldstr "Ports1de.CopyText"
			IL_0005: call object [System.Runtime]System.AppContext::GetData(string)
			IL_000a: isinst class [System.Runtime]System.Action`1<string>
			IL_000f: stloc.0
			IL_0010: ldloc.0
			IL_0011: brfalse.s IL_001b

			IL_0013: ldloc.0
			IL_0014: ldarg.0
			IL_0015: callvirt instance void class [System.Runtime]System.Action`1<string>::Invoke(!0)
			IL_001a: ret

			IL_001b: ldarg.0
			IL_001c: call void [UnityStubs]UnityEngine.GUIUtility::set_systemCopyBuffer(string)
			IL_0021: ret
		} // end of method FailureWindow::Copy

		// Properties
		.property instance valuetype [UnityStubs]UnityEngine.Vector2 InitialSize()
		{
			.get instance valuetype [UnityStubs]UnityEngine.Vector2 PortUI.Mods.ModCrashGuard/FailureWindow::get_InitialSize()
		}

	} // end of class FailureWindow

	.class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass16_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public string modIdentifier
		.field public string modHandleName

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x12bde
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method '<>c__DisplayClass16_0'::.ctor

		.method assembly hidebysig 
			instance bool '<SavePrefix>b__0' (
				class ['Assembly-CSharp']Verse.Mod m
			) cil managed 
		{
			// Method begins at RVA 0x12be8
			// Header size: 12
			// Code size: 114 (0x72)
			.maxstack 3

			IL_0000: ldarg.1
			IL_0001: callvirt instance class ['Assembly-CSharp']Verse.ModContentPack ['Assembly-CSharp']Verse.Mod::get_Content()
			IL_0006: brfalse.s IL_0070

			IL_0008: ldarg.1
			IL_0009: callvirt instance class ['Assembly-CSharp']Verse.ModContentPack ['Assembly-CSharp']Verse.Mod::get_Content()
			IL_000e: callvirt instance string ['Assembly-CSharp']Verse.ModContentPack::get_PackageId()
			IL_0013: ldarg.0
			IL_0014: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modIdentifier
			IL_0019: ldc.i4.5
			IL_001a: callvirt instance bool [System.Runtime]System.String::Equals(string, valuetype [System.Runtime]System.StringComparison)
			IL_001f: brtrue.s IL_003f

			IL_0021: ldarg.1
			IL_0022: callvirt instance class ['Assembly-CSharp']Verse.ModContentPack ['Assembly-CSharp']Verse.Mod::get_Content()
			IL_0027: callvirt instance string ['Assembly-CSharp']Verse.ModContentPack::get_RootDir()
			IL_002c: call string [System.Runtime]System.IO.Path::GetFileName(string)
			IL_0031: ldarg.0
			IL_0032: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modIdentifier
			IL_0037: ldc.i4.5
			IL_0038: callvirt instance bool [System.Runtime]System.String::Equals(string, valuetype [System.Runtime]System.StringComparison)
			IL_003d: brfalse.s IL_0070

			IL_003f: ldarg.1
			IL_0040: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_0045: callvirt instance string [System.Runtime]System.Reflection.MemberInfo::get_Name()
			IL_004a: ldarg.0
			IL_004b: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modHandleName
			IL_0050: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_0055: brtrue.s IL_006e

			IL_0057: ldarg.1
			IL_0058: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
			IL_005d: callvirt instance string [System.Runtime]System.Type::get_FullName()
			IL_0062: ldarg.0
			IL_0063: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modHandleName
			IL_0068: call bool [System.Runtime]System.String::op_Equality(string, string)
			IL_006d: ret

			IL_006e: ldc.i4.1
			IL_006f: ret

			IL_0070: ldc.i4.0
			IL_0071: ret
		} // end of method '<>c__DisplayClass16_0'::'<SavePrefix>b__0'

	} // end of class <>c__DisplayClass16_0

	.class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass19_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class [System.Runtime]System.Type 'type'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x12c66
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method '<>c__DisplayClass19_0'::.ctor

		.method assembly hidebysig 
			instance bool '<RunInitializer>b__0' (
				class ['Assembly-CSharp']Verse.ModContentPack m
			) cil managed 
		{
			// Method begins at RVA 0x12c6e
			// Header size: 1
			// Code size: 28 (0x1c)
			.maxstack 8

			IL_0000: ldarg.1
			IL_0001: ldfld class ['Assembly-CSharp']Verse.ModAssemblyHandler ['Assembly-CSharp']Verse.ModContentPack::assemblies
			IL_0006: ldfld class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly> ['Assembly-CSharp']Verse.ModAssemblyHandler::loadedAssemblies
			IL_000b: ldarg.0
			IL_000c: ldfld class [System.Runtime]System.Type PortUI.Mods.ModCrashGuard/'<>c__DisplayClass19_0'::'type'
			IL_0011: callvirt instance class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Type::get_Assembly()
			IL_0016: callvirt instance bool class [System.Collections]System.Collections.Generic.List`1<class [System.Runtime]System.Reflection.Assembly>::Contains(!0)
			IL_001b: ret
		} // end of method '<>c__DisplayClass19_0'::'<RunInitializer>b__0'

	} // end of class <>c__DisplayClass19_0

	.class nested private auto ansi sealed beforefieldinit '<Initializers>d__18'
		extends [System.Runtime]System.Object
		implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction>,
		           [System.Runtime]System.Collections.IEnumerable,
		           class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction>,
		           [System.Runtime]System.Collections.IEnumerator,
		           [System.Runtime]System.IDisposable
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field private int32 '<>1__state'
		.field private class ['0Harmony']HarmonyLib.CodeInstruction '<>2__current'
		.field private int32 '<>l__initialThreadId'
		.field private class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> source
		.field public class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> '<>3__source'
		.field private class [System.Runtime]System.Reflection.MethodInfo '<original>5__2'
		.field private class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> '<>7__wrap2'

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor (
				int32 '<>1__state'
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			// Method begins at RVA 0x12c8b
			// Header size: 1
			// Code size: 25 (0x19)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ldarg.0
			IL_0007: ldarg.1
			IL_0008: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
			IL_000d: ldarg.0
			IL_000e: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0013: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>l__initialThreadId'
			IL_0018: ret
		} // end of method '<Initializers>d__18'::.ctor

		.method private final hidebysig newslot virtual 
			instance void System.IDisposable.Dispose () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.IDisposable::Dispose()
			// Method begins at RVA 0x12ca8
			// Header size: 12
			// Code size: 49 (0x31)
			.maxstack 2
			.locals init (
				[0] int32
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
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
				IL_0014: call instance void PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>m__Finally1'()
				IL_0019: endfinally
			} // end handler

			IL_001a: ldarg.0
			IL_001b: ldnull
			IL_001c: stfld class [System.Runtime]System.Reflection.MethodInfo PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<original>5__2'
			IL_0021: ldarg.0
			IL_0022: ldnull
			IL_0023: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>7__wrap2'
			IL_0028: ldarg.0
			IL_0029: ldc.i4.s -2
			IL_002b: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
			IL_0030: ret
		} // end of method '<Initializers>d__18'::System.IDisposable.Dispose

		.method private final hidebysig newslot virtual 
			instance bool MoveNext () cil managed 
		{
			.override method instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
			// Method begins at RVA 0x12cf8
			// Header size: 12
			// Code size: 234 (0xea)
			.maxstack 7
			.locals init (
				[0] bool,
				[1] int32,
				[2] class ['0Harmony']HarmonyLib.CodeInstruction
			)

			.try
			{
				IL_0000: ldarg.0
				IL_0001: ldfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
				IL_0006: stloc.1
				IL_0007: ldloc.1
				IL_0008: brfalse.s IL_0018

				IL_000a: ldloc.1
				IL_000b: ldc.i4.1
				IL_000c: beq IL_00bb

				IL_0011: ldc.i4.0
				IL_0012: stloc.0
				IL_0013: leave IL_00e8

				IL_0018: ldarg.0
				IL_0019: ldc.i4.m1
				IL_001a: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
				IL_001f: ldarg.0
				IL_0020: ldtoken [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers
				IL_0025: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
				IL_002a: ldstr "RunClassConstructor"
				IL_002f: ldc.i4.1
				IL_0030: newarr [System.Runtime]System.Type
				IL_0035: dup
				IL_0036: ldc.i4.0
				IL_0037: ldtoken [System.Runtime]System.RuntimeTypeHandle
				IL_003c: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
				IL_0041: stelem.ref
				IL_0042: ldnull
				IL_0043: call class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.AccessTools::Method(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[], class [System.Runtime]System.Type[])
				IL_0048: stfld class [System.Runtime]System.Reflection.MethodInfo PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<original>5__2'
				IL_004d: ldarg.0
				IL_004e: ldarg.0
				IL_004f: ldfld class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::source
				IL_0054: callvirt instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction>::GetEnumerator()
				IL_0059: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>7__wrap2'
				IL_005e: ldarg.0
				IL_005f: ldc.i4.s -3
				IL_0061: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
				IL_0066: br.s IL_00c3

				IL_0068: ldarg.0
				IL_0069: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>7__wrap2'
				IL_006e: callvirt instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction>::get_Current()
				IL_0073: stloc.2
				IL_0074: ldloc.2
				IL_0075: ldarg.0
				IL_0076: ldfld class [System.Runtime]System.Reflection.MethodInfo PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<original>5__2'
				IL_007b: call bool ['0Harmony']HarmonyLib.CodeInstructionExtensions::Calls(class ['0Harmony']HarmonyLib.CodeInstruction, class [System.Runtime]System.Reflection.MethodInfo)
				IL_0080: brfalse.s IL_00a9

				IL_0082: ldloc.2
				IL_0083: ldsfld valuetype [System.Reflection.Primitives]System.Reflection.Emit.OpCode [System.Reflection.Primitives]System.Reflection.Emit.OpCodes::Call
				IL_0088: stfld valuetype [System.Reflection.Primitives]System.Reflection.Emit.OpCode ['0Harmony']HarmonyLib.CodeInstruction::opcode
				IL_008d: ldloc.2
				IL_008e: ldtoken PortUI.Mods.ModCrashGuard
				IL_0093: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
				IL_0098: ldstr "RunInitializer"
				IL_009d: ldnull
				IL_009e: ldnull
				IL_009f: call class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.AccessTools::Method(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[], class [System.Runtime]System.Type[])
				IL_00a4: stfld object ['0Harmony']HarmonyLib.CodeInstruction::operand

				IL_00a9: ldarg.0
				IL_00aa: ldloc.2
				IL_00ab: stfld class ['0Harmony']HarmonyLib.CodeInstruction PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>2__current'
				IL_00b0: ldarg.0
				IL_00b1: ldc.i4.1
				IL_00b2: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
				IL_00b7: ldc.i4.1
				IL_00b8: stloc.0
				IL_00b9: leave.s IL_00e8

				IL_00bb: ldarg.0
				IL_00bc: ldc.i4.s -3
				IL_00be: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'

				IL_00c3: ldarg.0
				IL_00c4: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>7__wrap2'
				IL_00c9: callvirt instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
				IL_00ce: brtrue.s IL_0068

				IL_00d0: ldarg.0
				IL_00d1: call instance void PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>m__Finally1'()
				IL_00d6: ldarg.0
				IL_00d7: ldnull
				IL_00d8: stfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>7__wrap2'
				IL_00dd: ldc.i4.0
				IL_00de: stloc.0
				IL_00df: leave.s IL_00e8
			} // end .try
			fault
			{
				IL_00e1: ldarg.0
				IL_00e2: call instance void PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::System.IDisposable.Dispose()
				IL_00e7: endfinally
			} // end handler

			IL_00e8: ldloc.0
			IL_00e9: ret
		} // end of method '<Initializers>d__18'::MoveNext

		.method private hidebysig 
			instance void '<>m__Finally1' () cil managed 
		{
			// Method begins at RVA 0x12e00
			// Header size: 1
			// Code size: 27 (0x1b)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldc.i4.m1
			IL_0002: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
			IL_0007: ldarg.0
			IL_0008: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>7__wrap2'
			IL_000d: brfalse.s IL_001a

			IL_000f: ldarg.0
			IL_0010: ldfld class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>7__wrap2'
			IL_0015: callvirt instance void [System.Runtime]System.IDisposable::Dispose()

			IL_001a: ret
		} // end of method '<Initializers>d__18'::'<>m__Finally1'

		.method private final hidebysig specialname newslot virtual 
			instance class ['0Harmony']HarmonyLib.CodeInstruction 'System.Collections.Generic.IEnumerator<HarmonyLib.CodeInstruction>.get_Current' () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction>::get_Current()
			// Method begins at RVA 0x12e1c
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class ['0Harmony']HarmonyLib.CodeInstruction PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>2__current'
			IL_0006: ret
		} // end of method '<Initializers>d__18'::'System.Collections.Generic.IEnumerator<HarmonyLib.CodeInstruction>.get_Current'

		.method private final hidebysig newslot virtual 
			instance void System.Collections.IEnumerator.Reset () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance void [System.Runtime]System.Collections.IEnumerator::Reset()
			// Method begins at RVA 0x12e24
			// Header size: 1
			// Code size: 6 (0x6)
			.maxstack 8

			IL_0000: newobj instance void [System.Runtime]System.NotSupportedException::.ctor()
			IL_0005: throw
		} // end of method '<Initializers>d__18'::System.Collections.IEnumerator.Reset

		.method private final hidebysig specialname newslot virtual 
			instance object System.Collections.IEnumerator.get_Current () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance object [System.Runtime]System.Collections.IEnumerator::get_Current()
			// Method begins at RVA 0x12e2b
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class ['0Harmony']HarmonyLib.CodeInstruction PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>2__current'
			IL_0006: ret
		} // end of method '<Initializers>d__18'::System.Collections.IEnumerator.get_Current

		.method private final hidebysig newslot virtual 
			instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> 'System.Collections.Generic.IEnumerable<HarmonyLib.CodeInstruction>.GetEnumerator' () cil managed 
		{
			.custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = (
				01 00 00 00
			)
			.override method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction>::GetEnumerator()
			.param [0]
				.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = (
					01 00 02 00 00 00 01 00 00 00
				)
			// Method begins at RVA 0x12e34
			// Header size: 12
			// Code size: 55 (0x37)
			.maxstack 2
			.locals init (
				[0] class PortUI.Mods.ModCrashGuard/'<Initializers>d__18'
			)

			IL_0000: ldarg.0
			IL_0001: ldfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
			IL_0006: ldc.i4.s -2
			IL_0008: bne.un.s IL_0022

			IL_000a: ldarg.0
			IL_000b: ldfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>l__initialThreadId'
			IL_0010: call int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
			IL_0015: bne.un.s IL_0022

			IL_0017: ldarg.0
			IL_0018: ldc.i4.0
			IL_0019: stfld int32 PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>1__state'
			IL_001e: ldarg.0
			IL_001f: stloc.0
			IL_0020: br.s IL_0029

			IL_0022: ldc.i4.0
			IL_0023: newobj instance void PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::.ctor(int32)
			IL_0028: stloc.0

			IL_0029: ldloc.0
			IL_002a: ldarg.0
			IL_002b: ldfld class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>3__source'
			IL_0030: stfld class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::source
			IL_0035: ldloc.0
			IL_0036: ret
		} // end of method '<Initializers>d__18'::'System.Collections.Generic.IEnumerable<HarmonyLib.CodeInstruction>.GetEnumerator'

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
			// Method begins at RVA 0x12e77
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'System.Collections.Generic.IEnumerable<HarmonyLib.CodeInstruction>.GetEnumerator'()
			IL_0006: ret
		} // end of method '<Initializers>d__18'::System.Collections.IEnumerable.GetEnumerator

		// Properties
		.property instance class ['0Harmony']HarmonyLib.CodeInstruction 'System.Collections.Generic.IEnumerator<HarmonyLib.CodeInstruction>.Current'()
		{
			.get instance class ['0Harmony']HarmonyLib.CodeInstruction PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'System.Collections.Generic.IEnumerator<HarmonyLib.CodeInstruction>.get_Current'()
		}
		.property instance object System.Collections.IEnumerator.Current()
		{
			.get instance object PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::System.Collections.IEnumerator.get_Current()
		}

	} // end of class <Initializers>d__18


	// Fields
	.field private static initonly class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure> pending
	.field private static initonly class [System.Collections]System.Collections.Generic.HashSet`1<string> reported
	.field private static initonly class [System.Collections]System.Collections.Generic.Dictionary`2<string, class PortUI.Mods.ModCrashGuard/Failure> settingsFailures
	.field private static bool startupNotice

	// Methods
	.method private hidebysig static 
		string Package (
			class ['Assembly-CSharp']Verse.Mod mod
		) cil managed 
	{
		// Method begins at RVA 0xcc08
		// Header size: 12
		// Code size: 65 (0x41)
		.maxstack 2

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0006

		IL_0003: ldnull
		IL_0004: br.s IL_0018

		IL_0006: ldarg.0
		IL_0007: call instance class ['Assembly-CSharp']Verse.ModContentPack ['Assembly-CSharp']Verse.Mod::get_Content()
		IL_000c: dup
		IL_000d: brtrue.s IL_0013

		IL_000f: pop
		IL_0010: ldnull
		IL_0011: br.s IL_0018

		IL_0013: call instance string ['Assembly-CSharp']Verse.ModContentPack::get_PackageId()

		IL_0018: dup
		IL_0019: brtrue.s IL_0040

		IL_001b: pop
		IL_001c: ldarg.0
		IL_001d: brtrue.s IL_0022

		IL_001f: ldnull
		IL_0020: br.s IL_0037

		IL_0022: ldarg.0
		IL_0023: call instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
		IL_0028: callvirt instance class [System.Runtime]System.Reflection.Assembly [System.Runtime]System.Type::get_Assembly()
		IL_002d: callvirt instance class [System.Runtime]System.Reflection.AssemblyName [System.Runtime]System.Reflection.Assembly::GetName()
		IL_0032: callvirt instance string [System.Runtime]System.Reflection.AssemblyName::get_Name()

		IL_0037: dup
		IL_0038: brtrue.s IL_0040

		IL_003a: pop
		IL_003b: ldstr "unknown"

		IL_0040: ret
	} // end of method ModCrashGuard::Package

	.method private hidebysig static 
		string Name (
			class ['Assembly-CSharp']Verse.Mod mod
		) cil managed 
	{
		// Method begins at RVA 0xcc55
		// Header size: 1
		// Code size: 35 (0x23)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: brtrue.s IL_0006

		IL_0003: ldnull
		IL_0004: br.s IL_0018

		IL_0006: ldarg.0
		IL_0007: call instance class ['Assembly-CSharp']Verse.ModContentPack ['Assembly-CSharp']Verse.Mod::get_Content()
		IL_000c: dup
		IL_000d: brtrue.s IL_0013

		IL_000f: pop
		IL_0010: ldnull
		IL_0011: br.s IL_0018

		IL_0013: call instance string ['Assembly-CSharp']Verse.ModContentPack::get_Name()

		IL_0018: dup
		IL_0019: brtrue.s IL_0022

		IL_001b: pop
		IL_001c: ldarg.0
		IL_001d: call string PortUI.Mods.ModCrashGuard::Package(class ['Assembly-CSharp']Verse.Mod)

		IL_0022: ret
	} // end of method ModCrashGuard::Name

	.method private hidebysig static 
		bool Recoverable (
			class [System.Runtime]System.Exception e
		) cil managed 
	{
		// Method begins at RVA 0xcc79
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call bool [ModCompatibility]Ports1de.ModCompatibility.ModFaultPolicy::IsRecoverable(class [System.Runtime]System.Exception)
		IL_0006: ret
	} // end of method ModCrashGuard::Recoverable

	.method public hidebysig static 
		void Install (
			class ['0Harmony']HarmonyLib.Harmony h
		) cil managed 
	{
		// Method begins at RVA 0xcc84
		// Header size: 12
		// Code size: 306 (0x132)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldtoken ['Assembly-CSharp']RimWorld.Dialog_ModSettings
		IL_0006: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000b: ldstr "DoWindowContents"
		IL_0010: ldnull
		IL_0011: ldnull
		IL_0012: call class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.AccessTools::Method(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[], class [System.Runtime]System.Type[])
		IL_0017: ldtoken PortUI.Mods.ModCrashGuard
		IL_001c: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0021: ldstr "SettingsPrefix"
		IL_0026: ldnull
		IL_0027: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[])
		IL_002c: ldnull
		IL_002d: ldnull
		IL_002e: ldtoken PortUI.Mods.ModCrashGuard
		IL_0033: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0038: ldstr "SettingsFinalizer"
		IL_003d: ldnull
		IL_003e: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[])
		IL_0043: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
		IL_0048: pop
		IL_0049: ldarg.0
		IL_004a: ldtoken ['Assembly-CSharp']RimWorld.Dialog_ModSettings
		IL_004f: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0054: ldstr "PreClose"
		IL_0059: ldnull
		IL_005a: ldnull
		IL_005b: call class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.AccessTools::Method(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[], class [System.Runtime]System.Type[])
		IL_0060: ldnull
		IL_0061: ldnull
		IL_0062: ldnull
		IL_0063: ldtoken PortUI.Mods.ModCrashGuard
		IL_0068: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_006d: ldstr "CloseFinalizer"
		IL_0072: ldnull
		IL_0073: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[])
		IL_0078: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
		IL_007d: pop
		IL_007e: ldarg.0
		IL_007f: ldtoken ['Assembly-CSharp']Verse.LoadedModManager
		IL_0084: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0089: ldstr "WriteModSettings"
		IL_008e: ldnull
		IL_008f: ldnull
		IL_0090: call class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.AccessTools::Method(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[], class [System.Runtime]System.Type[])
		IL_0095: ldtoken PortUI.Mods.ModCrashGuard
		IL_009a: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_009f: ldstr "SavePrefix"
		IL_00a4: ldnull
		IL_00a5: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[])
		IL_00aa: ldnull
		IL_00ab: ldnull
		IL_00ac: ldtoken PortUI.Mods.ModCrashGuard
		IL_00b1: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_00b6: ldstr "SaveFinalizer"
		IL_00bb: ldnull
		IL_00bc: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[])
		IL_00c1: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
		IL_00c6: pop
		IL_00c7: ldarg.0
		IL_00c8: ldtoken ['Assembly-CSharp']Verse.StaticConstructorOnStartupUtility
		IL_00cd: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_00d2: ldstr "CallAll"
		IL_00d7: ldnull
		IL_00d8: ldnull
		IL_00d9: call class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.AccessTools::Method(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[], class [System.Runtime]System.Type[])
		IL_00de: ldnull
		IL_00df: ldnull
		IL_00e0: ldtoken PortUI.Mods.ModCrashGuard
		IL_00e5: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_00ea: ldstr "Initializers"
		IL_00ef: ldnull
		IL_00f0: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[])
		IL_00f5: ldnull
		IL_00f6: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
		IL_00fb: pop
		IL_00fc: ldarg.0
		IL_00fd: ldtoken ['Assembly-CSharp']Verse.WindowStack
		IL_0102: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_0107: ldstr "WindowStackOnGUI"
		IL_010c: ldnull
		IL_010d: ldnull
		IL_010e: call class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.AccessTools::Method(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[], class [System.Runtime]System.Type[])
		IL_0113: ldtoken PortUI.Mods.ModCrashGuard
		IL_0118: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_011d: ldstr "ShowPending"
		IL_0122: ldnull
		IL_0123: newobj instance void ['0Harmony']HarmonyLib.HarmonyMethod::.ctor(class [System.Runtime]System.Type, string, class [System.Runtime]System.Type[])
		IL_0128: ldnull
		IL_0129: ldnull
		IL_012a: ldnull
		IL_012b: callvirt instance class [System.Runtime]System.Reflection.MethodInfo ['0Harmony']HarmonyLib.Harmony::Patch(class [System.Runtime]System.Reflection.MethodBase, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod, class ['0Harmony']HarmonyLib.HarmonyMethod)
		IL_0130: pop
		IL_0131: ret
	} // end of method ModCrashGuard::Install

	.method public hidebysig static 
		void Info (
			string text
		) cil managed 
	{
		// Method begins at RVA 0xcdc4
		// Header size: 12
		// Code size: 34 (0x22)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Action`1<string>
		)

		IL_0000: ldstr "Ports1de.ModReport"
		IL_0005: call object [System.Runtime]System.AppContext::GetData(string)
		IL_000a: isinst class [System.Runtime]System.Action`1<string>
		IL_000f: stloc.0
		IL_0010: ldloc.0
		IL_0011: brfalse.s IL_001b

		IL_0013: ldloc.0
		IL_0014: ldarg.0
		IL_0015: callvirt instance void class [System.Runtime]System.Action`1<string>::Invoke(!0)
		IL_001a: ret

		IL_001b: ldarg.0
		IL_001c: call void ['Assembly-CSharp']Verse.Log::Message(string)
		IL_0021: ret
	} // end of method ModCrashGuard::Info

	.method private hidebysig static 
		void Record (
			string package,
			string name,
			string phase,
			class [System.Runtime]System.Exception 'error',
			[opt] bool settings
		) cil managed 
	{
		.param [5] = bool(false)
		// Method begins at RVA 0xcdf4
		// Header size: 12
		// Code size: 259 (0x103)
		.maxstack 5
		.locals init (
			[0] class PortUI.Mods.ModCrashGuard/Failure,
			[1] string,
			[2] class [System.Runtime]System.Reflection.TargetInvocationException,
			[3] class [System.Collections]System.Collections.Generic.HashSet`1<string>,
			[4] bool
		)

		// loop start
			IL_0000: ldarg.3
			IL_0001: isinst [System.Runtime]System.Reflection.TargetInvocationException
			IL_0006: stloc.2
			IL_0007: ldloc.2
			IL_0008: brfalse.s IL_001c

			IL_000a: ldloc.2
			IL_000b: callvirt instance class [System.Runtime]System.Exception [System.Runtime]System.Exception::get_InnerException()
			IL_0010: brfalse.s IL_001c

			IL_0012: ldloc.2
			IL_0013: callvirt instance class [System.Runtime]System.Exception [System.Runtime]System.Exception::get_InnerException()
			IL_0018: starg.s 'error'
			IL_001a: br.s IL_0000
		// end loop

		IL_001c: ldarg.0
		IL_001d: ldarg.1
		IL_001e: ldarg.2
		IL_001f: ldarg.3
		IL_0020: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_0025: newobj instance void PortUI.Mods.ModCrashGuard/Failure::.ctor(string, string, string, string)
		IL_002a: stloc.0
		IL_002b: ldarg.s settings
		IL_002d: brfalse.s IL_003b

		IL_002f: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class PortUI.Mods.ModCrashGuard/Failure> PortUI.Mods.ModCrashGuard::settingsFailures
		IL_0034: ldarg.0
		IL_0035: ldloc.0
		IL_0036: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class PortUI.Mods.ModCrashGuard/Failure>::set_Item(!0, !1)

		IL_003b: ldc.i4.5
		IL_003c: newarr [System.Runtime]System.String
		IL_0041: dup
		IL_0042: ldc.i4.0
		IL_0043: ldarg.0
		IL_0044: stelem.ref
		IL_0045: dup
		IL_0046: ldc.i4.1
		IL_0047: ldstr "|"
		IL_004c: stelem.ref
		IL_004d: dup
		IL_004e: ldc.i4.2
		IL_004f: ldarg.2
		IL_0050: stelem.ref
		IL_0051: dup
		IL_0052: ldc.i4.3
		IL_0053: ldstr "|"
		IL_0058: stelem.ref
		IL_0059: dup
		IL_005a: ldc.i4.4
		IL_005b: ldarg.3
		IL_005c: callvirt instance class [System.Runtime]System.Type [System.Runtime]System.Exception::GetType()
		IL_0061: callvirt instance string [System.Runtime]System.Type::get_FullName()
		IL_0066: stelem.ref
		IL_0067: call string [System.Runtime]System.String::Concat(string[])
		IL_006c: stloc.1
		IL_006d: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> PortUI.Mods.ModCrashGuard::reported
		IL_0072: stloc.3
		IL_0073: ldc.i4.0
		IL_0074: stloc.s 4
		.try
		{
			IL_0076: ldloc.3
			IL_0077: ldloca.s 4
			IL_0079: call void [System.Threading]System.Threading.Monitor::Enter(object, bool&)
			IL_007e: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> PortUI.Mods.ModCrashGuard::reported
			IL_0083: callvirt instance int32 class [System.Collections]System.Collections.Generic.HashSet`1<string>::get_Count()
			IL_0088: ldc.i4 200
			IL_008d: bge.s IL_009c

			IL_008f: ldsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> PortUI.Mods.ModCrashGuard::reported
			IL_0094: ldloc.1
			IL_0095: callvirt instance bool class [System.Collections]System.Collections.Generic.HashSet`1<string>::Add(!0)
			IL_009a: brtrue.s IL_009e

			IL_009c: leave.s IL_0102

			IL_009e: leave.s IL_00ab
		} // end .try
		finally
		{
			IL_00a0: ldloc.s 4
			IL_00a2: brfalse.s IL_00aa

			IL_00a4: ldloc.3
			IL_00a5: call void [System.Threading]System.Threading.Monitor::Exit(object)

			IL_00aa: endfinally
		} // end handler

		IL_00ab: ldc.i4.8
		IL_00ac: newarr [System.Runtime]System.String
		IL_00b1: dup
		IL_00b2: ldc.i4.0
		IL_00b3: ldstr "Мод "
		IL_00b8: stelem.ref
		IL_00b9: dup
		IL_00ba: ldc.i4.1
		IL_00bb: ldarg.1
		IL_00bc: stelem.ref
		IL_00bd: dup
		IL_00be: ldc.i4.2
		IL_00bf: ldstr " ["
		IL_00c4: stelem.ref
		IL_00c5: dup
		IL_00c6: ldc.i4.3
		IL_00c7: ldarg.0
		IL_00c8: stelem.ref
		IL_00c9: dup
		IL_00ca: ldc.i4.4
		IL_00cb: ldstr "], "
		IL_00d0: stelem.ref
		IL_00d1: dup
		IL_00d2: ldc.i4.5
		IL_00d3: ldarg.2
		IL_00d4: stelem.ref
		IL_00d5: dup
		IL_00d6: ldc.i4.6
		IL_00d7: ldstr ": "
		IL_00dc: stelem.ref
		IL_00dd: dup
		IL_00de: ldc.i4.7
		IL_00df: ldarg.3
		IL_00e0: dup
		IL_00e1: brtrue.s IL_00e7

		IL_00e3: pop
		IL_00e4: ldnull
		IL_00e5: br.s IL_00ec

		IL_00e7: callvirt instance string [System.Runtime]System.Object::ToString()

		IL_00ec: stelem.ref
		IL_00ed: call string [System.Runtime]System.String::Concat(string[])
		IL_00f2: call void PortUI.Mods.ModCrashGuard::Info(string)
		IL_00f7: ldsfld class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure> PortUI.Mods.ModCrashGuard::pending
		IL_00fc: ldloc.0
		IL_00fd: callvirt instance void class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure>::Enqueue(!0)

		IL_0102: ret
	} // end of method ModCrashGuard::Record

	.method private hidebysig static 
		bool SettingsPrefix (
			class ['Assembly-CSharp']RimWorld.Dialog_ModSettings __instance,
			valuetype [UnityStubs]UnityEngine.Rect inRect,
			[out] class PortUI.Mods.ModCrashGuard/GuiState& __state
		) cil managed 
	{
		// Method begins at RVA 0xcf14
		// Header size: 12
		// Code size: 189 (0xbd)
		.maxstack 6
		.locals init (
			[0] class PortUI.Mods.ModCrashGuard/Failure,
			[1] valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>
		)

		IL_0000: ldarg.2
		IL_0001: call class PortUI.Mods.ModCrashGuard/GuiState PortUI.Mods.ModCrashGuard/GuiState::Capture()
		IL_0006: stind.ref
		IL_0007: ldsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class PortUI.Mods.ModCrashGuard/Failure> PortUI.Mods.ModCrashGuard::settingsFailures
		IL_000c: ldarg.0
		IL_000d: ldfld class ['Assembly-CSharp']Verse.Mod ['Assembly-CSharp']RimWorld.Dialog_ModSettings::mod
		IL_0012: call string PortUI.Mods.ModCrashGuard::Package(class ['Assembly-CSharp']Verse.Mod)
		IL_0017: ldloca.s 0
		IL_0019: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<string, class PortUI.Mods.ModCrashGuard/Failure>::TryGetValue(!0, !1&)
		IL_001e: brtrue.s IL_0022

		IL_0020: ldc.i4.1
		IL_0021: ret

		IL_0022: ldc.r4 0.0
		IL_0027: ldc.r4 0.0
		IL_002c: ldarga.s inRect
		IL_002e: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
		IL_0033: ldc.r4 100
		IL_0038: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
		IL_003d: call bool PortUI.LegacyMobileControls::get_Russian()
		IL_0042: brtrue.s IL_004b

		IL_0044: ldstr "Mod settings were stopped after an error: "
		IL_0049: br.s IL_0050

		IL_004b: ldstr "Окно настроек мода остановлено после ошибки: "

		IL_0050: ldloc.0
		IL_0051: callvirt instance string PortUI.Mods.ModCrashGuard/Failure::get_Name()
		IL_0056: call string [System.Runtime]System.String::Concat(string, string)
		IL_005b: call void ['Assembly-CSharp']Verse.Widgets::Label(valuetype [UnityStubs]UnityEngine.Rect, string)
		IL_0060: ldc.r4 0.0
		IL_0065: ldc.r4 110
		IL_006a: ldc.r4 300
		IL_006f: ldarga.s inRect
		IL_0071: call instance float32 [UnityStubs]UnityEngine.Rect::get_width()
		IL_0076: call float32 [UnityStubs]UnityEngine.Mathf::Min(float32, float32)
		IL_007b: ldc.r4 54
		IL_0080: newobj instance void [UnityStubs]UnityEngine.Rect::.ctor(float32, float32, float32, float32)
		IL_0085: call bool PortUI.LegacyMobileControls::get_Russian()
		IL_008a: brtrue.s IL_0093

		IL_008c: ldstr "Show report"
		IL_0091: br.s IL_0098

		IL_0093: ldstr "Показать отчёт"

		IL_0098: ldc.i4.1
		IL_0099: ldc.i4.1
		IL_009a: ldc.i4.1
		IL_009b: ldloca.s 1
		IL_009d: initobj valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>
		IL_00a3: ldloc.1
		IL_00a4: call bool ['Assembly-CSharp']Verse.Widgets::ButtonText(valuetype [UnityStubs]UnityEngine.Rect, string, bool, bool, bool, valuetype [System.Runtime]System.Nullable`1<valuetype [UnityStubs]UnityEngine.TextAnchor>)
		IL_00a9: brfalse.s IL_00bb

		IL_00ab: call class ['Assembly-CSharp']Verse.WindowStack ['Assembly-CSharp']Verse.Find::get_WindowStack()
		IL_00b0: ldloc.0
		IL_00b1: newobj instance void PortUI.Mods.ModCrashGuard/FailureWindow::.ctor(class PortUI.Mods.ModCrashGuard/Failure)
		IL_00b6: callvirt instance void ['Assembly-CSharp']Verse.WindowStack::Add(class ['Assembly-CSharp']Verse.Window)

		IL_00bb: ldc.i4.0
		IL_00bc: ret
	} // end of method ModCrashGuard::SettingsPrefix

	.method private hidebysig static 
		class [System.Runtime]System.Exception SettingsFinalizer (
			class [System.Runtime]System.Exception __exception,
			class ['Assembly-CSharp']RimWorld.Dialog_ModSettings __instance,
			class PortUI.Mods.ModCrashGuard/GuiState __state
		) cil managed 
	{
		// Method begins at RVA 0xcfdd
		// Header size: 1
		// Code size: 58 (0x3a)
		.maxstack 8

		IL_0000: ldarg.2
		IL_0001: brfalse.s IL_0009

		IL_0003: ldarg.2
		IL_0004: call instance void PortUI.Mods.ModCrashGuard/GuiState::Restore()

		IL_0009: ldarg.0
		IL_000a: brfalse.s IL_0014

		IL_000c: ldarg.0
		IL_000d: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
		IL_0012: brtrue.s IL_0016

		IL_0014: ldarg.0
		IL_0015: ret

		IL_0016: ldarg.1
		IL_0017: ldfld class ['Assembly-CSharp']Verse.Mod ['Assembly-CSharp']RimWorld.Dialog_ModSettings::mod
		IL_001c: call string PortUI.Mods.ModCrashGuard::Package(class ['Assembly-CSharp']Verse.Mod)
		IL_0021: ldarg.1
		IL_0022: ldfld class ['Assembly-CSharp']Verse.Mod ['Assembly-CSharp']RimWorld.Dialog_ModSettings::mod
		IL_0027: call string PortUI.Mods.ModCrashGuard::Name(class ['Assembly-CSharp']Verse.Mod)
		IL_002c: ldstr "настройки"
		IL_0031: ldarg.0
		IL_0032: ldc.i4.1
		IL_0033: call void PortUI.Mods.ModCrashGuard::Record(string, string, string, class [System.Runtime]System.Exception, bool)
		IL_0038: ldnull
		IL_0039: ret
	} // end of method ModCrashGuard::SettingsFinalizer

	.method private hidebysig static 
		class [System.Runtime]System.Exception CloseFinalizer (
			class [System.Runtime]System.Exception __exception,
			class ['Assembly-CSharp']RimWorld.Dialog_ModSettings __instance
		) cil managed 
	{
		// Method begins at RVA 0xd018
		// Header size: 1
		// Code size: 49 (0x31)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_000b

		IL_0003: ldarg.0
		IL_0004: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
		IL_0009: brtrue.s IL_000d

		IL_000b: ldarg.0
		IL_000c: ret

		IL_000d: ldarg.1
		IL_000e: ldfld class ['Assembly-CSharp']Verse.Mod ['Assembly-CSharp']RimWorld.Dialog_ModSettings::mod
		IL_0013: call string PortUI.Mods.ModCrashGuard::Package(class ['Assembly-CSharp']Verse.Mod)
		IL_0018: ldarg.1
		IL_0019: ldfld class ['Assembly-CSharp']Verse.Mod ['Assembly-CSharp']RimWorld.Dialog_ModSettings::mod
		IL_001e: call string PortUI.Mods.ModCrashGuard::Name(class ['Assembly-CSharp']Verse.Mod)
		IL_0023: ldstr "сохранение настроек"
		IL_0028: ldarg.0
		IL_0029: ldc.i4.0
		IL_002a: call void PortUI.Mods.ModCrashGuard::Record(string, string, string, class [System.Runtime]System.Exception, bool)
		IL_002f: ldnull
		IL_0030: ret
	} // end of method ModCrashGuard::CloseFinalizer

	.method private hidebysig static 
		void SavePrefix (
			string modIdentifier,
			string modHandleName,
			[out] class PortUI.Mods.ModCrashGuard/SaveState& __state
		) cil managed 
	{
		// Method begins at RVA 0xd04c
		// Header size: 12
		// Code size: 269 (0x10d)
		.maxstack 5
		.locals init (
			[0] class PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0',
			[1] string,
			[2] class ['Assembly-CSharp']Verse.Mod,
			[3] class PortUI.Mods.ModCrashGuard/SaveState,
			[4] valuetype [System.Runtime]System.Guid,
			[5] class [System.Runtime]System.Exception
		)

		IL_0000: newobj instance void PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldarg.0
		IL_0008: stfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modIdentifier
		IL_000d: ldloc.0
		IL_000e: ldarg.1
		IL_000f: stfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modHandleName
		IL_0014: ldarg.2
		IL_0015: ldnull
		IL_0016: stind.ref
		.try
		{
			IL_0017: ldloc.0
			IL_0018: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modIdentifier
			IL_001d: ldloc.0
			IL_001e: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modHandleName
			IL_0023: call string ['Assembly-CSharp']Verse.LoadedModManager::GetSettingsFilename(string, string)
			IL_0028: stloc.1
			IL_0029: call class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['Assembly-CSharp']Verse.Mod> ['Assembly-CSharp']Verse.LoadedModManager::get_ModHandles()
			IL_002e: ldloc.0
			IL_002f: ldftn instance bool PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::'<SavePrefix>b__0'(class ['Assembly-CSharp']Verse.Mod)
			IL_0035: newobj instance void class [System.Runtime]System.Func`2<class ['Assembly-CSharp']Verse.Mod, bool>::.ctor(object, native int)
			IL_003a: call !!0 [System.Linq]System.Linq.Enumerable::FirstOrDefault<class ['Assembly-CSharp']Verse.Mod>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>, class [System.Runtime]System.Func`2<!!0, bool>)
			IL_003f: stloc.2
			IL_0040: newobj instance void PortUI.Mods.ModCrashGuard/SaveState::.ctor()
			IL_0045: dup
			IL_0046: ldloc.1
			IL_0047: stfld string PortUI.Mods.ModCrashGuard/SaveState::File
			IL_004c: dup
			IL_004d: ldloc.1
			IL_004e: call bool [System.Runtime]System.IO.File::Exists(string)
			IL_0053: stfld bool PortUI.Mods.ModCrashGuard/SaveState::Existed
			IL_0058: dup
			IL_0059: ldsfld valuetype ['Assembly-CSharp']Verse.LoadSaveMode ['Assembly-CSharp']Verse.Scribe::mode
			IL_005e: stfld valuetype ['Assembly-CSharp']Verse.LoadSaveMode PortUI.Mods.ModCrashGuard/SaveState::BeforeMode
			IL_0063: dup
			IL_0064: ldloc.2
			IL_0065: brfalse.s IL_006f

			IL_0067: ldloc.2
			IL_0068: call string PortUI.Mods.ModCrashGuard::Package(class ['Assembly-CSharp']Verse.Mod)
			IL_006d: br.s IL_0074

			IL_006f: ldstr ""

			IL_0074: stfld string PortUI.Mods.ModCrashGuard/SaveState::Package
			IL_0079: dup
			IL_007a: ldloc.2
			IL_007b: brfalse.s IL_0085

			IL_007d: ldloc.2
			IL_007e: call string PortUI.Mods.ModCrashGuard::Name(class ['Assembly-CSharp']Verse.Mod)
			IL_0083: br.s IL_008b

			IL_0085: ldloc.0
			IL_0086: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modIdentifier

			IL_008b: stfld string PortUI.Mods.ModCrashGuard/SaveState::Name
			IL_0090: stloc.3
			IL_0091: ldloc.3
			IL_0092: ldfld bool PortUI.Mods.ModCrashGuard/SaveState::Existed
			IL_0097: brfalse.s IL_00c9

			IL_0099: ldloc.3
			IL_009a: ldloc.1
			IL_009b: ldstr ".mobile-save-"
			IL_00a0: call valuetype [System.Runtime]System.Guid [System.Runtime]System.Guid::NewGuid()
			IL_00a5: stloc.s 4
			IL_00a7: ldloca.s 4
			IL_00a9: ldstr "N"
			IL_00ae: call instance string [System.Runtime]System.Guid::ToString(string)
			IL_00b3: call string [System.Runtime]System.String::Concat(string, string, string)
			IL_00b8: stfld string PortUI.Mods.ModCrashGuard/SaveState::Backup
			IL_00bd: ldloc.1
			IL_00be: ldloc.3
			IL_00bf: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Backup
			IL_00c4: call void [System.Runtime]System.IO.File::Copy(string, string)

			IL_00c9: ldarg.2
			IL_00ca: ldloc.3
			IL_00cb: stind.ref
			IL_00cc: leave.s IL_010c
		} // end .try
		filter
		{
			IL_00ce: isinst [System.Runtime]System.Exception
			IL_00d3: dup
			IL_00d4: brtrue.s IL_00da

			IL_00d6: pop
			IL_00d7: ldc.i4.0
			IL_00d8: br.s IL_00e6

			IL_00da: stloc.s 5
			IL_00dc: ldloc.s 5
			IL_00de: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
			IL_00e3: ldc.i4.0
			IL_00e4: cgt.un

			IL_00e6: endfilter
		} // end filter
		{
			IL_00e8: pop
			IL_00e9: ldstr "Не удалось создать копию настроек "
			IL_00ee: ldloc.0
			IL_00ef: ldfld string PortUI.Mods.ModCrashGuard/'<>c__DisplayClass16_0'::modIdentifier
			IL_00f4: ldstr ": "
			IL_00f9: ldloc.s 5
			IL_00fb: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0100: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_0105: call void PortUI.Mods.ModCrashGuard::Info(string)
			IL_010a: leave.s IL_010c
		} // end handler

		IL_010c: ret
	} // end of method ModCrashGuard::SavePrefix

	.method private hidebysig static 
		class [System.Runtime]System.Exception SaveFinalizer (
			class [System.Runtime]System.Exception __exception,
			string modIdentifier,
			class PortUI.Mods.ModCrashGuard/SaveState __state
		) cil managed 
	{
		// Method begins at RVA 0xd178
		// Header size: 12
		// Code size: 340 (0x154)
		.maxstack 5
		.locals init (
			[0] class [System.Runtime]System.Exception,
			[1] class [System.Runtime]System.Exception
		)

		IL_0000: ldarg.0
		IL_0001: brfalse.s IL_000d

		IL_0003: ldarg.0
		IL_0004: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
		IL_0009: brtrue.s IL_000d

		IL_000b: ldarg.0
		IL_000c: ret

		IL_000d: ldarg.2
		IL_000e: brfalse IL_0106

		IL_0013: ldarg.0
		IL_0014: brfalse.s IL_005c

		IL_0016: ldarg.2
		IL_0017: ldfld valuetype ['Assembly-CSharp']Verse.LoadSaveMode PortUI.Mods.ModCrashGuard/SaveState::BeforeMode
		IL_001c: brtrue.s IL_005c

		IL_001e: ldsfld valuetype ['Assembly-CSharp']Verse.LoadSaveMode ['Assembly-CSharp']Verse.Scribe::mode
		IL_0023: brfalse.s IL_005c
		.try
		{
			IL_0025: call void ['Assembly-CSharp']Verse.Scribe::ForceStop()
			IL_002a: leave.s IL_005c
		} // end .try
		filter
		{
			IL_002c: isinst [System.Runtime]System.Exception
			IL_0031: dup
			IL_0032: brtrue.s IL_0038

			IL_0034: pop
			IL_0035: ldc.i4.0
			IL_0036: br.s IL_0042

			IL_0038: stloc.0
			IL_0039: ldloc.0
			IL_003a: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
			IL_003f: ldc.i4.0
			IL_0040: cgt.un

			IL_0042: endfilter
		} // end filter
		{
			IL_0044: pop
			IL_0045: ldstr "Очистка Scribe: "
			IL_004a: ldloc.0
			IL_004b: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_0050: call string [System.Runtime]System.String::Concat(string, string)
			IL_0055: call void PortUI.Mods.ModCrashGuard::Info(string)
			IL_005a: leave.s IL_005c
		} // end handler

		IL_005c: nop
		.try
		{
			IL_005d: ldarg.0
			IL_005e: brfalse.s IL_00ae

			IL_0060: ldarg.0
			IL_0061: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
			IL_0066: brfalse.s IL_00ae

			IL_0068: ldarg.2
			IL_0069: ldfld bool PortUI.Mods.ModCrashGuard/SaveState::Existed
			IL_006e: brfalse.s IL_008c

			IL_0070: ldarg.2
			IL_0071: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Backup
			IL_0076: brfalse.s IL_008c

			IL_0078: ldarg.2
			IL_0079: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Backup
			IL_007e: ldarg.2
			IL_007f: ldfld string PortUI.Mods.ModCrashGuard/SaveState::File
			IL_0084: ldc.i4.1
			IL_0085: call void [System.Runtime]System.IO.File::Move(string, string, bool)
			IL_008a: br.s IL_00ce

			IL_008c: ldarg.2
			IL_008d: ldfld bool PortUI.Mods.ModCrashGuard/SaveState::Existed
			IL_0092: brtrue.s IL_00ce

			IL_0094: ldarg.2
			IL_0095: ldfld string PortUI.Mods.ModCrashGuard/SaveState::File
			IL_009a: call bool [System.Runtime]System.IO.File::Exists(string)
			IL_009f: brfalse.s IL_00ce

			IL_00a1: ldarg.2
			IL_00a2: ldfld string PortUI.Mods.ModCrashGuard/SaveState::File
			IL_00a7: call void [System.Runtime]System.IO.File::Delete(string)
			IL_00ac: br.s IL_00ce

			IL_00ae: ldarg.2
			IL_00af: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Backup
			IL_00b4: brfalse.s IL_00ce

			IL_00b6: ldarg.2
			IL_00b7: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Backup
			IL_00bc: call bool [System.Runtime]System.IO.File::Exists(string)
			IL_00c1: brfalse.s IL_00ce

			IL_00c3: ldarg.2
			IL_00c4: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Backup
			IL_00c9: call void [System.Runtime]System.IO.File::Delete(string)

			IL_00ce: leave.s IL_0106
		} // end .try
		filter
		{
			IL_00d0: isinst [System.Runtime]System.Exception
			IL_00d5: dup
			IL_00d6: brtrue.s IL_00dc

			IL_00d8: pop
			IL_00d9: ldc.i4.0
			IL_00da: br.s IL_00e6

			IL_00dc: stloc.1
			IL_00dd: ldloc.1
			IL_00de: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
			IL_00e3: ldc.i4.0
			IL_00e4: cgt.un

			IL_00e6: endfilter
		} // end filter
		{
			IL_00e8: pop
			IL_00e9: ldstr "Восстановление настроек "
			IL_00ee: ldarg.1
			IL_00ef: ldstr ": "
			IL_00f4: ldloc.1
			IL_00f5: callvirt instance string [System.Runtime]System.Exception::get_Message()
			IL_00fa: call string [System.Runtime]System.String::Concat(string, string, string, string)
			IL_00ff: call void PortUI.Mods.ModCrashGuard::Info(string)
			IL_0104: leave.s IL_0106
		} // end handler

		IL_0106: ldarg.0
		IL_0107: brfalse.s IL_0111

		IL_0109: ldarg.0
		IL_010a: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
		IL_010f: brtrue.s IL_0113

		IL_0111: ldarg.0
		IL_0112: ret

		IL_0113: ldarg.2
		IL_0114: brtrue.s IL_0119

		IL_0116: ldnull
		IL_0117: br.s IL_011f

		IL_0119: ldarg.2
		IL_011a: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Package

		IL_011f: dup
		IL_0120: brtrue.s IL_0128

		IL_0122: pop
		IL_0123: ldstr ""

		IL_0128: ldarg.2
		IL_0129: brtrue.s IL_012e

		IL_012b: ldnull
		IL_012c: br.s IL_0134

		IL_012e: ldarg.2
		IL_012f: ldfld string PortUI.Mods.ModCrashGuard/SaveState::Name

		IL_0134: dup
		IL_0135: brtrue.s IL_0139

		IL_0137: pop
		IL_0138: ldarg.1

		IL_0139: ldstr "сохранение настроек"
		IL_013e: ldarg.0
		IL_013f: ldc.i4.0
		IL_0140: call void PortUI.Mods.ModCrashGuard::Record(string, string, string, class [System.Runtime]System.Exception, bool)
		IL_0145: ldarg.2
		IL_0146: brfalse.s IL_0150

		IL_0148: ldarg.2
		IL_0149: ldfld valuetype ['Assembly-CSharp']Verse.LoadSaveMode PortUI.Mods.ModCrashGuard/SaveState::BeforeMode
		IL_014e: brtrue.s IL_0152

		IL_0150: ldnull
		IL_0151: ret

		IL_0152: ldarg.0
		IL_0153: ret
	} // end of method ModCrashGuard::SaveFinalizer

	.method private hidebysig static 
		class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> Initializers (
			class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> source
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = (
			01 00 2d 50 6f 72 74 55 49 2e 4d 6f 64 73 2e 4d
			6f 64 43 72 61 73 68 47 75 61 72 64 2b 3c 49 6e
			69 74 69 61 6c 69 7a 65 72 73 3e 64 5f 5f 31 38
			00 00
		)
		// Method begins at RVA 0xd2f4
		// Header size: 1
		// Code size: 15 (0xf)
		.maxstack 8

		IL_0000: ldc.i4.s -2
		IL_0002: newobj instance void PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::.ctor(int32)
		IL_0007: dup
		IL_0008: ldarg.0
		IL_0009: stfld class [System.Runtime]System.Collections.Generic.IEnumerable`1<class ['0Harmony']HarmonyLib.CodeInstruction> PortUI.Mods.ModCrashGuard/'<Initializers>d__18'::'<>3__source'
		IL_000e: ret
	} // end of method ModCrashGuard::Initializers

	.method private hidebysig static 
		void RunInitializer (
			valuetype [System.Runtime]System.RuntimeTypeHandle handle
		) cil managed 
	{
		// Method begins at RVA 0xd304
		// Header size: 12
		// Code size: 128 (0x80)
		.maxstack 5
		.locals init (
			[0] class [System.Runtime]System.Exception,
			[1] class PortUI.Mods.ModCrashGuard/'<>c__DisplayClass19_0',
			[2] class ['Assembly-CSharp']Verse.ModContentPack
		)

		.try
		{
			IL_0000: ldarg.0
			IL_0001: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::RunClassConstructor(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_0006: leave.s IL_007f
		} // end .try
		filter
		{
			IL_0008: isinst [System.Runtime]System.Exception
			IL_000d: dup
			IL_000e: brtrue.s IL_0014

			IL_0010: pop
			IL_0011: ldc.i4.0
			IL_0012: br.s IL_001e

			IL_0014: stloc.0
			IL_0015: ldloc.0
			IL_0016: call bool PortUI.Mods.ModCrashGuard::Recoverable(class [System.Runtime]System.Exception)
			IL_001b: ldc.i4.0
			IL_001c: cgt.un

			IL_001e: endfilter
		} // end filter
		{
			IL_0020: pop
			IL_0021: newobj instance void PortUI.Mods.ModCrashGuard/'<>c__DisplayClass19_0'::.ctor()
			IL_0026: stloc.1
			IL_0027: ldloc.1
			IL_0028: ldarg.0
			IL_0029: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
			IL_002e: stfld class [System.Runtime]System.Type PortUI.Mods.ModCrashGuard/'<>c__DisplayClass19_0'::'type'
			IL_0033: call class [System.Collections]System.Collections.Generic.List`1<class ['Assembly-CSharp']Verse.ModContentPack> ['Assembly-CSharp']Verse.LoadedModManager::get_RunningModsListForReading()
			IL_0038: ldloc.1
			IL_0039: ldftn instance bool PortUI.Mods.ModCrashGuard/'<>c__DisplayClass19_0'::'<RunInitializer>b__0'(class ['Assembly-CSharp']Verse.ModContentPack)
			IL_003f: newobj instance void class [System.Runtime]System.Predicate`1<class ['Assembly-CSharp']Verse.ModContentPack>::.ctor(object, native int)
			IL_0044: call !!0 ['Assembly-CSharp']Verse.GenCollection::FirstOrDefault<class ['Assembly-CSharp']Verse.ModContentPack>(class [System.Collections]System.Collections.Generic.List`1<!!0>, class [System.Runtime]System.Predicate`1<!!0>)
			IL_0049: stloc.2
			IL_004a: ldloc.2
			IL_004b: brfalse.s IL_007d

			IL_004d: ldloc.2
			IL_004e: callvirt instance bool ['Assembly-CSharp']Verse.ModContentPack::get_IsOfficialMod()
			IL_0053: brtrue.s IL_007d

			IL_0055: ldloc.2
			IL_0056: callvirt instance string ['Assembly-CSharp']Verse.ModContentPack::get_PackageId()
			IL_005b: ldloc.2
			IL_005c: callvirt instance string ['Assembly-CSharp']Verse.ModContentPack::get_Name()
			IL_0061: ldstr "инициализация "
			IL_0066: ldloc.1
			IL_0067: ldfld class [System.Runtime]System.Type PortUI.Mods.ModCrashGuard/'<>c__DisplayClass19_0'::'type'
			IL_006c: callvirt instance string [System.Runtime]System.Type::get_FullName()
			IL_0071: call string [System.Runtime]System.String::Concat(string, string)
			IL_0076: ldloc.0
			IL_0077: ldc.i4.0
			IL_0078: call void PortUI.Mods.ModCrashGuard::Record(string, string, string, class [System.Runtime]System.Exception, bool)

			IL_007d: rethrow
		} // end handler

		IL_007f: ret
	} // end of method ModCrashGuard::RunInitializer

	.method public hidebysig static 
		void ShowPreparationReport () cil managed 
	{
		// Method begins at RVA 0xd3a0
		// Header size: 12
		// Code size: 115 (0x73)
		.maxstack 5
		.locals init (
			[0] string,
			[1] string
		)

		IL_0000: ldstr "Ports1de.ModReportFile"
		IL_0005: call object [System.Runtime]System.AppContext::GetData(string)
		IL_000a: isinst [System.Runtime]System.String
		IL_000f: stloc.0
		IL_0010: ldloc.0
		IL_0011: brfalse.s IL_001b

		IL_0013: ldloc.0
		IL_0014: call bool [System.Runtime]System.IO.File::Exists(string)
		IL_0019: brtrue.s IL_0022

		IL_001b: ldstr "Отчёт пока пуст."
		IL_0020: br.s IL_0028

		IL_0022: ldloc.0
		IL_0023: call string [System.Runtime]System.IO.File::ReadAllText(string)

		IL_0028: stloc.1
		IL_0029: ldloc.1
		IL_002a: callvirt instance int32 [System.Runtime]System.String::get_Length()
		IL_002f: ldc.i4 16000
		IL_0034: ble.s IL_004e

		IL_0036: ldloc.1
		IL_0037: ldc.i4.0
		IL_0038: ldc.i4 16000
		IL_003d: callvirt instance string [System.Runtime]System.String::Substring(int32, int32)
		IL_0042: ldstr "\nПолный отчёт: "
		IL_0047: ldloc.0
		IL_0048: call string [System.Runtime]System.String::Concat(string, string, string)
		IL_004d: stloc.1

		IL_004e: call class ['Assembly-CSharp']Verse.WindowStack ['Assembly-CSharp']Verse.Find::get_WindowStack()
		IL_0053: ldstr ""
		IL_0058: ldstr "Waylith Android"
		IL_005d: ldstr "Отчёт совместимости"
		IL_0062: ldloc.1
		IL_0063: newobj instance void PortUI.Mods.ModCrashGuard/Failure::.ctor(string, string, string, string)
		IL_0068: newobj instance void PortUI.Mods.ModCrashGuard/FailureWindow::.ctor(class PortUI.Mods.ModCrashGuard/Failure)
		IL_006d: callvirt instance void ['Assembly-CSharp']Verse.WindowStack::Add(class ['Assembly-CSharp']Verse.Window)
		IL_0072: ret
	} // end of method ModCrashGuard::ShowPreparationReport

	.method private hidebysig static 
		void ShowPending () cil managed 
	{
		// Method begins at RVA 0xd420
		// Header size: 12
		// Code size: 166 (0xa6)
		.maxstack 5
		.locals init (
			[0] class PortUI.Mods.ModCrashGuard/Failure,
			[1] string[],
			[2] string[],
			[3] int32,
			[4] string[]
		)

		IL_0000: call class ['Assembly-CSharp']Verse.WindowStack ['Assembly-CSharp']Verse.Find::get_WindowStack()
		IL_0005: brfalse.s IL_0013

		IL_0007: call class ['Assembly-CSharp']Verse.WindowStack ['Assembly-CSharp']Verse.Find::get_WindowStack()
		IL_000c: callvirt instance !!0 ['Assembly-CSharp']Verse.WindowStack::WindowOfType<class PortUI.Mods.ModCrashGuard/FailureWindow>()
		IL_0011: brfalse.s IL_0014

		IL_0013: ret

		IL_0014: ldsfld bool PortUI.Mods.ModCrashGuard::startupNotice
		IL_0019: brtrue.s IL_0087

		IL_001b: call valuetype ['Assembly-CSharp']Verse.ProgramState ['Assembly-CSharp']Verse.Current::get_ProgramState()
		IL_0020: brtrue.s IL_0087

		IL_0022: ldc.i4.1
		IL_0023: stsfld bool PortUI.Mods.ModCrashGuard::startupNotice
		IL_0028: ldstr "Ports1de.ModRisks"
		IL_002d: call object [System.Runtime]System.AppContext::GetData(string)
		IL_0032: isinst string[]
		IL_0037: stloc.1
		IL_0038: ldloc.1
		IL_0039: brfalse.s IL_0087

		IL_003b: ldloc.1
		IL_003c: stloc.2
		IL_003d: ldc.i4.0
		IL_003e: stloc.3
		IL_003f: br.s IL_0081
		// loop start (head: IL_0081)
			IL_0041: ldloc.2
			IL_0042: ldloc.3
			IL_0043: ldelem.ref
			IL_0044: ldc.i4.s 124
			IL_0046: ldc.i4.2
			IL_0047: ldc.i4.0
			IL_0048: callvirt instance string[] [System.Runtime]System.String::Split(char, int32, valuetype [System.Runtime]System.StringSplitOptions)
			IL_004d: stloc.s 4
			IL_004f: ldsfld class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure> PortUI.Mods.ModCrashGuard::pending
			IL_0054: ldloc.s 4
			IL_0056: ldc.i4.0
			IL_0057: ldelem.ref
			IL_0058: ldloc.s 4
			IL_005a: ldlen
			IL_005b: conv.i4
			IL_005c: ldc.i4.1
			IL_005d: bgt.s IL_0065

			IL_005f: ldloc.s 4
			IL_0061: ldc.i4.0
			IL_0062: ldelem.ref
			IL_0063: br.s IL_0069

			IL_0065: ldloc.s 4
			IL_0067: ldc.i4.1
			IL_0068: ldelem.ref

			IL_0069: ldstr "Проверка совместимости"
			IL_006e: ldstr "Эта версия оптимизатора не заявляет поддержку 1.7. Она не отключена автоматически; при необходимости отключи её кнопкой ниже."
			IL_0073: newobj instance void PortUI.Mods.ModCrashGuard/Failure::.ctor(string, string, string, string)
			IL_0078: callvirt instance void class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure>::Enqueue(!0)
			IL_007d: ldloc.3
			IL_007e: ldc.i4.1
			IL_007f: add
			IL_0080: stloc.3

			IL_0081: ldloc.3
			IL_0082: ldloc.2
			IL_0083: ldlen
			IL_0084: conv.i4
			IL_0085: blt.s IL_0041
		// end loop

		IL_0087: ldsfld class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure> PortUI.Mods.ModCrashGuard::pending
		IL_008c: ldloca.s 0
		IL_008e: callvirt instance bool class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure>::TryDequeue(!0&)
		IL_0093: brfalse.s IL_00a5

		IL_0095: call class ['Assembly-CSharp']Verse.WindowStack ['Assembly-CSharp']Verse.Find::get_WindowStack()
		IL_009a: ldloc.0
		IL_009b: newobj instance void PortUI.Mods.ModCrashGuard/FailureWindow::.ctor(class PortUI.Mods.ModCrashGuard/Failure)
		IL_00a0: callvirt instance void ['Assembly-CSharp']Verse.WindowStack::Add(class ['Assembly-CSharp']Verse.Window)

		IL_00a5: ret
	} // end of method ModCrashGuard::ShowPending

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0xd4d2
		// Header size: 1
		// Code size: 31 (0x1f)
		.maxstack 8

		IL_0000: newobj instance void class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure>::.ctor()
		IL_0005: stsfld class [System.Collections.Concurrent]System.Collections.Concurrent.ConcurrentQueue`1<class PortUI.Mods.ModCrashGuard/Failure> PortUI.Mods.ModCrashGuard::pending
		IL_000a: newobj instance void class [System.Collections]System.Collections.Generic.HashSet`1<string>::.ctor()
		IL_000f: stsfld class [System.Collections]System.Collections.Generic.HashSet`1<string> PortUI.Mods.ModCrashGuard::reported
		IL_0014: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<string, class PortUI.Mods.ModCrashGuard/Failure>::.ctor()
		IL_0019: stsfld class [System.Collections]System.Collections.Generic.Dictionary`2<string, class PortUI.Mods.ModCrashGuard/Failure> PortUI.Mods.ModCrashGuard::settingsFailures
		IL_001e: ret
	} // end of method ModCrashGuard::.cctor

} // end of class PortUI.Mods.ModCrashGuard
