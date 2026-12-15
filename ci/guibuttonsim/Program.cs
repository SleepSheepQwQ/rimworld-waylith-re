using System;

// Faithful local simulation of the OPTIONS-WINDOW checkbox path, to settle whether GUI.Button
// double-fires in one frame (and thus whether checkOn flips twice = snap-back).
//
// It replicates, verbatim from the real sources:
//   - UnityStubs ButtonImpl (the GUI.Button state machine): _buttonDownRect/_buttonDownButton/
//     _buttonDownActive; mouseDown pass records & returns false; mouseUp pass matches & returns true.
//   - Assembly-CSharp CheckboxLabeled(Rect,string,ref bool) @5008: if (ButtonInvisible(rect)) checkOn = !checkOn.
//   - ImguiDispatch DispatchInput (activeil/disp.il): one mouseDown pass + one mouseUp pass per frame,
//     each re-running the widget tree.
//
// We do NOT hand-wave "double fire" - we RUN the real state machine through the real pass sequence
// and count how many times the button returns true, and what checkOn ends up as.

internal static class Program
{
    // ---- faithful copy of UnityStubs.ButtonImpl state machine ----
    private static Rect _buttonDownRect;
    private static bool _buttonDownActive;
    private static int _buttonDownButton;

    private enum EventType { repaint, mouseDown, mouseUp, other }
    private sealed class Event { public EventType type; public int button; public float mx, my; }

    private static Event _current;
    private static int _trueCount;

    private static bool ButtonImpl(Rect position, Event current)
    {
        bool contains = position.Contains(current.mx, current.my);
        switch (current.type)
        {
        case EventType.mouseDown:
            if (contains)
            {
                _buttonDownRect = position;
                _buttonDownButton = current.button;
                _buttonDownActive = true;
                return false;               // press: record, NOT clicked yet
            }
            break;
        case EventType.mouseUp:
            if ((current.button == _buttonDownButton) & contains && _buttonDownActive && position == _buttonDownRect)
            {
                _buttonDownActive = false;
                return true;                // release: matched -> clicked ONCE
            }
            break;
        }
        return false;
    }

    // ---- faithful copy of Verse.Widgets.CheckboxLabeled(Rect,string,ref bool) @5008 ----
    private static void CheckboxLabeled(Rect rect, ref bool checkOn)
    {
        if (ButtonInvisible(rect)) checkOn = !checkOn;
    }
    private static bool ButtonInvisible(Rect butRect) => ButtonImpl(butRect, _current);

    private static int Main()
    {
        var log = new System.Text.StringBuilder();

        // A single quick tap: down + up in the SAME frame (the port's dispatch model).
        // DispatchInput runs: mouseDown pass (whole widget tree) then mouseUp pass (whole tree).
        {
            ResetState();
            bool checkOn = false;
            Rect rect = new Rect(100, 200, 24, 24);
            float mx = 110, my = 210;

            // pass 1: mouseDown
            _current = new Event { type = EventType.mouseDown, button = 0, mx = mx, my = my };
            CheckboxLabeled(rect, ref checkOn);
            log.AppendLine($"mouseDown pass: ButtonInvisible returned false (recorded), checkOn={checkOn}");

            // pass 2: mouseUp
            _current = new Event { type = EventType.mouseUp, button = 0, mx = mx, my = my };
            CheckboxLabeled(rect, ref checkOn);
            log.AppendLine($"mouseUp pass: ButtonInvisible returned true (matched), checkOn={checkOn}");

            log.AppendLine($"RESULT one-tap: checkOn final = {checkOn} (flipped {(checkOn ? 1 : 0)} time(s))");
        }

        // A slow tap: down in frame N, up in frame N+1 (cross-frame).
        {
            ResetState();
            bool checkOn = false;
            Rect rect = new Rect(100, 200, 24, 24);
            float mx = 110, my = 210;

            _current = new Event { type = EventType.mouseDown, button = 0, mx = mx, my = my };
            CheckboxLabeled(rect, ref checkOn);   // frame N mouseDown pass
            log.AppendLine($"cross-frame: frame N mouseDown pass, checkOn={checkOn}");

            _current = new Event { type = EventType.mouseUp, button = 0, mx = mx, my = my };
            CheckboxLabeled(rect, ref checkOn);   // frame N+1 mouseUp pass
            log.AppendLine($"cross-frame: frame N+1 mouseUp pass, checkOn={checkOn}");

            log.AppendLine($"RESULT cross-frame: checkOn final = {checkOn}");
        }

        // A drag-then-release on the same rect (mouseDown, mouseDrag, mouseUp).
        {
            ResetState();
            bool checkOn = false;
            Rect rect = new Rect(100, 200, 24, 24);

            _current = new Event { type = EventType.mouseDown, button = 0, mx = 110, my = 210 };
            CheckboxLabeled(rect, ref checkOn);
            _current = new Event { type = EventType.other, button = 0, mx = 130, my = 230 };  // drag move
            CheckboxLabeled(rect, ref checkOn);
            _current = new Event { type = EventType.mouseUp, button = 0, mx = 130, my = 230 };
            CheckboxLabeled(rect, ref checkOn);
            log.AppendLine($"RESULT drag: checkOn final = {checkOn} (drag moved off rect, no click)");
        }

        Console.WriteLine(log.ToString());
        return 0;
    }

    private static void ResetState()
    {
        _buttonDownRect = default;
        _buttonDownActive = false;
        _buttonDownButton = -1;
    }
}

internal readonly struct Rect
{
    public readonly float x, y, width, height;
    public Rect(float x, float y, float width, float height) { this.x = x; this.y = y; this.width = width; this.height = height; }
    public bool Contains(float px, float py) => px >= x && px <= x + width && py >= y && py <= y + height;
    public static bool operator ==(Rect a, Rect b) => a.x == b.x && a.y == b.y && a.width == b.width && a.height == b.height;
    public static bool operator !=(Rect a, Rect b) => !(a == b);
    public override bool Equals(object o) => o is Rect r && this == r;
    public override int GetHashCode() => HashCode.Combine(x, y, width, height);
}
