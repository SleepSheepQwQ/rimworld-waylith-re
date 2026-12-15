using System;

namespace AgentTouchFix
{
    /// <summary>
    /// v14: the toggle reads the Unity InputSystem *Mouse device*, fed by
    /// RimWorldWaylith.WindowInputBridge -> UnityEngine.InputSystem.InputRuntime.QueueMouseButton
    /// (NOT Waylith.Input.InputState, which is a separate path). One tap produced a press + release
    /// + a phantom press at the same spot, so the checkbox toggled twice and snapped back.
    ///
    /// We patch InputRuntime.QueueMouseButton (void - records + marks the phantom button) and
    /// Input.GetMouseButtonDown (bool - returns false for the phantom so no MouseDown event is
    /// dispatched and the checkbox never sees the second press).
    ///
    /// QueueMouseButton's third parameter is UnityEngine.Vector2, a value type this mod refuses to
    /// reference at compile time (the CI guard rejects a UnityEngine assembly reference), so the
    /// prefix is generic and closed over the live Vector2 parameter type in
    /// AgentTouchFixMod (exactly like ToolPatches.MouseMapPosition_Prefix&lt;T&gt;).
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static bool _phantomArmed;
        private static int _phantomButton = -1;

        /// <summary>Prefix on InputRuntime.QueueMouseButton(int, bool, Vector2) closed over Vector2.</summary>
        internal static void QueueMouseButton_Prefix<T>(int buttonIndex, bool isPressed, T position)
        {
            try
            {
                object boxed = position;                    // boxes UnityEngine.Vector2
                float px = GetX(boxed);
                float py = GetY(boxed);
                Refl.Info("togglefix: queue btn=" + buttonIndex + " pressed=" + isPressed + " pos=" + px.ToString("F0") + "," + py.ToString("F0"));

                if (!isPressed)
                {
                    ToggleFixLogic.RecordRelease(buttonIndex, px, py, Environment.TickCount);
                    return;
                }

                if (ToggleFixLogic.ShouldSwallowPress(buttonIndex, px, py, Environment.TickCount))
                {
                    Refl.Info("togglefix: phantom press detected for btn=" + buttonIndex + " - arming swallow");
                    _phantomArmed = true;
                    _phantomButton = buttonIndex;
                }
            }
            catch (Exception e)
            {
                Refl.Err("togglefix: " + e.Message);
            }
        }

        /// <summary>Prefix on UnityEngine.Input.GetMouseButtonDown(int) - returns false for the phantom.</summary>
        internal static bool GetMouseButtonDown_Prefix(int button)
        {
            try
            {
                Refl.Info("togglefix: GetMouseButtonDown btn=" + button + " armed=" + (_phantomArmed && button == _phantomButton));
                if (_phantomArmed && button == _phantomButton)
                {
                    Refl.Info("togglefix: swallowing GetMouseButtonDown for phantom btn=" + button);
                    _phantomArmed = false;   // consume once
                    return false;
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
            if (vector == null) return 0f;
            var pi = vector.GetType().GetProperty("X");
            return pi != null ? (float)pi.GetValue(vector) : 0f;
        }

        private static float GetY(object vector)
        {
            if (vector == null) return 0f;
            var pi = vector.GetType().GetProperty("Y");
            return pi != null ? (float)pi.GetValue(vector) : 0f;
        }
    }
}
