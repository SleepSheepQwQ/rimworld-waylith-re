using System;
using System.IO;
using System.Threading;
using RimWorld;
using UnityEngine;
using Verse;

/// <summary>
/// Runs inside the real game process (DOTNET_STARTUP_HOOKS) after boot. Opens Dialog_Options
/// (the window that crashes on device before the checkboxes render) and drives its widget code
/// (DoWindowContents -> DoOptions -> CheckboxLabeled -> ButtonInvisibleDraggable ->
/// UnityEngine.Input.GetMouseButtonDown, which the toggle fix patches) directly, WITHOUT the
/// native UI render pipeline (headless never creates ImGuiHost/ImguiDispatch - ConfigureFrameRenderer
/// is in the non-headless branch). This isolates whether the toggle fix crashes the C# widget path.
/// </summary>
internal static class OptionsCrashHook
{
    private const string T = "[OPTCRASH]";
    private static int _done;

    public static void Initialize()
    {
        new Thread(WaitForBoot) { IsBackground = true, Name = "optionscrash-waiter" }.Start();
    }

    private static void WaitForBoot()
    {
        while (Waylith.Runtime.WaylithRuntime.Current == null) Thread.Sleep(20);
        Waylith.Runtime.WaylithRuntime.Current.App.BootCompleted += Run;
        Console.Error.WriteLine(T + " hook armed");
    }

    private static void Run()
    {
        if (Interlocked.Exchange(ref _done, 1) != 0) return;
        try { Phase(); }
        catch (Exception ex)
        {
            Console.Error.WriteLine(T + " EXCEPTION:\n" + ex);
            Console.Error.WriteLine(T + " RESULT=FAIL failed=exception");
            Environment.Exit(3);
        }
    }

    private static void Phase()
    {
        Console.Error.WriteLine(T + " boot=complete programState=" + Current.ProgramState);

        // signal the toggle fix's kill-switch state (read once by the mod bootstrap)
        string killPath = "/data/data/com.ports1de.waylith/files/game/agenttouchfix.notoggle";
        bool killed = File.Exists(killPath);
        Console.Error.WriteLine(T + " toggleFixKillSwitch=" + killed);

        // open the options window exactly like the main menu does
        var dlg = new Dialog_Options();
        Find.WindowStack.Add(dlg);
        Console.Error.WriteLine(T + " window added windowStack=" + Find.WindowStack.Count);

        // drive the widget code directly (no native render): this is where the patched
        // GetMouseButtonDown is read by ButtonInvisibleDraggable for every checkbox.
        int frames = 0;
        for (int i = 0; i < 5; i++)
        {
            dlg.DoWindowContents(new Rect(0f, 0f, 1024f, 768f));
            frames++;
            Console.Error.WriteLine(T + " frame " + frames + " ok");
        }

        Console.Error.WriteLine(T + " RESULT=PASS frames=" + frames);
        Environment.Exit(0);
    }
}
