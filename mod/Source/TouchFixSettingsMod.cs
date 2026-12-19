using Verse;
using UnityEngine;

namespace AgentTouchFix
{
    public sealed class TouchFixSettings : ModSettings
    {
        public volatile bool checkboxFixEnabled = true;
        public volatile bool textFixEnabled = false;
        public volatile bool tooltipFixEnabled = true;
        public volatile bool gestureFixEnabled = true;
        public volatile bool devFixEnabled = true;
        public volatile bool doubleTapEnabled = true;
        public volatile bool mouseFixEnabled = true;
        public volatile bool lifecycleEnabled = true;
        public volatile bool pickFixEnabled = true;
        public override void ExposeData()
        {
            base.ExposeData();
            bool lifecycle = lifecycleEnabled;
            Scribe_Values.Look(ref lifecycle, "lifecycleEnabled", true);
            lifecycleEnabled = lifecycle;
            bool checkboxFixEnabledValue = checkboxFixEnabled;
            Scribe_Values.Look(ref checkboxFixEnabledValue, "checkboxFixEnabled", true);
            checkboxFixEnabled = checkboxFixEnabledValue;
            bool textFixEnabledValue = textFixEnabled;
            Scribe_Values.Look(ref textFixEnabledValue, "textFixEnabled", false);
            textFixEnabled = textFixEnabledValue;
            bool tooltipFixEnabledValue = tooltipFixEnabled;
            Scribe_Values.Look(ref tooltipFixEnabledValue, "tooltipFixEnabled", true);
            tooltipFixEnabled = tooltipFixEnabledValue;
            bool gestureFixEnabledValue = gestureFixEnabled;
            Scribe_Values.Look(ref gestureFixEnabledValue, "gestureFixEnabled", true);
            gestureFixEnabled = gestureFixEnabledValue;
            bool devFixEnabledValue = devFixEnabled;
            Scribe_Values.Look(ref devFixEnabledValue, "devFixEnabled", true);
            devFixEnabled = devFixEnabledValue;
            bool doubleTapEnabledValue = doubleTapEnabled;
            Scribe_Values.Look(ref doubleTapEnabledValue, "doubleTapEnabled", true);
            doubleTapEnabled = doubleTapEnabledValue;
            bool mouseFixEnabledValue = mouseFixEnabled;
            Scribe_Values.Look(ref mouseFixEnabledValue, "mouseFixEnabled", true);
            mouseFixEnabled = mouseFixEnabledValue;
            bool pickFixEnabledValue = pickFixEnabled;
            Scribe_Values.Look(ref pickFixEnabledValue, "pickFixEnabled", true);
            pickFixEnabled = pickFixEnabledValue;
        }
    }
    public sealed class TouchFixSettingsMod : Mod
    {
        private static volatile TouchFixSettings settings;
        internal static bool CheckboxFixEnabled => settings == null || settings.checkboxFixEnabled;
        internal static bool TextFixEnabled => settings != null && settings.textFixEnabled;
        internal static bool TextFixActive;
        internal static bool TooltipFixEnabled => settings == null || settings.tooltipFixEnabled;
        internal static bool GestureFixEnabled => settings == null || settings.gestureFixEnabled;
        internal static bool DevFixEnabled => settings == null || settings.devFixEnabled;
        internal static bool DoubleTapEnabled => settings == null || settings.doubleTapEnabled;
        internal static bool LifecycleEnabled => settings == null || settings.lifecycleEnabled;
        internal static bool MouseFixEnabled => settings == null || settings.mouseFixEnabled;
        internal static bool PickFixEnabled => settings == null || settings.pickFixEnabled;
        public TouchFixSettingsMod(ModContentPack content) : base(content) { settings = GetSettings<TouchFixSettings>(); }
        public override string SettingsCategory() => "WTIO Unified";
        private bool DrawSwitch(Rect r, string label, bool value, bool available = true)
        {
            float bw = 110f;
            Widgets.Label(new Rect(r.x, r.y, r.width - bw - 8f, r.height), label);
            return Widgets.ButtonText(new Rect(r.xMax - bw, r.y, bw, r.height), available ? (value ? "ON" : "OFF") : "N/A", true, true, available);
        }
        public override void DoSettingsWindowContents(Rect inRect)
        {
            float x = inRect.x + 8f, y = inRect.y + 4f, w = inRect.width - 16f;
            float h = 32f;
            if (DrawSwitch(new Rect(x, y, w, h), "Checkbox interaction", CheckboxFixEnabled, ToggleFixPatches.Available))
            {
                settings.checkboxFixEnabled = !settings.checkboxFixEnabled;
                ToggleFixPatches.ResetDedup();
                WriteSettings();
            }
            y += h + 3f;
#if WTIO_IME
            if (DrawSwitch(new Rect(x, y, w, h), "Experimental IME (restart required)", TextFixEnabled))
            {
                settings.textFixEnabled = !settings.textFixEnabled;
                WriteSettings();
            }
            y += h + 3f;
#endif
            if (DrawSwitch(new Rect(x, y, w, h), "Persistent tooltip / cursor parking", TooltipFixEnabled))
            {
                settings.tooltipFixEnabled = !settings.tooltipFixEnabled;
                WriteSettings();
            }
            y += h + 3f;
            if (DrawSwitch(new Rect(x, y, w, h), "Multi-touch / pointer recovery", GestureFixEnabled, PointerPatches.Available))
            {
                settings.gestureFixEnabled = !settings.gestureFixEnabled;
                WriteSettings();
            }
            y += h + 3f;
            if (DrawSwitch(new Rect(x, y, w, h), "Developer tool input", DevFixEnabled))
            {
                settings.devFixEnabled = !settings.devFixEnabled;
                WriteSettings();
            }
            y += h + 3f;
            if (DrawSwitch(new Rect(x, y, w, h), "Building double-tap selection", DoubleTapEnabled))
            {
                settings.doubleTapEnabled = !settings.doubleTapEnabled;
                WriteSettings();
            }
            y += h + 3f;
            if (DrawSwitch(new Rect(x, y, w, h), "Legacy mouse button release", MouseFixEnabled, InputReleasePatches.MouseFixAvailable))
            {
                settings.mouseFixEnabled = !settings.mouseFixEnabled;
                WriteSettings();
            }
            y += h + 3f;
            if (DrawSwitch(new Rect(x, y, w, h), "Precise entity selection", PickFixEnabled))
            {
                settings.pickFixEnabled = !settings.pickFixEnabled;
                WriteSettings();
            }
            y += h + 3f;
            if (DrawSwitch(new Rect(x, y, w, h), "Legacy lifecycle recovery", LifecycleEnabled, InputReleasePatches.LifecycleAvailable))
            {
                InputReleasePatches.ClearTrackedKeys();
                settings.lifecycleEnabled = !settings.lifecycleEnabled;
                WriteSettings();
            }
            y += h + 3f;
            Widgets.Label(new Rect(x, y + 4f, w, 76f), "IME requires restart. Other switches apply immediately. N/A means this game build no longer exposes that legacy hook; Waylith 0.0.47 resets InputSystem on focus loss upstream.");
        }
    }
}
