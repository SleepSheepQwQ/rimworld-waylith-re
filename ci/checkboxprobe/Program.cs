using System;

// Pure-logic CI experiment: replicate Verse.Widgets.ButtonInvisibleDraggable's exact
// state machine (from decompiled source) and feed it ONE tap (press + release across the
// passes ImguiDispatch generates), counting how many DraggableResult.Pressed it returns.
// One Pressed == one checkbox flip. If it returns Pressed twice for one tap, the checkbox
// snaps back - that is the bug, reproduced deterministically in CI with no engine needed.
internal static class Program
{
    // ---- exact replica of ButtonInvisibleDraggable's static state ----
    private static int _activeControl;
    private static Vector2 _mouseStart;
    private static bool _dragged;

    // ---- synthetic input state (what Input.GetMouseButtonDown/Up/IsOver return) ----
    private static bool _down;      // finger currently down
    private static bool _downEdge;  // this pass is the press edge
    private static bool _upEdge;    // this pass is the release edge
    private static Vector2 _mousePos;
    private static Rect _rect;

    private static int _pressed;
    private static int _calls;

    private static int Main()
    {
        _rect = new Rect(100, 100, 200, 40);
        _mousePos = new Vector2(110, 110);   // inside the rect

        // One tap = press then release. ImguiDispatch generates, per tap:
        //   pass1 (mouseDown): GetMouseButtonDown true
        //   pass2 (mouseUp):   GetMouseButtonUp true
        // We simulate exactly those two passes.

        // ---- Pass 1: finger down ----
        SetInput(down: true, downEdge: true, upEdge: false);
        Call();
        // ---- Pass 2: finger up ----
        SetInput(down: false, downEdge: false, upEdge: true);
        Call();

        Console.WriteLine("calls=" + _calls + " pressed=" + _pressed);
        if (_pressed != 1)
        {
            Console.Error.WriteLine("FAIL: one tap returned Pressed " + _pressed + " times (expect 1)");
            return 1;
        }
        Console.WriteLine("PASS: one tap flips exactly once");
        return 0;
    }

    private static void SetInput(bool down, bool downEdge, bool upEdge)
    {
        _down = down; _downEdge = downEdge; _upEdge = upEdge;
    }

    // Exact replica of ButtonInvisibleDraggable (Widgets.cs:1790-1830).
    private static object Call()
    {
        int controlID = 12345; // GUIUtility.GetControlID - constant per rect here
        // if (Input.GetMouseButtonDown(0) && Mouse.IsOver(butRect))
        if (_downEdge && IsOver(_rect))
        {
            _activeControl = controlID;
            _mouseStart = _mousePos;
            _dragged = false;
        }
        if (_activeControl == controlID)
        {
            if (_upEdge)
            {
                _activeControl = 0;
                if (IsOver(_rect))
                {
                    if (!_dragged) return "Pressed";
                    return "DraggedThenPressed";
                }
                return "Idle";
            }
            if (!_down)
            {
                _activeControl = 0;
                return "Idle";
            }
            if (!_dragged && ((_mouseStart - _mousePos).sqrMagnitude > 0.0001f))
            {
                _dragged = true;
                return "Dragged";
            }
        }
        _calls++;
        return "Idle";
    }

    private static bool IsOver(Rect r) => _mousePos.x >= r.x && _mousePos.x <= r.x + r.width
        && _mousePos.y >= r.y && _mousePos.y <= r.y + r.height;

    private struct Rect { public float x, y, width, height; public Rect(float x, float y, float w, float h) { this.x = x; this.y = y; this.width = w; this.height = h; } }
    private struct Vector2 { public float x, y; public Vector2(float x, float y) { this.x = x; this.y = y; } public static Vector2 operator -(Vector2 a, Vector2 b) => new Vector2(a.x - b.x, a.y - b.y); public float sqrMagnitude => x * x + y * y; }
}
