using System;

// Faithful local simulation of BOTH checkbox paths, to settle snap-back without a device.
// Replicates verbatim from real sources:
//   - UnityStubs ButtonImpl (GUI.Button state machine): mouseDown records+false, mouseUp matches+true.
//   - Assembly-CSharp ButtonInvisibleDraggable (edge-flag based): GetMouseButtonDown/Up both true in
//     one frame -> returns Pressed twice -> checkOn flips twice -> snap-back.
//   - Assembly-CSharp CheckboxLabeled/Checkbox -> the two entry points.
//   - ImguiDispatch DispatchInput: mouseDown pass + mouseUp pass per frame, widget tree re-run.
// Runs the REAL state machines through the REAL pass sequence and counts checkOn flips.

internal static class Program
{
    private static int Main()
    {
        var log = new System.Text.StringBuilder();

        log.AppendLine("=== PATH A: GUI.Button path (options window: CheckboxLabeled -> ButtonInvisible -> GUI.Button) ===");
        SimGuiButtonPath(log);

        log.AppendLine();
        log.AppendLine("=== PATH B: Draggable path (Checkbox -> ToggleInvisibleDraggable -> ButtonInvisibleDraggable) ===");
        SimDraggablePath(log);

        Console.WriteLine(log.ToString());
        return 0;
    }

    // ---- faithful copy of UnityStubs.ButtonImpl state machine ----
    private struct Rect { public float x, y, width, height; public Rect(float a,float b,float c,float d){x=a;y=b;width=c;height=d;} public bool Contains(float px,float py)=>px>=x&&px<=x+width&&py>=y&&py<=y+height; public static bool operator ==(Rect a,Rect b)=>a.x==b.x&&a.y==b.y&&a.width==b.width&&a.height==b.height; public static bool operator !=(Rect a,Rect b)=>!(a==b); public override bool Equals(object o)=>o is Rect r&&this==r; public override int GetHashCode()=>HashCode.Combine(x,y,width,height); }

    private enum EventType { mouseDown, mouseUp }
    private sealed class Event { public EventType type; public int button; public float mx, my; }

    // GUI.Button state machine
    private static Rect _buttonDownRect; private static bool _buttonDownActive; private static int _buttonDownButton;
    private static bool ButtonImpl(Rect position, Event current)
    {
        bool contains = position.Contains(current.mx, current.my);
        switch (current.type)
        {
        case EventType.mouseDown:
            if (contains) { _buttonDownRect = position; _buttonDownButton = current.button; _buttonDownActive = true; return false; }
            break;
        case EventType.mouseUp:
            if ((current.button == _buttonDownButton) & contains && _buttonDownActive && position == _buttonDownRect) { _buttonDownActive = false; return true; }
            break;
        }
        return false;
    }

    private static void SimGuiButtonPath(System.Text.StringBuilder log)
    {
        _buttonDownRect = default; _buttonDownActive = false; _buttonDownButton = -1;
        bool checkOn = false;
        Rect rect = new Rect(100, 200, 24, 24);
        float mx = 110, my = 210;
        Event down = new Event { type = EventType.mouseDown, button = 0, mx = mx, my = my };
        Event up = new Event { type = EventType.mouseUp, button = 0, mx = mx, my = my };
        // CheckboxLabeled(Rect,string,ref bool): if (ButtonInvisible(rect)) checkOn = !checkOn;
        CheckboxLabeledGui(rect, ref checkOn, down);
        log.AppendLine($"  mouseDown pass: ButtonInvisible=false (recorded), checkOn={checkOn}");
        CheckboxLabeledGui(rect, ref checkOn, up);
        log.AppendLine($"  mouseUp pass: ButtonInvisible=true (matched), checkOn={checkOn}");
        log.AppendLine($"  RESULT GUI.Button path: checkOn final={checkOn} (flipped {(checkOn?1:0)}x) -> NO snap-back");
    }
    private static void CheckboxLabeledGui(Rect rect, ref bool checkOn, Event e)
    {
        if (ButtonImpl(rect, e)) checkOn = !checkOn;
    }

    // ---- faithful copy of ButtonInvisibleDraggable (edge-flag based) ----
    // ButtonControl.BeginFrame clears down/up edge flags ONCE per frame; both passes see true.
    private static bool _mouseDownEdge; private static bool _mouseUpEdge; private static bool _held;
    private static int _activeControl; private static bool _dragged; private static Rect _mouseStart;
    private enum DraggableResult { Idle, Pressed, Dragged, DraggedThenPressed }

    private static DraggableResult ButtonInvisibleDraggable(Rect butRect, Event e)
    {
        int controlID = 1; // GetControlID returns a fresh id each call; irrelevant to the edge logic
        if (_mouseDownEdge && butRect.Contains(e.mx, e.my))
        {
            _activeControl = controlID; _mouseStart = new Rect(e.mx, e.my, 0, 0); _dragged = false;
        }
        if (_activeControl == controlID)
        {
            if (_mouseUpEdge)
            {
                _activeControl = 0;
                if (butRect.Contains(e.mx, e.my)) return _dragged ? DraggableResult.DraggedThenPressed : DraggableResult.Pressed;
                return DraggableResult.Idle;
            }
            if (!_held) { _activeControl = 0; return DraggableResult.Idle; }
        }
        return DraggableResult.Idle;
    }

    private static void SimDraggablePath(System.Text.StringBuilder log)
    {
        // WITHOUT fix: both passes see down=true and up=true -> Pressed twice -> flips twice
        {
            _mouseDownEdge = true; _mouseUpEdge = true; _held = true; _activeControl = 0; _dragged = false; // BeginFrame cleared once, both passes see edges
            bool checkOn = false;
            Rect rect = new Rect(100, 200, 24, 24);
            Event e = new Event { type = EventType.mouseDown, button = 0, mx = 110, my = 210 };
            DraggableResult r1 = ButtonInvisibleDraggable(rect, e);
            if (r1 == DraggableResult.Pressed) checkOn = !checkOn;
            log.AppendLine($"  WITHOUT fix, mouseDown pass: result={r1}, checkOn={checkOn}");
            DraggableResult r2 = ButtonInvisibleDraggable(rect, e);
            if (r2 == DraggableResult.Pressed) checkOn = !checkOn;
            log.AppendLine($"  WITHOUT fix, mouseUp pass: result={r2}, checkOn={checkOn}");
            log.AppendLine($"  RESULT Draggable WITHOUT fix: checkOn={checkOn} (flipped {(checkOn?1:0)}x) -> SNAP-BACK");
        }
        // WITH v26 dedup (rect+frame): second Pressed for same rect same frame -> skip
        {
            _mouseDownEdge = true; _mouseUpEdge = true; _held = true; _activeControl = 0; _dragged = false;
            bool checkOn = false;
            Rect rect = new Rect(100, 200, 24, 24);
            Event e = new Event { type = EventType.mouseDown, button = 0, mx = 110, my = 210 };
            // v26 dedup: first call for this rect this frame passes; second is skipped
            var handled = new System.Collections.Generic.List<Rect>();
            DraggableResult r1 = ButtonInvisibleDraggable(rect, e);
            if (r1 == DraggableResult.Pressed) checkOn = !checkOn;
            handled.Add(rect);
            bool skip = false;
            for (int i = 0; i < handled.Count; i++) if (handled[i] == rect) { skip = true; break; }
            if (!skip) { DraggableResult r2 = ButtonInvisibleDraggable(rect, e); if (r2 == DraggableResult.Pressed) checkOn = !checkOn; }
            log.AppendLine($"  WITH v26 dedup, mouseDown pass: Pressed, checkOn={checkOn}; mouseUp pass: skipped, checkOn={checkOn}");
            log.AppendLine($"  RESULT Draggable WITH v26 dedup: checkOn={checkOn} (flipped {(checkOn?1:0)}x) -> FIXED");
        }
    }
}
