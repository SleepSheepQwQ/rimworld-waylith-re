using System;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v19: checkbox snap-back fix, refined to consume ONLY GetMouseButtonDown.
    ///
    /// ROOT CAUSE (confirmed on device, agenttouchfix.log): ImguiDispatch runs a mouseDown pass
    /// and a mouseUp pass in the SAME frame, and ButtonControl.BeginFrame() clears the down/up
    /// edge flags only once per frame, so both passes see GetMouseButtonDown(0) true. That makes
    /// Verse.Widgets.ButtonInvisibleDraggable return Pressed on BOTH passes, flipping the checkbox
    /// twice -> snap-back.
    ///
    /// The earlier v18 consumed BOTH GetMouseButtonDown and GetMouseButtonUp. A CI probe
    /// (ci/toggledrag) proved that does NOT break drag detection, but it does introduce a narrow
    /// regression: in one OnGUI pass, the first widget consumes the GetMouseButtonUp edge, so a
    /// LATER release-dependent widget in the same pass reads false (a "steal" of the release edge).
    ///
    /// v19 consumes ONLY GetMouseButtonDown and leaves GetMouseButtonUp untouched. That still fixes
    /// snap-back (the mouseUp pass sees GetMouseButtonDown false and returns Idle), keeps drag
    /// intact, and removes the multi-widget release-edge steal entirely.
    ///
    /// Harmony 3.0 install: no `__original` prefix parameter (Harmony 3.0 refuses it for these
    /// methods); the prefix stores the original MethodInfo at install time and calls it via Invoke.
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static readonly bool[] _downConsumed = new bool[10];

        private static MethodInfo _downOriginal;

        /// <summary>Called from Bootstrap after the patch target is resolved; stores the original.</summary>
        internal static void Bind(MethodInfo down)
        {
            _downOriginal = down;
        }

        /// <summary>Prefix on UnityEngine.Input.GetMouseButtonDown(int) - edge true only once per press.</summary>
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
    }
}
