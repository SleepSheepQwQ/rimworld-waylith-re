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
    /// On a real press the previous state for that button is "released" only a few ms earlier at
    /// nearly the same position. A press that follows a release within a short window at the same
    /// spot is the phantom second half of the same tap and is swallowed. A genuine second tap is
    /// farther apart in time / position and still goes through.
    /// </summary>
    internal static class ToggleFixPatches
    {
        // One press is swallowed if it follows a release of the same button this recently.
        private const int SwallowWindowMs = 90;

        // Same-spot tolerance in pixels (a finger jitters a little between the two halves).
        private const float SameSpotPx = 24f;

        private static long _lastReleaseTick = long.MinValue;
        private static int _lastReleaseButton = -1;
        private static float _lastReleaseX;
        private static float _lastReleaseY;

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

                if (!pressed)
                {
                    // remember the release so the following press can be recognised
                    object pos = __args[2];
                    _lastReleaseTick = Environment.TickCount;
                    _lastReleaseButton = button;
                    _lastReleaseX = GetX(pos);
                    _lastReleaseY = GetY(pos);
                    return true;
                }

                long now = Environment.TickCount;
                long delta = now - _lastReleaseTick;
                if (delta >= 0 && delta < SwallowWindowMs
                    && _lastReleaseButton == button)
                {
                    object pos = __args[2];
                    float dx = GetX(pos) - _lastReleaseX;
                    float dy = GetY(pos) - _lastReleaseY;
                    if (dx * dx + dy * dy <= SameSpotPx * SameSpotPx)
                    {
                        Refl.Info("togglefix: swallowed phantom press (btn=" + button + " after release " + delta + "ms)");
                        return false;   // skip the original -> no second toggle
                    }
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
            // System.Numerics.Vector2 (the host's own type) - read X/Y without a compile-time dep.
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
