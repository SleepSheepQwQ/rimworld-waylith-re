using System;
using Verse;
using System.Reflection;

namespace AgentTouchFix
{
    /// <summary>
    /// v18: widget-level dedupe for the checkbox / two-state toggle snap-back.
    ///
    /// The input-level consume-once patch (ToggleFixPatches on UnityEngine.Input.GetMouseButtonDown/Up)
    /// did not stop the snap-back, so this patch works one layer up, on the widget that actually flips
    /// the value: Verse.Widgets.ButtonInvisibleDraggable.
    ///
    /// Root cause: one tap = press + release, and ImguiDispatch runs several OnGUI passes in the SAME
    /// frame (mouseDown pass + mouseUp pass + repaint pass). ButtonControl.BeginFrame() only clears the
    /// WasPressedThisFrame / WasReleasedThisFrame edges once per frame, so GetMouseButtonDown(0) and
    /// GetMouseButtonUp(0) stay true across every pass and ButtonInvisibleDraggable returns
    /// Verse.Widgets.DraggableResult.Pressed on every pass -> ToggleInvisibleDraggable flips checkOn N times and the
    /// value snaps straight back to where it started.
    ///
    /// Fix: ButtonInvisibleDraggable may return Pressed at most once per press gesture. A per-frame
    /// flag records that a Pressed was already returned this frame; the first pass runs the original
    /// (the postfix marks Pressed), any later pass in the same frame short-circuits to Idle. The flag
    /// self-clears as soon as GetMouseButtonDown(0) is no longer live, so no frame-end hook is needed
    /// and a genuine second tap in a later frame still toggles.
    /// </summary>
    internal static class WidgetDedupePatches
    {
        private static MethodInfo _getMouseButtonDown;
        private static bool _inputResolved;

        private static bool _pressedThisFrame;

        private static MethodInfo GetDown()
        {
            if (_inputResolved) return _getMouseButtonDown;
            _inputResolved = true;
            try
            {
                Type input = Refl.T("UnityEngine.Input");
                if (input != null) _getMouseButtonDown = Refl.M(input, "GetMouseButtonDown");
            }
            catch { }
            return _getMouseButtonDown;
        }

        private static bool DownLive()
        {
            MethodInfo m = GetDown();
            if (m == null) return false;
            try { return (bool)m.Invoke(null, new object[] { 0 }); }
            catch { return false; }
        }

        /// <summary>
        /// Prefix on Verse.Widgets.ButtonInvisibleDraggable(Rect, bool) -&gt; Verse.Widgets.DraggableResult.
        /// Generic over the Rect parameter type (UnityEngine.Rect) so the mod keeps zero compile-time
        /// UnityEngine references; Bootstrap closes it over the live Rect type, exactly like
        /// PickMode.Candidates_Prefix&lt;T&gt;.
        /// </summary>
        internal static bool ButtonInvisibleDraggable_Prefix<T>(T butRect, bool doMouseoverSound, ref Verse.Widgets.DraggableResult __result)
        {
            try
            {
                bool down = DownLive();
                if (down)
                {
                    if (_pressedThisFrame)
                    {
                        // A second OnGUI pass in the same frame saw the down edge again after we
                        // already returned Pressed once -> do not flip the checkbox again.
                        __result = Verse.Widgets.DraggableResult.Idle;
                        return false; // skip the original
                    }
                    return true; // run the original; the postfix marks Pressed
                }
                // Down edge gone: the press gesture (and the frame it lived in) is over.
                _pressedThisFrame = false;
                return true;
            }
            catch (Exception e)
            {
                Refl.Err("widgetdedupe: " + e.Message);
                return true;
            }
        }

        internal static void ButtonInvisibleDraggable_Postfix(Verse.Widgets.DraggableResult __result)
        {
            if (__result == Verse.Widgets.DraggableResult.Pressed)
            {
                _pressedThisFrame = true;
            }
        }
    }
}
