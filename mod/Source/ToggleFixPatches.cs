using System;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v20: checkbox snap-back fix, reading the input edge DIRECTLY (no self-Invoke).
    ///
    /// ROOT CAUSE of snap-back (confirmed on device + CI): ImguiDispatch runs a mouseDown pass and a
    /// mouseUp pass in the SAME frame, and ButtonControl.BeginFrame() clears the down/up edge flags
    /// only once per frame, so both passes see GetMouseButtonDown(0) true. ButtonInvisibleDraggable
    /// returns Pressed on BOTH passes, flipping the checkbox twice -> snap-back.
    ///
    /// v19/v18 wrapped GetMouseButtonDown with a Harmony prefix that called the original through
    /// MethodInfo.Invoke. But Harmony 3.0 refuses the `__original` prefix parameter for these methods,
    /// so the prefix had to self-Invoke the patched method -- which recurses (the prefix re-fires on
    /// the Invoke) and stack-overflows the first time many widgets call GetMouseButtonDown in one
    /// frame (the options window). That caused a native crash on opening Options.
    ///
    /// v20 reads the underlying edge DIRECTLY -- Mouse.current.GetButtonControl(button).WasPressedThisFrame
    /// (the exact expression UnityEngine.Input.GetMouseButtonDown evaluates) -- without Invoke-ing the
    /// patched method, so there is no recursion. It then consumes the edge once per press.
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static readonly bool[] _downConsumed = new bool[10];

        private static PropertyInfo _mouseCurrent;      // Mouse.current
        private static MethodInfo _getButtonControl;   // Mouse.GetButtonControl(int)
        private static PropertyInfo _wasPressedThisFrame; // control.WasPressedThisFrame

        /// <summary>Called from Bootstrap after the patch target is resolved; caches the reflection.</summary>
        internal static void Bind(MethodInfo down)
        {
            try
            {
                Assembly asm = down.DeclaringType?.Assembly;
                Type mouseType = asm?.GetType("UnityEngine.InputSystem.Mouse");
                if (mouseType != null)
                {
                    _mouseCurrent = mouseType.GetProperty("current", BindingFlags.Public | BindingFlags.Static);
                    _getButtonControl = mouseType.GetMethod("GetButtonControl", BindingFlags.Instance | BindingFlags.NonPublic, null, new[] { typeof(int) }, null);
                }
                if (_getButtonControl != null && _getButtonControl.ReturnType != null)
                {
                    _wasPressedThisFrame = _getButtonControl.ReturnType.GetProperty("WasPressedThisFrame", BindingFlags.Instance | BindingFlags.NonPublic | BindingFlags.Public);
                }
            }
            catch { }
        }

        /// <summary>Prefix on UnityEngine.Input.GetMouseButtonDown(int) - edge true only once per press.</summary>
        internal static bool GetMouseButtonDown_Prefix(int button)
        {
            try
            {
                if (button < 0 || button > 9) return true;
                bool real = ReadPressedThisFrame(button);
                if (real)
                {
                    if (_downConsumed[button]) return false;   // already reported this press
                    _downConsumed[button] = true;
                    return true;
                }
                _downConsumed[button] = false;                 // button up again -> allow next press
                return false;
            }
            catch (Exception e)
            {
                Refl.Err("togglefix down: " + e.Message);
                return true;
            }
        }

        /// <summary>Replicates UnityEngine.Input.GetMouseButtonDown(button) exactly (Mouse.current.GetButtonControl(button)?.WasPressedThisFrame == true)
        /// WITHOUT invoking the patched method, so no Harmony prefix recursion / stack overflow.</summary>
        private static bool ReadPressedThisFrame(int button)
        {
            if (_mouseCurrent == null || _getButtonControl == null || _wasPressedThisFrame == null)
            {
                return true;   // reflection unavailable: fall back to original behaviour (return true)
            }
            object mouse = _mouseCurrent.GetValue(null);
            if (mouse == null) return false;
            object control = _getButtonControl.Invoke(mouse, new object[] { button });
            if (control == null) return false;
            return (bool)_wasPressedThisFrame.GetValue(control);
        }
    }
}
