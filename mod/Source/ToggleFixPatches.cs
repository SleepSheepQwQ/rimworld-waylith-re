using System;
using UnityEngine;

namespace AgentTouchFix
{
    /// <summary>
    /// v13: the toggle reads the Unity InputSystem *Mouse device*, fed by
    /// RimWorldWaylith.WindowInputBridge -> UnityEngine.InputSystem.InputRuntime.QueueMouseButton
    /// (NOT Waylith.Input.InputState, which is a separate path). One tap produced a press + release
    /// + a phantom press at the same spot, so the checkbox toggled twice and snapped back.
    ///
    /// We patch InputRuntime.QueueMouseButton (void - just records + marks the phantom button) and
    /// Input.GetMouseButtonDown (bool - returns false for the phantom so no MouseDown event is
    /// dispatched and Widget.Toggle never sees the second press).
    /// </summary>
    internal static class ToggleFixPatches
    {
        private static bool _phantomArmed;
        private static int _phantomButton = -1;

        /// <summary>Prefix on InputRuntime.QueueMouseButton(int, bool, Vector2).</summary>
        internal static void QueueMouseButton_Prefix(int buttonIndex, bool isPressed, Vector2 position)
        {
            try
            {
                float px = position.x;
                float py = position.y;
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
    }
}
