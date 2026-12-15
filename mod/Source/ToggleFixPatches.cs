using System;
using System.Collections.Generic;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v26: keep the one fix that is definitely correct (ToggleInvisibleDraggable dedup) and add
    /// DIAGNOSTICS to the GUI.Button path so the next device tap tells us the real snap-back cause.
    ///
    /// What we know for sure:
    ///  - ToggleInvisibleDraggable (Draggable path) reads GetMouseButtonDown/Up edge flags, which are
    ///    true on BOTH the mouseDown pass and the mouseUp pass in one frame -> returns Pressed twice
    ///    -> checkOn flips twice -> snap-back. Dedup here is CORRECT (sub-agent confirmed from stubs).
    ///  - ButtonInvisible -> GUI.Button reads Event.current with a down->up STATE MACHINE
    ///    (_buttonDownRect/_buttonDownButton/_buttonDownActive): mouseDown pass returns false, mouseUp
    ///    pass returns true -> returns true EXACTLY ONCE per click. It does NOT double-fire
    ///    (sub-agent confirmed from UnityStubs ButtonImpl). So deduping ButtonInvisible was based on a
    ///    FALSE premise (v25) -> removed.
    ///
    /// If the options-window snap-back is on the GUI.Button path, it is NOT double-fire; the cause is
    /// elsewhere (checkOn written twice / Prefs sync / render). v26 logs every CheckboxLabeled call
    /// (frame + rect + checkOn before/after) so one device tap yields the ground truth.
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

        private static string RectStr(object rect)
        {
            try
            {
                object x = rect.GetType().GetProperty("x").GetValue(rect, null);
                object y = rect.GetType().GetProperty("y").GetValue(rect, null);
                object w = rect.GetType().GetProperty("width").GetValue(rect, null);
                object h = rect.GetType().GetProperty("height").GetValue(rect, null);
                return "(" + x + "," + y + "," + w + "," + h + ")";
            }
            catch { return rect == null ? "null" : rect.ToString(); }
        }

        /// <summary>Prefix on Verse.Widgets.ToggleInvisibleDraggable: dedup (correct) + log.</summary>
        internal static bool ToggleInvisibleDraggable_Prefix<T>(T rect, ref bool checkOn, bool doMouseoverSound, bool paintable)
        {
            int frame = CurrentFrame();
            if (_dedupEnabled && frame != _seenFrame)
            {
                _seenFrame = frame;
                _handledThisFrame.Clear();
            }
            object key = rect;
            bool skip = false;
            if (_dedupEnabled)
            {
                for (int i = 0; i < _handledThisFrame.Count; i++)
                {
                    if (_handledThisFrame[i].Equals(key)) { skip = true; break; }
                }
            }
            Refl.Info("TOGGLE frame=" + frame + " rect=" + RectStr(rect) + " skip=" + skip + " checkOn=" + checkOn);
            if (skip) return false;
            if (_dedupEnabled) _handledThisFrame.Add(key);
            return true;
        }

        /// <summary>Diagnostic prefix on Verse.Widgets.CheckboxLabeled(Rect,string,ref bool): log the
        /// GUI.Button-path checkbox entry (frame + rect + checkOn before).</summary>
        internal static void CheckboxLabeled_Prefix<T>(T rect, string label, ref bool checkOn)
        {
            Refl.Info("CBLABEL frame=" + CurrentFrame() + " rect=" + RectStr(rect) + " label=" + label + " before=" + checkOn);
        }

        /// <summary>Diagnostic postfix: log checkOn after, so before/after per call is visible.</summary>
        internal static void CheckboxLabeled_Postfix<T>(T rect, string label, ref bool checkOn)
        {
            Refl.Info("CBLABEL frame=" + CurrentFrame() + " rect=" + RectStr(rect) + " after=" + checkOn);
        }
    }
}
