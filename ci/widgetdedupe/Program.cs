using System;

// Pure-logic CI probe for the widget-level checkbox dedupe fix (WidgetDedupePatches).
// Replicates Verse.Widgets.ButtonInvisibleDraggable's exact state machine (decompiled source) plus
// the dedupe prefix/postfix, and feeds it synthetic per-OnGUI-pass input the way ImguiDispatch
// delivers it: several passes inside ONE frame, where GetMouseButtonDown(0) and GetMouseButtonUp(0)
// are BOTH true across every pass (ButtonControl.BeginFrame only clears the edges once per frame).
// One Pressed per pass == one checkbox flip; if one tap returns Pressed more than once the value
// snaps back. The probe asserts the dedupe makes one tap flip exactly once while a genuine second
// tap still flips, and that drags / out-of-rect taps do not flip. No game, no Harmony, no device.

internal static class Program
{
    // ---- exact replica of ButtonInvisibleDraggable's static state ----
    private static int _activeControl;
    private static float _mouseStartX, _mouseStartY;
    private static bool _dragged;

    // ---- the dedupe flag (WidgetDedupePatches._pressedThisFrame) ----
    private static bool _pressedThisFrame;

    private static int _pressed;
    private static int _calls;
    private static int _fail;

    private static int Main()
    {
        // Scenario 1: one tap = press + release in the SAME frame, delivered over several passes
        // (mouseDown pass, mouseUp pass, repaint pass). All passes see down=true and up=true.
        {
            Reset();
            DraggableResult r1 = Call(down: true, up: true, held: true, inside: true);
            DraggableResult r2 = Call(down: true, up: true, held: true, inside: true);
            DraggableResult r3 = Call(down: true, up: true, held: true, inside: true);
            CheckInt("one tap: exactly one Pressed", _pressed, 1);
            CheckInt("one tap: three calls made", _calls, 3);
            CheckEnum("one tap: first pass Pressed", r1, DraggableResult.Pressed);
            CheckEnum("one tap: later passes Idle", r2, DraggableResult.Idle);
            CheckEnum("one tap: later passes Idle (3rd)", r3, DraggableResult.Idle);
        }

        // Scenario 2: two genuine taps, each in its OWN frame (down edge cleared between frames).
        // Frame A: tap. Frame B: tap again. Each must flip once -> two flips total.
        {
            Reset();
            Call(down: true, up: true, held: true, inside: true);   // press+release same frame
            Call(down: false, up: false, held: false, inside: true); // down edge gone (new frame)
            Call(down: true, up: true, held: true, inside: true);    // second tap
            Call(down: false, up: false, held: false, inside: true);
            CheckInt("two taps: two Pressed total", _pressed, 2);
        }

        // Scenario 3: a drag (press, move past the drag threshold, then release) must NOT return Pressed.
        {
            Reset();
            Call(down: true, up: false, held: true, inside: true);   // press edge
            Call(down: false, up: false, held: true, inside: true);  // held
            Call(down: false, up: false, held: true, inside: true, dragged: true);           // moved -> DraggableResult.Dragged
            Call(down: false, up: true, held: false, inside: true);   // release
            CheckInt("drag: zero Pressed", _pressed, 0);
        }

        // Scenario 4: a real press held across frames, released later -> exactly one Pressed.
        {
            Reset();
            Call(down: true, up: false, held: true, inside: true);   // press edge
            Call(down: false, up: false, held: true, inside: true);  // still held
            Call(down: false, up: true, held: false, inside: true);  // release
            CheckInt("held press: one Pressed", _pressed, 1);
        }

        // Scenario 5: a tap OUTSIDE the rect must not flip and must not poison the dedupe flag.
        {
            Reset();
            Call(down: true, up: true, held: true, inside: false);   // press outside rect
            Call(down: true, up: true, held: true, inside: true);    // then inside: still one flip
            CheckInt("outside then inside: one Pressed", _pressed, 1);
        }

        if (_fail > 0)
        {
            Console.Error.WriteLine("WidgetDedupeProbe FAILED: " + _fail + " check(s)");
            return 1;
        }
        Console.WriteLine("WidgetDedupeProbe PASSED: all checks green");
        return 0;
    }

    private static void Reset()
    {
        _activeControl = 0;
        _mouseStartX = 0f; _mouseStartY = 0f;
        _dragged = false;
        _pressedThisFrame = false;
        _pressed = 0;
        _calls = 0;
        _fail = 0;
    }

    private static void CheckInt(string label, int actual, int expected)
    {
        if (actual != expected)
        {
            _fail++;
            Console.Error.WriteLine("FAIL " + label + ": expected " + expected + " got " + actual);
        }
        else
        {
            Console.WriteLine("ok   " + label);
        }
    }

    private static void CheckEnum(string label, DraggableResult actual, DraggableResult expected)
    {
        if (actual != expected)
        {
            _fail++;
            Console.Error.WriteLine("FAIL " + label + ": expected " + expected + " got " + actual);
        }
        else
        {
            Console.WriteLine("ok   " + label);
        }
    }

    // One OnGUI pass over the widget: the dedupe prefix, then ButtonInvisibleDraggable, then the
    // dedupe postfix. down/up/held are what Input.GetMouseButtonDown/Up/GetMouseButton report this
    // pass; inside is Mouse.IsOver(butRect); dragged forces the widget's drag branch.
    private static DraggableResult Call(bool down, bool up, bool held, bool inside)
        => Call(down, up, held, inside, dragged: false);

    private static DraggableResult Call(bool down, bool up, bool held, bool inside, bool dragged)
    {
        _calls++;

        // ---- WidgetDedupePatches.ButtonInvisibleDraggable_Prefix ----
        DraggableResult __result = DraggableResult.Idle;
        if (down)
        {
            if (_pressedThisFrame)
            {
                return DraggableResult.Idle;   // dedupe: already returned Pressed this frame
            }
        }
        else
        {
            _pressedThisFrame = false;         // down edge gone -> gesture/frame over
        }

        // ---- Verse.Widgets.ButtonInvisibleDraggable (exact replica) ----
        int controlID = 12345; // GUIUtility.GetControlID(FocusType.Passive, butRect)
        if (down && inside)
        {
            _activeControl = controlID;
            _mouseStartX = 110f; _mouseStartY = 110f;
            _dragged = false;
        }
        if (_activeControl == controlID)
        {
            if (up)
            {
                _activeControl = 0;
                if (inside)
                {
                    if (!_dragged) { __result = DraggableResult.Pressed; }
                    else { __result = DraggableResult.DraggedThenPressed; }
                    goto done;
                }
                __result = DraggableResult.Idle;
                goto done;
            }
            if (!held)
            {
                _activeControl = 0;
                __result = DraggableResult.Idle;
                goto done;
            }
            if (dragged)
            {
                _dragged = true;
                __result = DraggableResult.Dragged;
                goto done;
            }
        }
        __result = DraggableResult.Idle;
        done:

        // ---- WidgetDedupePatches.ButtonInvisibleDraggable_Postfix ----
        if (__result == DraggableResult.Pressed)
        {
            _pressedThisFrame = true;
            _pressed++;
        }
        return __result;
    }

    private enum DraggableResult { Idle, Pressed, Dragged, DraggedThenPressed }
}
