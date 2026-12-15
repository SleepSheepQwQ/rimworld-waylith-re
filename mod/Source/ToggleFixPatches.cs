using System;
using System.Collections.Generic;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v22: checkbox snap-back fix, deduped per-widget by control id (not a global frame flag).
    ///
    /// ROOT CAUSE (confirmed on device): ImguiDispatch runs a mouseDown pass and a mouseUp pass in
    /// the SAME frame, and ButtonControl.BeginFrame() clears the down/up edge flags only once per
    /// frame, so both passes see GetMouseButtonDown(0) true. For a quick tap the mouseUp edge is also
    /// set in that frame, so ButtonInvisibleDraggable re-arms its active control on BOTH passes and
    /// returns DraggableResult.Pressed on BOTH -> ToggleInvisibleDraggable flips checkOn twice ->
    /// snap-back.
    ///
    /// v20 consumed GetMouseButtonDown once per press GLOBALLY, which starved every other widget
    /// that called it before the checkbox in the same frame -> the click did nothing.
    /// v21 deduped with one global frame flag, which wrongly collapsed a second checkbox in the
    /// same frame and faked the widget return value.
    ///
    /// v22 patches GUIUtility.GetControlID(FocusType, Rect) to remember the id a widget just got, then
    /// collapses a second Pressed for THAT SAME control id back to Idle. Each checkbox is keyed by
    /// its own control id, so two checkboxes pressed in the same frame never interfere, and no
    /// global state is faked.
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static int _lastControlId;
        private static int _seenFrame = -1;
        private static readonly HashSet<int> _pressedThisFrame = new HashSet<int>();
        private static PropertyInfo _frameCount;   // UnityEngine.Time.frameCount (reflection only)

        internal static void Bind()
        {
            try
            {
                Type t = AccessTools.TypeByName("UnityEngine.Time");
                if (t != null) _frameCount = t.GetProperty("frameCount", BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Static);
            }
            catch { }
        }

        private static int CurrentFrame()
        {
            if (_frameCount == null) return 0;
            try { return (int)_frameCount.GetValue(null); } catch { return 0; }
        }

        /// <summary>Postfix on UnityEngine.GUIUtility.GetControlID(FocusType, Rect): remember the id
        /// this widget just received, so the widget postfix can key on it.</summary>
        internal static void GetControlID_Postfix(int __result)
        {
            _lastControlId = __result;
        }

        /// <summary>Postfix on Verse.Widgets.ButtonInvisibleDraggable: a second Pressed for the same
        /// control id in the same frame is the snap-back double-toggle; collapse it to Idle.</summary>
        internal static void ButtonInvisibleDraggable_Postfix<T>(T butRect, bool doMouseoverSound, ref Verse.Widgets.DraggableResult __result)
        {
            if (__result != Verse.Widgets.DraggableResult.Pressed) return;
            int frame = CurrentFrame();
            if (frame != _seenFrame)
            {
                _seenFrame = frame;
                _pressedThisFrame.Clear();
            }
            int id = _lastControlId;
            if (_pressedThisFrame.Contains(id))
            {
                __result = Verse.Widgets.DraggableResult.Idle;
                return;
            }
            _pressedThisFrame.Add(id);
        }
    }
}
