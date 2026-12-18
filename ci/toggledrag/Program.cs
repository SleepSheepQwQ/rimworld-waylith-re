using System;

// Pure-logic CI probe: does main's v1.16.1 checkbox fix (consume-once on BOTH
// GetMouseButtonDown and GetMouseButtonUp) break DRAG detection?
internal static class Program
{
    private static int _fail;

    private static int Main()
    {
        // 1. same-frame tap -> exactly one Pressed
        var p = new Probe(consumeUp: true);
        p.SameFrameTap();
        p.CheckInt("same-frame tap: exactly one Pressed", p.Pressed, 1);

        // 2. drag press(A) -> hold+move -> release(B) on rect
        p = new Probe(consumeUp: true);
        p.Frame(downEdge: true, upEdge: false, held: true, inside: true, moved: false);
        p.Frame(downEdge: false, upEdge: false, held: true, inside: true, moved: true);
        p.Frame(downEdge: false, upEdge: true, held: false, inside: true, moved: false);
        p.CheckInt("drag on rect: zero Pressed", p.Pressed, 0);
        p.CheckInt("drag on rect: one DraggedThenPressed", p.DraggedThenPressed, 1);

        // 3. drag released off rect -> Dragged, not Pressed
        p = new Probe(consumeUp: true);
        p.Frame(downEdge: true, upEdge: false, held: true, inside: true, moved: false);
        p.Frame(downEdge: false, upEdge: false, held: true, inside: false, moved: true);
        p.Frame(downEdge: false, upEdge: true, held: false, inside: false, moved: false);
        p.CheckInt("drag off rect: zero Pressed", p.Pressed, 0);
        p.CheckInt("drag off rect: one Dragged", p.Dragged, 1);

        // 4. multi-widget same-frame steal (document + assess)
        p = new Probe(consumeUp: true);
        p.Frame(downEdge: true, upEdge: true, held: true, inside: true, moved: false);
        bool widget2SeesUp = p.ReadUpEdgeAgain();
        p.Check("multi-widget: widget#2 sees up edge after widget#1 consumed it", widget2SeesUp, false);

        // 5. down-only refined keeps drag + fixes snap-back
        p = new Probe(consumeUp: false);
        p.Frame(downEdge: true, upEdge: false, held: true, inside: true, moved: false);
        p.Frame(downEdge: false, upEdge: false, held: true, inside: true, moved: true);
        p.Frame(downEdge: false, upEdge: true, held: false, inside: true, moved: false);
        p.CheckInt("down-only drag on rect: zero Pressed", p.Pressed, 0);
        p.CheckInt("down-only drag on rect: one DraggedThenPressed", p.DraggedThenPressed, 1);

        p = new Probe(consumeUp: false);
        p.SameFrameTap();
        p.CheckInt("down-only same-frame tap: exactly one Pressed", p.Pressed, 1);

        if (_fail > 0) { Console.Error.WriteLine("ToggleDragProbe FAILED: " + _fail + " check(s)"); return 1; }
        Console.WriteLine("ToggleDragProbe PASSED: all checks green");
        return 0;
    }

    private sealed class Probe
    {
        private readonly bool _consumeUp;
        private bool _downConsumed, _upConsumed;
        private int _activeControl;
        private bool _dragged;
        private bool _downEdge, _upEdge, _held, _inside, _moved;
        public int Pressed, Dragged, DraggedThenPressed;

        public Probe(bool consumeUp) { _consumeUp = consumeUp; }

        public void SameFrameTap()
        {
            Frame(downEdge: true, upEdge: true, held: true, inside: true, moved: false);
            Frame(downEdge: false, upEdge: false, held: false, inside: true, moved: false);
        }

        public void Frame(bool downEdge, bool upEdge, bool held, bool inside, bool moved)
        {
            _downEdge = downEdge; _upEdge = upEdge; _held = held; _inside = inside; _moved = moved;
            Call();
        }

        public bool ReadUpEdgeAgain()
        {
            if (_upConsumed) return false;
            return _upEdge;
        }

        private void Call()
        {
            var (down, up) = ConsumeEdges();
            Widget(down, up);
        }

        private (bool down, bool up) ConsumeEdges()
        {
            bool down = _downEdge;
            if (_downEdge) { if (_downConsumed) down = false; else _downConsumed = true; }
            else _downConsumed = false;

            bool up = _upEdge;
            if (_consumeUp)
            {
                if (_upEdge) { if (_upConsumed) up = false; else _upConsumed = true; }
                else _upConsumed = false;
            }
            return (down, up);
        }

        private void Widget(bool down, bool up)
        {
            int controlID = 12345;
            if (down && _inside)
            {
                _activeControl = controlID;
                _dragged = false;
            }
            if (_activeControl == controlID)
            {
                if (up)
                {
                    _activeControl = 0;
                    if (_inside)
                    {
                        if (!_dragged) { Pressed++; return; }
                        DraggedThenPressed++; return;
                    }
                    return;
                }
                if (!_held) { _activeControl = 0; return; }
                if (!_dragged && _moved) { _dragged = true; Dragged++; return; }
            }
        }

        public void Check(string label, bool actual, bool expected)
        {
            if (actual != expected) { Program._fail++; Console.Error.WriteLine("FAIL " + label + ": expected " + expected + " got " + actual); }
            else Console.WriteLine("ok   " + label);
        }
        public void CheckInt(string label, int actual, int expected)
        {
            if (actual != expected) { Program._fail++; Console.Error.WriteLine("FAIL " + label + ": expected " + expected + " got " + actual); }
            else Console.WriteLine("ok   " + label);
        }
    }
}
