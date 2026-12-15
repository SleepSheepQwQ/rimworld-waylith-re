using System;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v18: ROOT CAUSE (confirmed on device, agenttouchfix.log): the v17 patch used a Harmony
    /// prefix parameter `MethodBase __original`, but Harmony 3.0.0.0 refuses it for
    /// UnityEngine.Input.GetMouseButtonDown/GetMouseButtonUp ("No parameter at requested index
    /// __original"), so the patch FAILED to install and the checkbox kept snapping back.
    ///
    /// The consume-once idea is still right: ImguiDispatch runs a mouseDown pass and a mouseUp pass
    /// in the SAME frame, and both see GetMouseButtonDown/GetMouseButtonUp true, so
    /// ButtonInvisibleDraggable returns Pressed twice and the checkbox flips back.
    ///
    /// v18 avoids `__original` entirely: the prefix stores the original MethodInfo at install time
    /// and calls it through Invoke, then returns the deduped edge. No Harmony parameter injection, so
    /// it installs on Harmony 3.0.
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static readonly bool[] _downConsumed = new bool[10];
        private static readonly bool[] _upConsumed = new bool[10];

        private static MethodInfo _downOriginal;
        private static MethodInfo _upOriginal;

        /// <summary>Called from Bootstrap after the patch target is resolved; stores the originals.</summary>
        internal static void Bind(MethodInfo down, MethodInfo up)
        {
            _downOriginal = down;
            _upOriginal = up;
        }

        /// <summary>Prefix on UnityEngine.Input.GetMouseButtonDown(int) - edge true only once.</summary>
        internal static bool GetMouseButtonDown_Prefix(int button)
        {
            try
            {
                if (_downOriginal == null) return true;
                bool real = (bool)_downOriginal.Invoke(null, new object[] { button });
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

        /// <summary>Prefix on UnityEngine.Input.GetMouseButtonUp(int) - edge true only once.</summary>
        internal static bool GetMouseButtonUp_Prefix(int button)
        {
            try
            {
                if (_upOriginal == null) return true;
                bool real = (bool)_upOriginal.Invoke(null, new object[] { button });
                if (real)
                {
                    if (_upConsumed[button]) return false;      // already reported this release
                    _upConsumed[button] = true;
                    return true;
                }
                _upConsumed[button] = false;                   // pressed again -> allow next release
                return false;
            }
            catch (Exception e)
            {
                Refl.Err("togglefix up: " + e.Message);
                return true;
            }
        }
    }
}
