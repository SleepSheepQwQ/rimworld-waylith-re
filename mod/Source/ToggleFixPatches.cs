using System;
using System.Collections.Generic;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v25: checkbox snap-back fix, deduped by RECT VALUE at BOTH checkbox choke points.
    ///
    /// ROOT CAUSE (confirmed on device + CI + sub-agents): ImguiDispatch runs a mouseDown pass and a
    /// mouseUp pass in the SAME frame, and ButtonControl.BeginFrame() clears the down/up edge flags
    /// only once per frame, so both passes see the click. The checkbox entry point returns Pressed
    /// on BOTH passes -> checkOn flips twice -> snap-back.
    ///
    /// There are TWO checkbox families, and the OPTIONS WINDOW uses the GUI.Button one:
    ///  - GUI.Button family: Listing.CheckboxLabeled -> Widgets.CheckboxLabeled(Rect,string,ref bool)
    ///    @5008 -> ButtonInvisible -> GUI.Button. This is what Dialog_Options uses (sub-agent confirmed).
    ///  - Draggable family: Widgets.Checkbox / CheckboxLabeled(paintable) -> ToggleInvisibleDraggable
    ///    -> ButtonInvisibleDraggable -> GetMouseButtonDown.
    ///
    /// v24 only patched the Draggable family -> wrong layer for the options window. v25 patches BOTH:
    /// ButtonInvisible (GUI.Button path) and ToggleInvisibleDraggable (Draggable path), sharing one
    /// rect+frame dedup. Dedup key = Rect VALUE (Equals), not GetHashCode int (hash collisions).
    ///
    /// Safety: if Time.frameCount cannot be reflected, dedup is DISABLED (every press passes through)
    /// instead of silently returning frame 0 and permanently suppressing.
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

        /// <summary>Prefix on UnityEngine-adjacent Verse.Widgets.ButtonInvisible(Rect): the GUI.Button
        /// path used by the options window. A second call for the same rect in the same frame is the
        /// snap-back double-toggle; skip it so checkOn flips once.</summary>
        internal static bool ButtonInvisible_Prefix<T>(T butRect)
        {
            return Dedup(butRect);
        }

        /// <summary>Prefix on Verse.Widgets.ToggleInvisibleDraggable: the Draggable path. Same dedup.</summary>
        internal static bool ToggleInvisibleDraggable_Prefix<T>(T rect, ref bool checkOn, bool doMouseoverSound, bool paintable)
        {
            return Dedup(rect);
        }

        private static bool Dedup<T>(T key)
        {
            if (!_dedupEnabled) return true;
            int frame = CurrentFrame();
            if (frame != _seenFrame)
            {
                _seenFrame = frame;
                _handledThisFrame.Clear();
            }
            for (int i = 0; i < _handledThisFrame.Count; i++)
            {
                if (_handledThisFrame[i].Equals(key)) return false;   // same rect this frame -> skip
            }
            _handledThisFrame.Add(key);
            return true;
        }
    }
}
