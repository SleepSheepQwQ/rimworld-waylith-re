using System;

namespace AgentTouchFix
{
    /// <summary>
    /// Diagnostic probe: logs every time a checkbox/toggle (ToggleInvisibleDraggable) is drawn and
    /// every time ButtonInvisibleDraggable returns Pressed. One tap should flip once; if the log
    /// shows two Pressed (or two flips) for one tap, we see the real cause of the snap-back.
    /// Rect is UnityEngine.Rect (a value type this mod refuses to reference at compile time), so
    /// the postfixes are generic and closed over the live Rect type (same trick as MouseMapPosition).
    /// </summary>
    internal static class CheckboxProbe
    {
        /// <summary>Postfix on Verse.Widgets.ToggleInvisibleDraggable (Rect, ref bool, bool, bool).</summary>
        internal static void ToggleInvisibleDraggable_Postfix<T>(T rect, ref bool checkOn, bool doMouseoverSound, bool paintable)
        {
            try
            {
                Refl.Info("checkbox probe: tick=" + Environment.TickCount + " checkOn=" + checkOn
                    + " paintable=" + paintable);
            }
            catch (Exception e)
            {
                Refl.Err("checkbox probe: " + e.Message);
            }
        }

        /// <summary>Postfix on Verse.Widgets.ButtonInvisibleDraggable (Rect) -> DraggableResult.</summary>
        internal static void ButtonInvisibleDraggable_Postfix<T>(T butRect, ref Verse.DraggableResult __result)
        {
            try
            {
                if (__result == Verse.DraggableResult.Pressed)
                {
                    Refl.Info("checkbox probe: Pressed returned at tick=" + Environment.TickCount);
                }
            }
            catch (Exception e)
            {
                Refl.Err("checkbox probe: " + e.Message);
            }
        }
    }
}
