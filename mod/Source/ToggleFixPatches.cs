using System;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v17: ROOT CAUSE (from decompiled ButtonControl): WasPressedThisFrame / WasReleasedThisFrame
    /// are only cleared by ButtonControl.BeginFrame() once PER FRAME, but ImguiDispatch runs several
    /// OnGUI passes in the SAME frame (mouseDown pass + mouseUp pass + draw pass). A fast touch queues
    /// press AND release before DispatchInput, so GetMouseButtonDown/GetMouseButtonUp stay true across
    /// all those passes and ButtonInvisibleDraggable returns Pressed on every pass -> the checkbox flips
    /// N times and snaps back.
    ///
    /// Fix: make GetMouseButtonDown / GetMouseButtonUp return the edge only ONCE per press/release
    /// (consume it on the first pass, return false on the later passes of the same frame). Both edges
    /// must be deduped, otherwise the mouseUp pass re-reports Pressed.
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static readonly bool[] _downConsumed = new bool[10];
        private static readonly bool[] _upConsumed = new bool[10];

        /// <summary>Prefix on UnityEngine.Input.GetMouseButtonDown(int) - edge true only once.</summary>
        internal static bool GetMouseButtonDown_Prefix(int button, MethodBase __original)
        {
            try
            {
                bool real = (bool)__original.Invoke(null, new object[] { button });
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
                Refl.Err("togglefix: " + e.Message);
                return true;
            }
        }

        /// <summary>Prefix on UnityEngine.Input.GetMouseButtonUp(int) - edge true only once.</summary>
        internal static bool GetMouseButtonUp_Prefix(int button, MethodBase __original)
        {
            try
            {
                bool real = (bool)__original.Invoke(null, new object[] { button });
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
                Refl.Err("togglefix: " + e.Message);
                return true;
            }
        }
    }
}
