using System;

namespace AgentTouchFix
{
    /// <summary>
    /// v12: the host's touch bridge translates one tap into a press + release + a *second* press
    /// (the release is delivered, then a phantom press arrives a few ms later at the same spot).
    /// A Verse checkbox / two-state option toggles on mouseDown, so the second press flips the
    /// value straight back to where it was - the user sees the option change and then snap back,
    /// never able to leave it in the new state.
    ///
    /// The decision lives in ToggleFixLogic (unit-tested in CI); this prefix only feeds real
    /// events in and swallows the phantom press by returning false (skip the original).
    /// </summary>
    internal static class ToggleFixPatches
    {
        /// <summary>
        /// Prefix on Waylith.Input.InputState.OnMouseButton(MouseButton, bool, Vector2).
        /// Returns false to skip the original (swallow the phantom press).
        /// </summary>
        internal static bool OnMouseButton_Prefix(object[] __args)
        {
            try
            {
                bool pressed = (bool)__args[1];
                int button = (int)(object)__args[0];
                object pos = __args[2];
                float px = GetX(pos);
                float py = GetY(pos);
                Refl.Info("togglefix: event pressed=" + pressed + " btn=" + button + " pos=" + px.ToString("F0") + "," + py.ToString("F0"));

                if (!pressed)
                {
                    ToggleFixLogic.RecordRelease(button, px, py, Environment.TickCount);
                    return true;
                }

                if (ToggleFixLogic.ShouldSwallowPress(button, px, py, Environment.TickCount))
                {
                    Refl.Info("togglefix: swallowed phantom press (btn=" + button + ")");
                    return false;   // skip the original -> no second toggle
                }
                return true;
            }
            catch (Exception e)
            {
                Refl.Err("togglefix: " + e.Message);
                return true;
            }
        }

        private static float GetX(object vector)
        {
            var pi = vector.GetType().GetProperty("X");
            return pi != null ? (float)pi.GetValue(vector) : 0f;
        }

        private static float GetY(object vector)
        {
            var pi = vector.GetType().GetProperty("Y");
            return pi != null ? (float)pi.GetValue(vector) : 0f;
        }
    }
}
