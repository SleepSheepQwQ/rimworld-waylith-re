### RimWorldWaylith.Imgui.ImguiDispatch::DispatchInput(ImGuiHost)
  IL_0000 ldarg.0      
  IL_0001 ldfld        RimWorldWaylith.Imgui.ImGuiGuiBackend RimWorldWaylith.Imgui.ImguiDispatch::backend
  IL_0006 callvirt     System.Void RimWorldWaylith.Imgui.ImGuiGuiBackend::BeginInputPhase()
  IL_000b ldarg.1      
  IL_000c call         UnityEngine.Vector2 RimWorldWaylith.Imgui.ImguiDispatch::ReadPhysMouse(RimWorldWaylith.Imgui.ImGuiHost)
  IL_0011 stloc.0      
  IL_0012 call         UnityEngine.EventModifiers RimWorldWaylith.Imgui.ImguiDispatch::ReadModifiers()
  IL_0017 stloc.1      
  IL_0018 ldarg.0      
  IL_0019 ldarg.0      
  IL_001a ldfld        System.Boolean RimWorldWaylith.Imgui.ImguiDispatch::_hasLastPhysMouse
  IL_001f brtrue.s     IL_0028: ldloc.0
  IL_0021 call         UnityEngine.Vector2 UnityEngine.Vector2::get_zero()
  IL_0026 br.s         IL_0034: stfld UnityEngine.Vector2 RimWorldWaylith.Imgui.ImguiDispatch::_mouseDelta
  IL_0028 ldloc.0      
  IL_0029 ldarg.0      
  IL_002a ldfld        UnityEngine.Vector2 RimWorldWaylith.Imgui.ImguiDispatch::_lastPhysMouse
  IL_002f call         UnityEngine.Vector2 UnityEngine.Vector2::op_Subtraction(UnityEngine.Vector2,UnityEngine.Vector2)
  IL_0034 stfld        UnityEngine.Vector2 RimWorldWaylith.Imgui.ImguiDispatch::_mouseDelta
  IL_0039 ldarg.0      
  IL_003a ldloc.0      
  IL_003b stfld        UnityEngine.Vector2 RimWorldWaylith.Imgui.ImguiDispatch::_lastPhysMouse
  IL_0040 ldarg.0      
  IL_0041 ldc.i4.1     
  IL_0042 stfld        System.Boolean RimWorldWaylith.Imgui.ImguiDispatch::_hasLastPhysMouse
  IL_0047 ldc.i4.0     
  IL_0048 stloc.3      
  IL_0049 br.s         IL_0061: ldloc.3
  IL_004b ldloc.3      
  IL_004c call         System.Boolean UnityEngine.Input::GetMouseButtonDown(System.Int32)
  IL_0051 brfalse.s    IL_005d: ldloc.3
  IL_0053 ldarg.0      
  IL_0054 ldc.i4.0     
  IL_0055 ldloc.3      
  IL_0056 ldloc.0      
  IL_0057 ldloc.1      
  IL_0058 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunInputPass(UnityEngine.EventType,System.Int32,UnityEngine.Vector2,UnityEngine.EventModifiers)
  IL_005d ldloc.3      
  IL_005e ldc.i4.1     
  IL_005f add          
  IL_0060 stloc.3      
  IL_0061 ldloc.3      
  IL_0062 ldc.i4.3     
  IL_0063 blt.s        IL_004b: ldloc.3
  IL_0065 ldarg.0      
  IL_0066 ldfld        UnityEngine.Vector2 RimWorldWaylith.Imgui.ImguiDispatch::_mouseDelta
  IL_006b call         UnityEngine.Vector2 UnityEngine.Vector2::get_zero()
  IL_0070 call         System.Boolean UnityEngine.Vector2::op_Inequality(UnityEngine.Vector2,UnityEngine.Vector2)
  IL_0075 brfalse.s    IL_00a4: ldc.i4.0
  IL_0077 ldc.i4.0     
  IL_0078 stloc.s      V_4
  IL_007a br.s         IL_009f: ldloc.s V_4
  IL_007c ldloc.s      V_4
  IL_007e call         System.Boolean UnityEngine.Input::GetMouseButton(System.Int32)
  IL_0083 brfalse.s    IL_0099: ldloc.s V_4
  IL_0085 ldloc.s      V_4
  IL_0087 call         System.Boolean UnityEngine.Input::GetMouseButtonDown(System.Int32)
  IL_008c brtrue.s     IL_0099: ldloc.s V_4
  IL_008e ldarg.0      
  IL_008f ldc.i4.3     
  IL_0090 ldloc.s      V_4
  IL_0092 ldloc.0      
  IL_0093 ldloc.1      
  IL_0094 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunInputPass(UnityEngine.EventType,System.Int32,UnityEngine.Vector2,UnityEngine.EventModifiers)
  IL_0099 ldloc.s      V_4
  IL_009b ldc.i4.1     
  IL_009c add          
  IL_009d stloc.s      V_4
  IL_009f ldloc.s      V_4
  IL_00a1 ldc.i4.3     
  IL_00a2 blt.s        IL_007c: ldloc.s V_4
  IL_00a4 ldc.i4.0     
  IL_00a5 stloc.s      V_5
  IL_00a7 br.s         IL_00cd: ldloc.s V_5
  IL_00a9 ldloc.s      V_5
  IL_00ab call         System.Boolean UnityEngine.Input::GetMouseButtonUp(System.Int32)
  IL_00b0 brfalse.s    IL_00c7: ldloc.s V_5
  IL_00b2 ldarg.0      
  IL_00b3 ldc.i4.1     
  IL_00b4 ldloc.s      V_5
  IL_00b6 ldloc.0      
  IL_00b7 ldloc.1      
  IL_00b8 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunInputPass(UnityEngine.EventType,System.Int32,UnityEngine.Vector2,UnityEngine.EventModifiers)
  IL_00bd ldloc.s      V_5
  IL_00bf brtrue.s     IL_00c7: ldloc.s V_5
  IL_00c1 ldc.i4.0     
  IL_00c2 call         System.Void UnityEngine.GUIUtility::set_hotControl(System.Int32)
  IL_00c7 ldloc.s      V_5
  IL_00c9 ldc.i4.1     
  IL_00ca add          
  IL_00cb stloc.s      V_5
  IL_00cd ldloc.s      V_5
  IL_00cf ldc.i4.3     
  IL_00d0 blt.s        IL_00a9: ldloc.s V_5
  IL_00d2 ldarg.0      
  IL_00d3 ldloc.0      
  IL_00d4 ldloc.1      
  IL_00d5 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::DispatchKeyboard(UnityEngine.Vector2,UnityEngine.EventModifiers)
  IL_00da call         UnityEngine.Vector2 UnityEngine.Input::get_mouseScrollDelta()
  IL_00df stloc.2      
  IL_00e0 ldloc.2      
  IL_00e1 ldfld        System.Single UnityEngine.Vector2::x
  IL_00e6 ldc.r4       0
  IL_00eb bne.un.s     IL_00fa: ldarg.0
  IL_00ed ldloc.2      
  IL_00ee ldfld        System.Single UnityEngine.Vector2::y
  IL_00f3 ldc.r4       0
  IL_00f8 beq.s        IL_0114: leave.s IL_0156
  IL_00fa ldarg.0      
  IL_00fb ldc.i4.8     
  IL_00fc ldc.i4.0     
  IL_00fd ldloc.0      
  IL_00fe ldloc.1      
  IL_00ff ldc.i4.0     
  IL_0100 ldarg.0      
  IL_0101 ldfld        UnityEngine.Vector2 RimWorldWaylith.Imgui.ImguiDispatch::_mouseDelta
  IL_0106 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunPass(UnityEngine.EventType,System.Int32,UnityEngine.Vector2,UnityEngine.EventModifiers,System.Boolean,UnityEngine.Vector2)
  IL_010b ldarg.0      
  IL_010c ldloc.0      
  IL_010d ldloc.2      
  IL_010e ldloc.1      
  IL_010f call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunScrollPass(UnityEngine.Vector2,UnityEngine.Vector2,UnityEngine.EventModifiers)
  IL_0114 leave.s      IL_0156: ret
  IL_0116 stloc.s      V_6
  IL_0118 call         System.IO.TextWriter System.Console::get_Error()
  IL_011d ldc.i4.s     38
  IL_011f ldc.i4.1     
  IL_0120 newobj       System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(System.Int32,System.Int32)
  IL_0125 stloc.s      V_7
  IL_0127 ldloca.s     V_7
  IL_0129 ldstr        [ImguiDispatch] input dispatch threw: 
  IL_012e call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_0133 ldloca.s     V_7
  IL_0135 ldloc.s      V_6
  IL_0137 call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<System.Exception>(!!0)
  IL_013c ldloca.s     V_7
  IL_013e call         System.String System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
  IL_0143 callvirt     System.Void System.IO.TextWriter::WriteLine(System.String)
  IL_0148 leave.s      IL_0156: ret
  IL_014a ldarg.0      
  IL_014b ldfld        RimWorldWaylith.Imgui.ImGuiGuiBackend RimWorldWaylith.Imgui.ImguiDispatch::backend
  IL_0150 callvirt     System.Void RimWorldWaylith.Imgui.ImGuiGuiBackend::EndInputPhase()
  IL_0155 endfinally   
  IL_0156 ret          
### RimWorldWaylith.Imgui.ImguiDispatch::DispatchKeyboard(Vector2,EventModifiers)
  IL_0000 ldarg.0      
  IL_0001 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::EnsureCharHook()
  IL_0006 ldarg.2      
  IL_0007 ldc.i4.2     
  IL_0008 and          
  IL_0009 ldc.i4.0     
  IL_000a cgt.un       
  IL_000c stloc.0      
  IL_000d ldarg.0      
  IL_000e ldfld        System.Collections.Generic.List`1<System.Char> RimWorldWaylith.Imgui.ImguiDispatch::_typedChars
  IL_0013 callvirt     System.Int32 System.Collections.Generic.List`1<System.Char>::get_Count()
  IL_0018 ldc.i4.0     
  IL_0019 ble.s        IL_004f: ldsfld UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::ControlKeys
  IL_001b ldarg.0      
  IL_001c ldfld        System.Collections.Generic.List`1<System.Char> RimWorldWaylith.Imgui.ImguiDispatch::_typedChars
  IL_0021 callvirt     !0[] System.Collections.Generic.List`1<System.Char>::ToArray()
  IL_0026 ldarg.0      
  IL_0027 ldfld        System.Collections.Generic.List`1<System.Char> RimWorldWaylith.Imgui.ImguiDispatch::_typedChars
  IL_002c callvirt     System.Void System.Collections.Generic.List`1<System.Char>::Clear()
  IL_0031 stloc.1      
  IL_0032 ldc.i4.0     
  IL_0033 stloc.2      
  IL_0034 br.s         IL_0049: ldloc.2
  IL_0036 ldloc.1      
  IL_0037 ldloc.2      
  IL_0038 ldelem.u2    
  IL_0039 stloc.3      
  IL_003a ldarg.0      
  IL_003b ldc.i4.0     
  IL_003c ldloc.3      
  IL_003d ldarg.1      
  IL_003e ldarg.2      
  IL_003f ldc.i4.4     
  IL_0040 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_0045 ldloc.2      
  IL_0046 ldc.i4.1     
  IL_0047 add          
  IL_0048 stloc.2      
  IL_0049 ldloc.2      
  IL_004a ldloc.1      
  IL_004b ldlen        
  IL_004c conv.i4      
  IL_004d blt.s        IL_0036: ldloc.1
  IL_004f ldsfld       UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::ControlKeys
  IL_0054 stloc.s      V_4
  IL_0056 ldc.i4.0     
  IL_0057 stloc.2      
  IL_0058 br.s         IL_0089: ldloc.2
  IL_005a ldloc.s      V_4
  IL_005c ldloc.2      
  IL_005d ldelem.i4    
  IL_005e stloc.s      V_5
  IL_0060 ldloc.s      V_5
  IL_0062 call         System.Boolean UnityStubs.Internal.RawKeys::GetKeyDownOrRepeat(UnityEngine.KeyCode)
  IL_0067 brfalse.s    IL_0085: ldloc.2
  IL_0069 call         System.Boolean System.OperatingSystem::IsWindows()
  IL_006e brfalse.s    IL_0079: ldarg.0
  IL_0070 ldloc.s      V_5
  IL_0072 call         System.Boolean RimWorldWaylith.WindowsImeBridge::Consumed(UnityEngine.KeyCode)
  IL_0077 brtrue.s     IL_0085: ldloc.2
  IL_0079 ldarg.0      
  IL_007a ldloc.s      V_5
  IL_007c ldc.i4.0     
  IL_007d ldarg.1      
  IL_007e ldarg.2      
  IL_007f ldc.i4.4     
  IL_0080 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_0085 ldloc.2      
  IL_0086 ldc.i4.1     
  IL_0087 add          
  IL_0088 stloc.2      
  IL_0089 ldloc.2      
  IL_008a ldloc.s      V_4
  IL_008c ldlen        
  IL_008d conv.i4      
  IL_008e blt.s        IL_005a: ldloc.s V_4
  IL_0090 ldsfld       UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::ModifierKeys
  IL_0095 stloc.s      V_4
  IL_0097 ldc.i4.0     
  IL_0098 stloc.2      
  IL_0099 br.s         IL_00ba: ldloc.2
  IL_009b ldloc.s      V_4
  IL_009d ldloc.2      
  IL_009e ldelem.i4    
  IL_009f stloc.s      V_6
  IL_00a1 ldloc.s      V_6
  IL_00a3 call         System.Boolean UnityStubs.Internal.RawKeys::GetKeyDown(UnityEngine.KeyCode)
  IL_00a8 brfalse.s    IL_00b6: ldloc.2
  IL_00aa ldarg.0      
  IL_00ab ldloc.s      V_6
  IL_00ad ldc.i4.0     
  IL_00ae ldarg.1      
  IL_00af ldarg.2      
  IL_00b0 ldc.i4.4     
  IL_00b1 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_00b6 ldloc.2      
  IL_00b7 ldc.i4.1     
  IL_00b8 add          
  IL_00b9 stloc.2      
  IL_00ba ldloc.2      
  IL_00bb ldloc.s      V_4
  IL_00bd ldlen        
  IL_00be conv.i4      
  IL_00bf blt.s        IL_009b: ldloc.s V_4
  IL_00c1 ldloc.0      
  IL_00c2 brfalse.s    IL_00fe: call System.Boolean UnityStubs.Internal.TextFocus::get_CapturesText()
  IL_00c4 ldsfld       UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::EditShortcutKeys
  IL_00c9 stloc.s      V_4
  IL_00cb ldc.i4.0     
  IL_00cc stloc.2      
  IL_00cd br.s         IL_00f7: ldloc.2
  IL_00cf ldloc.s      V_4
  IL_00d1 ldloc.2      
  IL_00d2 ldelem.i4    
  IL_00d3 stloc.s      V_7
  IL_00d5 ldloc.s      V_7
  IL_00d7 call         System.Boolean UnityStubs.Internal.RawKeys::GetKeyDownOrRepeat(UnityEngine.KeyCode)
  IL_00dc brfalse.s    IL_00f3: ldloc.2
  IL_00de ldloc.s      V_7
  IL_00e0 call         System.Boolean UnityStubs.Internal.TextFocus::Consumes(UnityEngine.KeyCode)
  IL_00e5 brfalse.s    IL_00f3: ldloc.2
  IL_00e7 ldarg.0      
  IL_00e8 ldloc.s      V_7
  IL_00ea ldc.i4.0     
  IL_00eb ldarg.1      
  IL_00ec ldarg.2      
  IL_00ed ldc.i4.4     
  IL_00ee call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_00f3 ldloc.2      
  IL_00f4 ldc.i4.1     
  IL_00f5 add          
  IL_00f6 stloc.2      
  IL_00f7 ldloc.2      
  IL_00f8 ldloc.s      V_4
  IL_00fa ldlen        
  IL_00fb conv.i4      
  IL_00fc blt.s        IL_00cf: ldloc.s V_4
  IL_00fe call         System.Boolean UnityStubs.Internal.TextFocus::get_CapturesText()
  IL_0103 brtrue.s     IL_013f: ldsfld UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::ControlKeys
  IL_0105 ldsfld       UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::GameKeys
  IL_010a stloc.s      V_4
  IL_010c ldc.i4.0     
  IL_010d stloc.2      
  IL_010e br.s         IL_0138: ldloc.2
  IL_0110 ldloc.s      V_4
  IL_0112 ldloc.2      
  IL_0113 ldelem.i4    
  IL_0114 stloc.s      V_8
  IL_0116 ldloc.s      V_8
  IL_0118 call         System.Boolean UnityStubs.Internal.RawKeys::GetKeyDownOrRepeat(UnityEngine.KeyCode)
  IL_011d brfalse.s    IL_0134: ldloc.2
  IL_011f ldloc.s      V_8
  IL_0121 call         System.Boolean UnityStubs.Internal.TextFocus::Consumes(UnityEngine.KeyCode)
  IL_0126 brtrue.s     IL_0134: ldloc.2
  IL_0128 ldarg.0      
  IL_0129 ldloc.s      V_8
  IL_012b ldc.i4.0     
  IL_012c ldarg.1      
  IL_012d ldarg.2      
  IL_012e ldc.i4.4     
  IL_012f call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_0134 ldloc.2      
  IL_0135 ldc.i4.1     
  IL_0136 add          
  IL_0137 stloc.2      
  IL_0138 ldloc.2      
  IL_0139 ldloc.s      V_4
  IL_013b ldlen        
  IL_013c conv.i4      
  IL_013d blt.s        IL_0110: ldloc.s V_4
  IL_013f ldsfld       UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::ControlKeys
  IL_0144 stloc.s      V_4
  IL_0146 ldc.i4.0     
  IL_0147 stloc.2      
  IL_0148 br.s         IL_0169: ldloc.2
  IL_014a ldloc.s      V_4
  IL_014c ldloc.2      
  IL_014d ldelem.i4    
  IL_014e stloc.s      V_9
  IL_0150 ldloc.s      V_9
  IL_0152 call         System.Boolean UnityStubs.Internal.RawKeys::GetKeyUp(UnityEngine.KeyCode)
  IL_0157 brfalse.s    IL_0165: ldloc.2
  IL_0159 ldarg.0      
  IL_015a ldloc.s      V_9
  IL_015c ldc.i4.0     
  IL_015d ldarg.1      
  IL_015e ldarg.2      
  IL_015f ldc.i4.5     
  IL_0160 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_0165 ldloc.2      
  IL_0166 ldc.i4.1     
  IL_0167 add          
  IL_0168 stloc.2      
  IL_0169 ldloc.2      
  IL_016a ldloc.s      V_4
  IL_016c ldlen        
  IL_016d conv.i4      
  IL_016e blt.s        IL_014a: ldloc.s V_4
  IL_0170 ldsfld       UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::GameKeys
  IL_0175 stloc.s      V_4
  IL_0177 ldc.i4.0     
  IL_0178 stloc.2      
  IL_0179 br.s         IL_019a: ldloc.2
  IL_017b ldloc.s      V_4
  IL_017d ldloc.2      
  IL_017e ldelem.i4    
  IL_017f stloc.s      V_10
  IL_0181 ldloc.s      V_10
  IL_0183 call         System.Boolean UnityStubs.Internal.RawKeys::GetKeyUp(UnityEngine.KeyCode)
  IL_0188 brfalse.s    IL_0196: ldloc.2
  IL_018a ldarg.0      
  IL_018b ldloc.s      V_10
  IL_018d ldc.i4.0     
  IL_018e ldarg.1      
  IL_018f ldarg.2      
  IL_0190 ldc.i4.5     
  IL_0191 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_0196 ldloc.2      
  IL_0197 ldc.i4.1     
  IL_0198 add          
  IL_0199 stloc.2      
  IL_019a ldloc.2      
  IL_019b ldloc.s      V_4
  IL_019d ldlen        
  IL_019e conv.i4      
  IL_019f blt.s        IL_017b: ldloc.s V_4
  IL_01a1 ldsfld       UnityEngine.KeyCode[] RimWorldWaylith.Imgui.ImguiDispatch::ModifierKeys
  IL_01a6 stloc.s      V_4
  IL_01a8 ldc.i4.0     
  IL_01a9 stloc.2      
  IL_01aa br.s         IL_01cb: ldloc.2
  IL_01ac ldloc.s      V_4
  IL_01ae ldloc.2      
  IL_01af ldelem.i4    
  IL_01b0 stloc.s      V_11
  IL_01b2 ldloc.s      V_11
  IL_01b4 call         System.Boolean UnityStubs.Internal.RawKeys::GetKeyUp(UnityEngine.KeyCode)
  IL_01b9 brfalse.s    IL_01c7: ldloc.2
  IL_01bb ldarg.0      
  IL_01bc ldloc.s      V_11
  IL_01be ldc.i4.0     
  IL_01bf ldarg.1      
  IL_01c0 ldarg.2      
  IL_01c1 ldc.i4.5     
  IL_01c2 call         System.Void RimWorldWaylith.Imgui.ImguiDispatch::RunKeyPass(UnityEngine.KeyCode,System.Char,UnityEngine.Vector2,UnityEngine.EventModifiers,UnityEngine.EventType)
  IL_01c7 ldloc.2      
  IL_01c8 ldc.i4.1     
  IL_01c9 add          
  IL_01ca stloc.2      
  IL_01cb ldloc.2      
  IL_01cc ldloc.s      V_4
  IL_01ce ldlen        
  IL_01cf conv.i4      
  IL_01d0 blt.s        IL_01ac: ldloc.s V_4
  IL_01d2 ret          
### RimWorldWaylith.Imgui.ImguiDispatch::Dispatch(Vector2,Boolean)
  IL_0000 call         UnityEngine.Matrix4x4 UnityEngine.Matrix4x4::get_identity()
  IL_0005 call         System.Void UnityEngine.GUI::set_matrix(UnityEngine.Matrix4x4)
  IL_000a ldstr        
  IL_000f call         System.Void UnityEngine.GUI::set_tooltip(System.String)
  IL_0014 call         System.Void UnityEngine.GUIUtility::ResetControlIds()
  IL_0019 call         System.Void UnityEngine.GUIUtility::ResetGlobalState()
  IL_001e ldarg.0      
  IL_001f ldfld        RimWorldWaylith.Imgui.ImGuiGuiBackend RimWorldWaylith.Imgui.ImguiDispatch::backend
  IL_0024 ldarg.2      
  IL_0025 ldarg.1      
  IL_0026 callvirt     System.Void RimWorldWaylith.Imgui.ImGuiGuiBackend::BeginPass(System.Boolean,UnityEngine.Vector2)
  IL_002b ldc.i4.s     29
  IL_002d ldc.i4.1     
  IL_002e newobj       System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(System.Int32,System.Int32)
  IL_0033 stloc.2      
  IL_0034 ldloca.s     V_2
  IL_0036 ldstr        GUI.DispatchInputToWindows (
  IL_003b call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_0040 ldloca.s     V_2
  IL_0042 call         UnityEngine.Event UnityEngine.Event::get_current()
  IL_0047 callvirt     UnityEngine.EventType UnityEngine.Event::get_type()
  IL_004c call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<UnityEngine.EventType>(!!0)
  IL_0051 ldloca.s     V_2
  IL_0053 ldstr        )
  IL_0058 call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_005d ldloca.s     V_2
  IL_005f call         System.String System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
  IL_0064 call         Waylith.Profiling.FrameProfiler/ScopeHandle Waylith.Profiling.FrameProfiler::Scope(System.String)
  IL_0069 stloc.1      
  IL_006a call         System.Void UnityEngine.GUI::DispatchInputToWindows()
  IL_006f leave.s      IL_007f: call UnityEngine.Event UnityEngine.Event::get_current()
  IL_0071 ldloca.s     V_1
  IL_0073 constrained. Waylith.Profiling.FrameProfiler/ScopeHandle
  IL_0079 callvirt     System.Void System.IDisposable::Dispose()
  IL_007e endfinally   
  IL_007f call         UnityEngine.Event UnityEngine.Event::get_current()
  IL_0084 stloc.0      
  IL_0085 ldarg.0      
  IL_0086 ldfld        RimWorldWaylith.Imgui.ImGuiGuiBackend RimWorldWaylith.Imgui.ImguiDispatch::backend
  IL_008b callvirt     System.Boolean RimWorldWaylith.Imgui.ImGuiGuiBackend::get_InlineControlsObscured()
  IL_0090 stloc.3      
  IL_0091 ldloc.3      
  IL_0092 brfalse.s    IL_00cc: ldloc.3
  IL_0094 ldloc.0      
  IL_0095 callvirt     UnityEngine.EventType UnityEngine.Event::get_rawType()
  IL_009a stloc.s      V_4
  IL_009c ldloc.s      V_4
  IL_009e switch       Mono.Cecil.Cil.Instruction[]
  IL_00bf br.s         IL_00c6: ldc.i4.0
  IL_00c1 ldc.i4.1     
  IL_00c2 stloc.s      V_5
  IL_00c4 br.s         IL_00c9: ldloc.s V_5
  IL_00c6 ldc.i4.0     
  IL_00c7 stloc.s      V_5
  IL_00c9 ldloc.s      V_5
  IL_00cb stloc.3      
  IL_00cc ldloc.3      
  IL_00cd brfalse.s    IL_00d7: ldc.i4.8
  IL_00cf ldloc.0      
  IL_00d0 ldc.i4.s     12
  IL_00d2 callvirt     System.Void UnityEngine.Event::set_type(UnityEngine.EventType)
  IL_00d7 ldc.i4.8     
  IL_00d8 ldc.i4.1     
  IL_00d9 newobj       System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(System.Int32,System.Int32)
  IL_00de stloc.s      V_6
  IL_00e0 ldloca.s     V_6
  IL_00e2 ldstr        OnGUI (
  IL_00e7 call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_00ec ldloca.s     V_6
  IL_00ee ldloc.0      
  IL_00ef callvirt     UnityEngine.EventType UnityEngine.Event::get_rawType()
  IL_00f4 call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<UnityEngine.EventType>(!!0)
  IL_00f9 ldloca.s     V_6
  IL_00fb ldstr        )
  IL_0100 call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_0105 ldloca.s     V_6
  IL_0107 call         System.String System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
  IL_010c call         Waylith.Profiling.FrameProfiler/ScopeHandle Waylith.Profiling.FrameProfiler::Scope(System.String)
  IL_0111 stloc.1      
  IL_0112 call         Waylith.UnityCompat.UnityRuntime Waylith.UnityCompat.UnityRuntime::get_Current()
  IL_0117 dup          
  IL_0118 brtrue.s     IL_011d: call Waylith.UnityCompat.UnityWorld Waylith.UnityCompat.UnityRuntime::get_World()
  IL_011a pop          
  IL_011b br.s         IL_013c: leave.s IL_014c
  IL_011d call         Waylith.UnityCompat.UnityWorld Waylith.UnityCompat.UnityRuntime::get_World()
  IL_0122 ldloc.0      
  IL_0123 callvirt     UnityEngine.EventType UnityEngine.Event::get_rawType()
  IL_0128 ldc.i4.7     
  IL_0129 ceq          
  IL_012b ldarg.0      
  IL_012c ldfld        System.Action`1<System.Object> RimWorldWaylith.Imgui.ImguiDispatch::beginBehaviourGUI
  IL_0131 ldarg.0      
  IL_0132 ldfld        System.Action`1<System.Object> RimWorldWaylith.Imgui.ImguiDispatch::endBehaviourGUI
  IL_0137 callvirt     System.Void Waylith.UnityCompat.UnityWorld::DispatchOnGUI(System.Boolean,System.Action`1<System.Object>,System.Action`1<System.Object>)
  IL_013c leave.s      IL_014c: ldc.i4.s 28
  IL_013e ldloca.s     V_1
  IL_0140 constrained. Waylith.Profiling.FrameProfiler/ScopeHandle
  IL_0146 callvirt     System.Void System.IDisposable::Dispose()
  IL_014b endfinally   
  IL_014c ldc.i4.s     28
  IL_014e ldc.i4.1     
  IL_014f newobj       System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(System.Int32,System.Int32)
  IL_0154 stloc.s      V_7
  IL_0156 ldloca.s     V_7
  IL_0158 ldstr        GUI.ProcessPendingWindows (
  IL_015d call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_0162 ldloca.s     V_7
  IL_0164 ldloc.0      
  IL_0165 callvirt     UnityEngine.EventType UnityEngine.Event::get_rawType()
  IL_016a call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<UnityEngine.EventType>(!!0)
  IL_016f ldloca.s     V_7
  IL_0171 ldstr        )
  IL_0176 call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_017b ldloca.s     V_7
  IL_017d call         System.String System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
  IL_0182 call         Waylith.Profiling.FrameProfiler/ScopeHandle Waylith.Profiling.FrameProfiler::Scope(System.String)
  IL_0187 stloc.1      
  IL_0188 call         System.Void UnityEngine.GUI::ProcessPendingWindows()
  IL_018d leave.s      IL_019d: leave.s IL_01e4
  IL_018f ldloca.s     V_1
  IL_0191 constrained. Waylith.Profiling.FrameProfiler/ScopeHandle
  IL_0197 callvirt     System.Void System.IDisposable::Dispose()
  IL_019c endfinally   
  IL_019d leave.s      IL_01e4: ret
  IL_019f stloc.s      V_8
  IL_01a1 call         System.Void UnityEngine.GUI::ClearPendingWindows()
  IL_01a6 call         System.IO.TextWriter System.Console::get_Error()
  IL_01ab ldc.i4.s     29
  IL_01ad ldc.i4.1     
  IL_01ae newobj       System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(System.Int32,System.Int32)
  IL_01b3 stloc.s      V_9
  IL_01b5 ldloca.s     V_9
  IL_01b7 ldstr        [ImguiDispatch] OnGUI threw: 
  IL_01bc call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(System.String)
  IL_01c1 ldloca.s     V_9
  IL_01c3 ldloc.s      V_8
  IL_01c5 call         System.Void System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<System.Exception>(!!0)
  IL_01ca ldloca.s     V_9
  IL_01cc call         System.String System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
  IL_01d1 callvirt     System.Void System.IO.TextWriter::WriteLine(System.String)
  IL_01d6 leave.s      IL_01e4: ret
  IL_01d8 ldarg.0      
  IL_01d9 ldfld        RimWorldWaylith.Imgui.ImGuiGuiBackend RimWorldWaylith.Imgui.ImguiDispatch::backend
  IL_01de callvirt     System.Void RimWorldWaylith.Imgui.ImGuiGuiBackend::EndPass()
  IL_01e3 endfinally   
  IL_01e4 ret          
