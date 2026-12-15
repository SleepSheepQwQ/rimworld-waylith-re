using System;
using System.Collections.Generic;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v24: checkbox snap-back fix, deduped at ToggleInvisibleDraggable by RECT VALUE.
    ///
    /// ROOT CAUSE (confirmed on device + CI + three sub-agents): ImguiDispatch runs a mouseDown pass
    /// and a mouseUp pass in the SAME frame, and ButtonControl.BeginFrame() clears the down/up edge
    /// flags only once per frame, so both passes see GetMouseButtonDown(0) and GetMouseButtonUp(0)
    /// true. ButtonInvisibleDraggable re-arms its active control on BOTH passes and returns Pressed
    /// on BOTH -> ToggleInvisibleDraggable flips checkOn twice -> snap-back.
    ///
    /// Why this layer (not ButtonInvisibleDraggable, not Input):
    ///  - Input layer: a global consume starves other widgets (v20, device-confirmed no response).
    ///  - ButtonInvisibleDraggable layer: faking its return value also hits 4 non-checkbox callers
    ///    (ButtonTextDraggable etc.) - v23's weakness (sub-agent confirmed).
    ///  - ToggleInvisibleDraggable is checkbox-only, so deduping here touches nothing but checkboxes.
    ///
    /// Dedup key = the Rect VALUE (value equality, not GetHashCode int which collides). The same
    /// checkbox draws on the same Rect every frame; two different checkboxes have different rects.
    ///
    /// Safety: if Time.frameCount cannot be reflected, dedup is DISABLED (every press passes through)
    /// instead of silently returning frame 0 and permanently suppressing (v23's failure mode).
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static bool _dedupEnabled;
        private static int _seenFrame = -1;
        private static readonly List<object> _handledThisFrame = new List<object>();
        private static PropertyInfo _frameCount;   // UnityEngine.Time.frameCount (reflection only)

        internal static void Bind()
        {
            try
            {
                Type t = Refl.T("UnityEngine.Time");
                if (t != null) _frameCount = t.GetProperty("frameCount", BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Static);
                _dedupEnabled = _frameCount != null;
                if (!_dedupEnabled) Refl.Warn("toggle fix: Time.frameCount not reflected - dedup DISABLED (snap-back may persist)");
            }
            catch { _dedupEnabled = false; }
        }

        private static int CurrentFrame()
        {
            if (!_dedupEnabled) return 0;
            try { return (int)_frameCount.GetValue(null); } catch { return 0; }
        }

        /// <summary>Prefix on Verse.Widgets.ToggleInvisibleDraggable: a second call for the same rect
        /// in the same frame is the snap-back double-toggle; skip it so checkOn flips once.</summary>
        internal static bool ToggleInvisibleDraggable_Prefix<T>(T rect, ref bool checkOn, bool doMouseoverSound, bool paintable)
        {
            if (!_dedupEnabled) return true;
            int frame = CurrentFrame();
            if (frame != _seenFrame)
            {
                _seenFrame = frame;
                _handledThisFrame.Clear();
            }
            object key = rect;
            for (int i = 0; i < _handledThisFrame.Count; i++)
            {
                if (_handledThisFrame[i].Equals(key)) return false;   // same rect this frame -> skip
            }
            _handledThisFrame.Add(key);
            return true;
        }
    }
}
