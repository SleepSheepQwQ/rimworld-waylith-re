using System;
using AgentTouchFix;

// Unit test for the toggle snap-back fix's decision logic. Feeds synthetic touch-event
// sequences (press / release / phantom press) through ToggleFixLogic and asserts that the
// phantom second press of one tap is swallowed while a genuine second tap still toggles.
internal static class Program
{
    private static int _fail;

    private static int Main()
    {
        // A two-state option flips once per surviving press.
        // Scenario 1: one tap = press + release + phantom press (within 90ms, same spot).
        //   The press toggles; the phantom press must be swallowed so it does not toggle back.
        {
            ToggleFixLogic.Reset();
            bool state = false;
            // press at t=1000
            state = TogglePress(state, button: 0, x: 100f, y: 200f, tick: 1000);
            Check("one tap: first press toggles", state, true);
            // release at t=1010
            ToggleFixLogic.RecordRelease(0, 100f, 200f, tick: 1010);
            // phantom press at t=1040 (30ms after release, same spot) -> swallowed
            bool swallowed = ToggleFixLogic.ShouldSwallowPress(0, 100f, 200f, tick: 1040);
            Check("one tap: phantom press swallowed", swallowed, true);
            if (!swallowed) state = !state; // would only flip if not swallowed
            Check("one tap: state stays toggled (no snap-back)", state, true);
        }

        // Scenario 2: two genuine taps (second press > 90ms after release).
        {
            ToggleFixLogic.Reset();
            bool state = false;
            state = TogglePress(state, 0, 100f, 200f, 1000);
            Check("two taps: first press toggles", state, true);
            ToggleFixLogic.RecordRelease(0, 100f, 200f, 1010);
            // second tap 500ms later -> NOT swallowed
            bool swallowed = ToggleFixLogic.ShouldSwallowPress(0, 100f, 200f, tick: 1510);
            Check("two taps: second tap not swallowed", swallowed, false);
            if (!swallowed) state = !state;
            Check("two taps: state toggles twice", state, false);
        }

        // Scenario 3: second press at a different spot -> not swallowed (genuine drag/tap elsewhere).
        {
            ToggleFixLogic.Reset();
            ToggleFixLogic.RecordRelease(0, 100f, 200f, 1000);
            bool swallowed = ToggleFixLogic.ShouldSwallowPress(0, 500f, 900f, tick: 1030);
            Check("different spot: not swallowed", swallowed, false);
        }

        // Scenario 4: different button -> not swallowed.
        {
            ToggleFixLogic.Reset();
            ToggleFixLogic.RecordRelease(0, 100f, 200f, 1000);
            bool swallowed = ToggleFixLogic.ShouldSwallowPress(1, 100f, 200f, tick: 1030);
            Check("different button: not swallowed", swallowed, false);
        }

        // Scenario 5: right at the window edge (89ms) swallowed, 90ms not.
        {
            ToggleFixLogic.Reset();
            ToggleFixLogic.RecordRelease(0, 100f, 200f, 1000);
            Check("edge 89ms: swallowed", ToggleFixLogic.ShouldSwallowPress(0, 100f, 200f, 1089), true);
            Check("edge 90ms: not swallowed", ToggleFixLogic.ShouldSwallowPress(0, 100f, 200f, 1090), false);
        }

        // ---- End-to-end pipeline scenarios ----
        // One tap = press + release + phantom press (within 90ms, same spot): one toggle, no snap-back.
        RunPipeline("e2e one tap: one toggle, no snap-back",
            new[] { (0, true, 100f, 200f, 1000L), (0, false, 100f, 200f, 1010L), (0, true, 100f, 200f, 1040L) },
            expectFinal: true, expectToggles: 1);
        // Two genuine taps (second press 500ms later): two toggles.
        RunPipeline("e2e two taps: two toggles",
            new[] { (0, true, 100f, 200f, 1000L), (0, false, 100f, 200f, 1010L), (0, true, 100f, 200f, 1510L), (0, false, 100f, 200f, 1520L) },
            expectFinal: false, expectToggles: 2);
        // A tap far from the first (different spot) after release: two toggles (not swallowed).
        RunPipeline("e2e tap at different spot: two toggles",
            new[] { (0, true, 100f, 200f, 1000L), (0, false, 100f, 200f, 1010L), (0, true, 500f, 900f, 1030L), (0, false, 500f, 900f, 1040L) },
            expectFinal: false, expectToggles: 2);
        // A press with no preceding release (first event): toggles.
        RunPipeline("e2e first press: one toggle",
            new[] { (0, true, 100f, 200f, 1000L), (0, false, 100f, 200f, 1010L) },
            expectFinal: true, expectToggles: 1);

        // ---- New patch-path pipeline (Mouse device): QueueMouseButton marks phantom,
        // GetMouseButtonDown swallows it so Widget.Toggle never sees the second press. ----
        RunPatchPipeline("patch e2e one tap: one toggle, no snap-back",
            new[] { (0, true, 100f, 200f, 1000L), (0, false, 100f, 200f, 1010L), (0, true, 100f, 200f, 1040L) },
            expectFinal: true, expectToggles: 1);
        RunPatchPipeline("patch e2e two taps: two toggles",
            new[] { (0, true, 100f, 200f, 1000L), (0, false, 100f, 200f, 1010L), (0, true, 100f, 200f, 1510L), (0, false, 100f, 200f, 1520L) },
            expectFinal: false, expectToggles: 2);

        if (_fail > 0)
        {
            Console.Error.WriteLine("ToggleFixTest FAILED: " + _fail + " check(s)");
            return 1;
        }
        Console.WriteLine("ToggleFixTest PASSED: all checks green");
        return 0;
    }

    private static bool TogglePress(bool state, int button, float x, float y, long tick)
    {
        if (ToggleFixLogic.ShouldSwallowPress(button, x, y, tick)) return state; // swallowed, no toggle
        return !state;
    }

    private static void Check(string label, bool actual, bool expected)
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

    // End-to-end simulation of the touch pipeline: InputState dedup + swallow + checkbox flip.
    private static void RunPipeline(string label, (int b, bool p, float x, float y, long t)[] events, bool expectFinal, int expectToggles)
    {
        int buttonDown = 0;
        bool checkbox = false;
        int toggleCount = 0;
        ToggleFixLogic.Reset();
        foreach (var e in events)
        {
            if (e.p && buttonDown != 0) continue;   // dedup
            if (!e.p && buttonDown == 0) continue; // dedup
            buttonDown = e.p ? 1 : 0;
            if (e.p)
            {
                if (ToggleFixLogic.ShouldSwallowPress(e.b, e.x, e.y, e.t)) continue; // swallowed
                checkbox = !checkbox;
                toggleCount++;
            }
            else { ToggleFixLogic.RecordRelease(e.b, e.x, e.y, e.t); }
        }
        bool ok = checkbox == expectFinal && toggleCount == expectToggles;
        Console.WriteLine((ok ? "ok   " : "FAIL ") + label + ": final=" + checkbox + " toggles=" + toggleCount + " (expect final=" + expectFinal + " toggles=" + expectToggles + ")");
        if (!ok) _fail++;
    }

    // End-to-end simulation of the Mouse-device patch path:
    // InputRuntime.QueueMouseButton(int,bool,Vector2) [prefix records+arms phantom] then
    // Input.GetMouseButtonDown(int) [prefix returns false for the phantom]. A checkbox flips
    // only on a surviving GetMouseButtonDown.
    private static void RunPatchPipeline(string label, (int b, bool p, float x, float y, long t)[] events, bool expectFinal, int expectToggles)
    {
        bool phantomArmed = false;
        int phantomButton = -1;
        bool checkbox = false;
        int toggleCount = 0;
        foreach (var e in events)
        {
            if (!e.p) { ToggleFixLogic.RecordRelease(e.b, e.x, e.y, e.t); continue; }
            // Step 1: QueueMouseButton_Prefix (void) - records release, marks phantom if needed
            if (ToggleFixLogic.ShouldSwallowPress(e.b, e.x, e.y, e.t))
            {
                phantomArmed = true;
                phantomButton = e.b;
            }
            // Step 2: GetMouseButtonDown_Prefix (bool) - swallow the phantom, else toggle
            if (phantomArmed && e.b == phantomButton)
            {
                phantomArmed = false; // consume once -> GetMouseButtonDown returns false
                continue; // no MouseDown event -> no toggle
            }
            checkbox = !checkbox;
            toggleCount++;
        }
        bool ok = checkbox == expectFinal && toggleCount == expectToggles;
        Console.WriteLine((ok ? "ok   " : "FAIL ") + label + ": final=" + checkbox + " toggles=" + toggleCount + " (expect final=" + expectFinal + " toggles=" + expectToggles + ")");
        if (!ok) _fail++;
    }
}