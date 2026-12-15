using System;
using System.Collections;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.Versioning;
using System.Text;
using System.Threading;
using HarmonyLib;
using Verse;

[assembly: CompilationRelaxations(8)]
[assembly: RuntimeCompatibility(WrapNonExceptionThrows = true)]
[assembly: Debuggable(DebuggableAttribute.DebuggingModes.IgnoreSymbolStoreSequencePoints)]
[assembly: TargetFramework(".NETCoreApp,Version=v10.0", FrameworkDisplayName = ".NET 10.0")]
[assembly: AssemblyCompany("GlyphFix")]
[assembly: AssemblyConfiguration("Release")]
[assembly: AssemblyFileVersion("2.6.1.0")]
[assembly: AssemblyInformationalVersion("2.6.1")]
[assembly: AssemblyProduct("GlyphFix")]
[assembly: AssemblyTitle("GlyphFix")]
[assembly: AssemblyVersion("2.6.1.0")]
[module: RefSafetyRules(11)]
namespace AgentTouchFix;

[StaticConstructorOnStartup]
internal static class Bootstrap
{
	private const string SwitchPath = "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconpath";

	static Bootstrap()
	{
		try
		{
			Refl.Info("AgentTouchFix " + typeof(Bootstrap).Assembly.GetName().Version?.ToString() + " bootstrapping (harmony " + typeof(Harmony).Assembly.GetName().Version?.ToString() + ")");
			string mode = "";
			try
			{
				if (File.Exists("/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconpath"))
				{
					mode = (File.ReadAllText("/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconpath") ?? "").Trim();
				}
			}
			catch (Exception ex)
			{
				Refl.Warn("iconpath switch: " + ex.Message);
			}
			IconFieldFix.Init(mode);
			IconFieldFix.Install();
			UvFix.Init();
			ContentFallbackFix.Install();
			CollectionFix.Install();
			IconFallbackFix.Init();
			IconFallbackFix.Install();
			TestSpawn.Install();
			Refl.Info("BUILD 2.6.1 iconfallback (uiIcon fallback + CutoutComplexUI material dropped at draw time + miss-only texture extension fallback + collection variant mask filter + def-level icon fallback when the instance texture is unusable + testspawn diagnostic: after a save loads, one copy of each held weapon is dropped at the pawn and both instances are logged)");
		}
		catch (Exception ex2)
		{
			Refl.ErrOnce("bootstrap failed: " + ex2);
		}
	}
}
internal static class CollectionFix
{
	private const int LogCap = 5;

	private static int _logged;

	private static int _dropped;

	private static int _warned;

	private static FieldInfo _subGraphics;

	private static FieldInfo _path;

	internal static void Install()
	{
		//IL_00d2: Unknown result type (might be due to invalid IL or missing references)
		//IL_00da: Unknown result type (might be due to invalid IL or missing references)
		//IL_00e6: Expected Obj, but got Unknown
		try
		{
			Type type = Refl.T("Verse.Graphic_Collection");
			if (type == null)
			{
				Refl.Warn("collection: Verse.Graphic_Collection not loaded, mask filter skipped");
				return;
			}
			MethodInfo methodInfo = Refl.M(type, "Init", 1);
			if (methodInfo == null)
			{
				Refl.Warn("collection: Graphic_Collection.Init(GraphicRequest) not found, mask filter skipped");
				return;
			}
			_subGraphics = Field(type, "subGraphics");
			_path = Field(Refl.T("Verse.Graphic") ?? type.BaseType, "path");
			if (_subGraphics == null || _path == null)
			{
				Refl.Warn("collection: subGraphics/path not reachable by reflection, mask filter skipped");
				return;
			}
			MethodInfo method = typeof(CollectionFix).GetMethod("AfterInit", BindingFlags.Static | BindingFlags.NonPublic);
			if (method == null)
			{
				Refl.Warn("collection: postfix method missing, mask filter skipped");
				return;
			}
			new Harmony("sleepsheep.waylith.agenttouchfix.collection").Patch((MethodBase)methodInfo, (HarmonyMethod)null, new HarmonyMethod(method), (HarmonyMethod)null, (HarmonyMethod)null);
			Refl.Info("collection: mask filter armed (postfix on Verse.Graphic_Collection.Init)");
		}
		catch (Exception ex)
		{
			Refl.Warn("collection: install failed: " + ex.Message);
		}
	}

	private static void AfterInit(object __instance)
	{
		try
		{
			if (__instance == null || !(_subGraphics.GetValue(__instance) is Array { Length: >=2 } array))
			{
				return;
			}
			string[] array2 = new string[array.Length];
			for (int i = 0; i < array.Length; i++)
			{
				object value = array.GetValue(i);
				array2[i] = ((value == null) ? null : Leaf((string)_path.GetValue(value)));
			}
			List<int> list = CollectionVariants.Survivors(array2);
			if (list == null)
			{
				if (Interlocked.Increment(ref _logged) <= 5)
				{
					Refl.Info("collection: variant shape unexpected, left untouched (n=" + array2.Length + ")");
				}
			}
			else if (list.Count != array2.Length)
			{
				Array array3 = Array.CreateInstance(array.GetType().GetElementType(), list.Count);
				for (int j = 0; j < list.Count; j++)
				{
					array3.SetValue(array.GetValue(list[j]), j);
				}
				_subGraphics.SetValue(__instance, array3);
				if (Interlocked.Increment(ref _dropped) <= 5)
				{
					Refl.Info("collection: dropped " + (array2.Length - list.Count) + " mask variant(s) at '" + Leaf((string)_path.GetValue(__instance)) + "', " + array2.Length + " -> " + list.Count);
				}
			}
		}
		catch (Exception ex)
		{
			if (Interlocked.Exchange(ref _warned, 1) == 0)
			{
				Refl.Warn("collection: " + ex.Message);
			}
		}
	}

	private static string Leaf(string path)
	{
		if (string.IsNullOrEmpty(path))
		{
			return null;
		}
		int num = path.LastIndexOfAny(new char[2] { '/', '\\' });
		if (num >= 0)
		{
			return path.Substring(num + 1);
		}
		return path;
	}

	private static FieldInfo Field(Type t, string name)
	{
		while (t != null)
		{
			FieldInfo field = t.GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
			if (field != null)
			{
				return field;
			}
			t = t.BaseType;
		}
		return null;
	}
}
internal static class CollectionVariants
{
	internal const string ShapeLog = "collection: variant shape unexpected, left untouched (n=";

	internal static IReadOnlyList<string> Filter(IReadOnlyList<string> names)
	{
		return Filter(names, null);
	}

	internal static IReadOnlyList<string> Filter(IReadOnlyList<string> names, Action<string> log)
	{
		if (names == null || names.Count == 0)
		{
			return Array.Empty<string>();
		}
		List<int> list = Survivors(names);
		if (list == null)
		{
			log?.Invoke("collection: variant shape unexpected, left untouched (n=" + names.Count + ")");
			return names;
		}
		List<string> list2 = new List<string>(list.Count);
		for (int i = 0; i < list.Count; i++)
		{
			list2.Add(names[list[i]]);
		}
		return list2;
	}

	internal static List<int> Survivors(IReadOnlyList<string> names)
	{
		if (names == null || names.Count == 0)
		{
			return new List<int>();
		}
		Dictionary<string, List<int>> dictionary = new Dictionary<string, List<int>>(StringComparer.Ordinal);
		List<string> list = new List<string>();
		for (int i = 0; i < names.Count; i++)
		{
			string text = MaskName.VariantKey(names[i]);
			if (text == null)
			{
				return null;
			}
			if (!dictionary.TryGetValue(text, out var value))
			{
				value = (dictionary[text] = new List<int>(2));
				list.Add(text);
			}
			value.Add(i);
		}
		List<int> list3 = new List<int>(names.Count / 2);
		for (int j = 0; j < list.Count; j++)
		{
			List<int> list4 = dictionary[list[j]];
			if (list4.Count != 2)
			{
				return null;
			}
			int num = -1;
			for (int k = 0; k < list4.Count; k++)
			{
				if (MaskName.IsVariantMask(names[list4[k]]))
				{
					if (num >= 0)
					{
						return null;
					}
					num = list4[k];
				}
			}
			if (num < 0)
			{
				return null;
			}
			list3.Add((list4[0] == num) ? list4[1] : list4[0]);
		}
		if (list3.Count * 2 != names.Count)
		{
			return null;
		}
		list3.Sort();
		return list3;
	}
}
internal static class ContentFallbackFix
{
	private const int LogCap = 5;

	private static int _logged;

	private static int _hits;

	private static int _warned;

	private static MethodInfo _finderGet;

	private static MethodInfo _holderGet;

	[ThreadStatic]
	private static bool _busy;

	internal static void Install()
	{
		Type type = Refl.T("UnityEngine.Texture2D") ?? Refl.T("Waylith.Rendering.Texture2D");
		if (type == null)
		{
			Refl.Warn("contentfix: no Texture2D type to close ContentFinder`1 with");
			return;
		}
		_finderGet = Closed(type, "Verse.ContentFinder`1", "Get", new Type[2]
		{
			typeof(string),
			typeof(bool)
		});
		if (_finderGet == null)
		{
			Refl.Warn("contentfix: ContentFinder<" + type.Name + ">.Get(string, bool) not found");
		}
		else
		{
			Patch(_finderGet, "OnFinderMiss", "contentfix: postfix on ContentFinder<" + type.Name + ">.Get(string, bool)");
		}
		_holderGet = Closed(type, "Verse.ModContentHolder`1", "Get", new Type[1] { typeof(string) });
		if (_holderGet == null)
		{
			Refl.Warn("contentfix: ModContentHolder<" + type.Name + ">.Get(string) not found");
		}
		else
		{
			Patch(_holderGet, "OnHolderMiss", "contentfix: postfix on ModContentHolder<" + type.Name + ">.Get(string)");
		}
		Refl.Info("contentfix: miss-only extension fallback armed (" + string.Join(" ", ExtensionFallback.Extensions) + ")");
	}

	private static MethodInfo Closed(Type tex, string generic, string method, Type[] signature)
	{
		try
		{
			Type type = Refl.T(generic);
			if (type == null)
			{
				return null;
			}
			return type.MakeGenericType(tex).GetMethod(method, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic, null, signature, null);
		}
		catch (Exception ex)
		{
			Refl.Warn("contentfix: " + generic + "[" + tex.Name + "]." + method + ": " + ex.Message);
			return null;
		}
	}

	private static void Patch(MethodInfo target, string postfixName, string what)
	{
		//IL_0018: Unknown result type (might be due to invalid IL or missing references)
		//IL_0020: Unknown result type (might be due to invalid IL or missing references)
		//IL_002c: Expected Obj, but got Unknown
		try
		{
			MethodInfo method = typeof(ContentFallbackFix).GetMethod(postfixName, BindingFlags.Static | BindingFlags.NonPublic);
			new Harmony("sleepsheep.waylith.agenttouchfix.contentfix").Patch((MethodBase)target, (HarmonyMethod)null, new HarmonyMethod(method), (HarmonyMethod)null, (HarmonyMethod)null);
			Refl.Info(what);
		}
		catch (Exception ex)
		{
			Refl.Warn("contentfix: patch failed on " + target.Name + ": " + ex.Message);
		}
	}

	private static void OnFinderMiss(string itemPath, ref object __result)
	{
		if (__result == null && !_busy)
		{
			Fallback(itemPath, null, ref __result);
		}
	}

	private static void OnHolderMiss(object __instance, string path, ref object __result)
	{
		if (__result == null && !_busy && __instance != null)
		{
			Fallback(path, __instance, ref __result);
		}
	}

	private static void Fallback(string path, object instance, ref object result)
	{
		try
		{
			Func<string, object> load = ((instance == null) ? new Func<string, object>(TryFinder) : ((Func<string, object>)((string p) => TryHolder(instance, p))));
			_busy = true;
			object obj;
			string hitPath;
			try
			{
				obj = ExtensionFallback.FirstHit(path, load, out hitPath, out var _);
			}
			finally
			{
				_busy = false;
			}
			if (obj != null)
			{
				result = obj;
				Interlocked.Increment(ref _hits);
				if (Interlocked.Increment(ref _logged) <= 5)
				{
					Refl.Info("content: extension fallback '" + path + "' -> '" + hitPath + "'");
				}
			}
		}
		catch (Exception ex)
		{
			if (Interlocked.Exchange(ref _warned, 1) == 0)
			{
				Refl.Warn("contentfix: " + ex.Message);
			}
		}
	}

	private static object TryFinder(string path)
	{
		try
		{
			return (_finderGet == null) ? null : _finderGet.Invoke(null, new object[2] { path, false });
		}
		catch
		{
			return null;
		}
	}

	private static object TryHolder(object instance, string path)
	{
		try
		{
			return (_holderGet == null) ? null : _holderGet.Invoke(instance, new object[1] { path });
		}
		catch
		{
			return null;
		}
	}
}
internal static class ExtensionFallback
{
	internal static readonly string[] Extensions = new string[4] { ".png", ".psd", ".jpg", ".dds" };

	private static readonly string[] Known = new string[5] { ".png", ".psd", ".jpg", ".jpeg", ".dds" };

	internal static string[] Candidates(string path)
	{
		string text = (string.IsNullOrEmpty(path) ? null : path.Trim());
		if (string.IsNullOrEmpty(text))
		{
			return Array.Empty<string>();
		}
		if (HasExtension(text))
		{
			return Array.Empty<string>();
		}
		string[] array = new string[Extensions.Length];
		for (int i = 0; i < Extensions.Length; i++)
		{
			array[i] = text + Extensions[i];
		}
		return array;
	}

	internal static T FirstHit<T>(string path, Func<string, T> load, out string hitPath, out int tried) where T : class
	{
		hitPath = null;
		tried = 0;
		if (load == null)
		{
			return null;
		}
		string[] array = Candidates(path);
		for (int i = 0; i < array.Length; i++)
		{
			tried++;
			T val = load(array[i]);
			if (val != null)
			{
				hitPath = array[i];
				return val;
			}
		}
		return null;
	}

	private static bool HasExtension(string path)
	{
		int num = path.LastIndexOfAny(new char[2] { '/', '\\' });
		string text = ((num < 0) ? path : path.Substring(num + 1));
		if (text.Length == 0)
		{
			return false;
		}
		string[] known = Known;
		foreach (string text2 in known)
		{
			if (text.Length > text2.Length && text.EndsWith(text2, StringComparison.OrdinalIgnoreCase))
			{
				return true;
			}
		}
		return false;
	}
}
internal static class IconFallbackDecision
{
	internal const string None = "";

	internal const string UiIcon = "uiIcon";

	internal const string Graphic = "graphic";

	internal static bool Drawable(bool isNull, bool isBadTex)
	{
		if (!isNull)
		{
			return !isBadTex;
		}
		return false;
	}

	internal static string Choose(bool resultDrawable, bool uiIconDrawable, bool graphicDrawable)
	{
		if (resultDrawable)
		{
			return "";
		}
		if (uiIconDrawable)
		{
			return "uiIcon";
		}
		if (graphicDrawable)
		{
			return "graphic";
		}
		return "";
	}

	internal static bool Enabled(string switchText)
	{
		if (switchText == null)
		{
			return true;
		}
		string text = switchText.Trim().ToLowerInvariant();
		if (text.Length == 0)
		{
			return true;
		}
		switch (text)
		{
		default:
			return !(text == "disabled");
		case "off":
		case "0":
		case "false":
		case "disable":
			return false;
		}
	}
}
internal static class IconFallbackFix
{
	internal const string SwitchPath = "/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback";

	private const int LogCap = 5;

	private const string HarmonyId = "sleepsheep.waylith.agenttouchfix.iconfallback";

	private static bool _off;

	private static bool _resolved;

	private static int _hits;

	private static int _warned;

	private static Type _thingType;

	private static Type _thingDefType;

	private static Type _materialType;

	private static Type _colorType;

	private static object _badTex;

	private static object _white;

	private static FieldInfo _fUiIcon;

	private static FieldInfo _fGraphic;

	private static FieldInfo _fRot;

	private static FieldInfo _fDef;

	private static FieldInfo _fDefName;

	private static PropertyInfo _pUiIcon;

	private static PropertyInfo _pDefName;

	private static PropertyInfo _pMainTexture;

	private static MethodInfo _matAt;

	private static bool _matAtTwoArgs;

	internal static void Init()
	{
		try
		{
			string switchText = "";
			try
			{
				if (File.Exists("/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback"))
				{
					switchText = File.ReadAllText("/data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback");
				}
			}
			catch (Exception ex)
			{
				Refl.Warn("iconfallback: switch unreadable: " + ex.Message);
			}
			_off = !IconFallbackDecision.Enabled(switchText);
			if (_off)
			{
				Refl.Info("iconfallback: disabled by /data/data/com.ports1de.waylith/files/game/agenttouchfix.iconfallback");
			}
		}
		catch (Exception ex2)
		{
			WarnOnce("init: " + ex2.Message);
		}
	}

	private static void PostfixThing<TTex, TMat, TCol>(object thing, ref TTex __result, ref TMat material, ref TCol color)
	{
		if (!NeedsFallback(__result))
		{
			return;
		}
		try
		{
			object def = ((_fDef == null) ? null : _fDef.GetValue(thing));
			string text = Pick(def, out var tex);
			if (text.Length != 0)
			{
				TTex val = (TTex)tex;
				__result = val;
				material = default;
				if (_white != null)
				{
					color = (TCol)_white;
				}
				Report(def, text);
			}
		}
		catch (Exception ex)
		{
			WarnOnce(ex.Message);
		}
	}

	private static void PostfixDef<TTex, TMat>(object thingDef, ref TTex __result, ref TMat material)
	{
		if (!NeedsFallback(__result))
		{
			return;
		}
		try
		{
			string text = Pick(thingDef, out var tex);
			if (text.Length != 0)
			{
				TTex val = (TTex)tex;
				__result = val;
				material = default;
				Report(thingDef, text);
			}
		}
		catch (Exception ex)
		{
			WarnOnce(ex.Message);
		}
	}

	private static bool NeedsFallback<T>(T result)
	{
		object obj = result;
		if (obj != null)
		{
			return obj == _badTex;
		}
		return true;
	}

	private static string Pick(object def, out object tex)
	{
		tex = null;
		if (def == null)
		{
			return "";
		}
		object obj = Read(_fUiIcon, _pUiIcon, def);
		bool flag = IsDrawable(obj);
		object obj2 = null;
		bool graphicDrawable = false;
		if (!flag)
		{
			obj2 = GraphicTexture(def);
			graphicDrawable = IsDrawable(obj2);
		}
		string text = IconFallbackDecision.Choose(resultDrawable: false, flag, graphicDrawable);
		if (text == "uiIcon")
		{
			tex = obj;
		}
		else if (text == "graphic")
		{
			tex = obj2;
		}
		return text;
	}

	private static object GraphicTexture(object def)
	{
		if (_fGraphic == null || _matAt == null || _fRot == null)
		{
			return null;
		}
		object value = _fGraphic.GetValue(def);
		if (value == null)
		{
			return null;
		}
		object value2 = _fRot.GetValue(def);
		object obj = (_matAtTwoArgs ? _matAt.Invoke(value, new object[2] { value2, null }) : _matAt.Invoke(value, new object[1] { value2 }));
		if (obj == null || _pMainTexture == null)
		{
			return null;
		}
		return _pMainTexture.GetValue(obj, null);
	}

	private static bool IsDrawable(object tex)
	{
		return IconFallbackDecision.Drawable(tex == null, _badTex != null && tex == _badTex);
	}

	private static object Read(FieldInfo field, PropertyInfo prop, object def)
	{
		try
		{
			if (field != null)
			{
				return field.GetValue(def);
			}
			if (prop != null)
			{
				return prop.GetValue(def, null);
			}
		}
		catch (Exception ex)
		{
			WarnOnce("read: " + ex.Message);
		}
		return null;
	}

	private static string DefName(object def)
	{
		return (Read(_fDefName, _pDefName, def) as string) ?? "?";
	}

	private static void Report(object def, string source)
	{
		if (Interlocked.Increment(ref _hits) <= 5)
		{
			Refl.Info("icon fallback: " + DefName(def) + " via " + source);
		}
	}

	private static void WarnOnce(string m)
	{
		if (Interlocked.Exchange(ref _warned, 1) == 0)
		{
			Refl.Warn("iconfallback: " + m);
		}
	}

	private static void Resolve()
	{
		if (_resolved)
		{
			return;
		}
		_resolved = true;
		_thingType = Refl.T("Verse.Thing");
		_thingDefType = Refl.T("Verse.ThingDef");
		if (_thingDefType != null)
		{
			_fUiIcon = Field(_thingDefType, "uiIcon");
			if (_fUiIcon == null)
			{
				_pUiIcon = Prop(_thingDefType, "uiIcon");
			}
			_fGraphic = Field(_thingDefType, "graphic");
			_fRot = Field(_thingDefType, "defaultPlacingRot");
			_fDefName = Field(_thingDefType, "defName");
			if (_fDefName == null)
			{
				_pDefName = Prop(_thingDefType, "defName");
			}
		}
		if (_thingType != null)
		{
			_fDef = Field(_thingType, "def");
		}
		try
		{
			Type type = ((_fGraphic == null) ? null : _fGraphic.FieldType);
			if (type != null)
			{
				MethodInfo[] methods = type.GetMethods(BindingFlags.Instance | BindingFlags.Public);
				foreach (MethodInfo methodInfo in methods)
				{
					if (!(methodInfo.Name != "MatAt"))
					{
						ParameterInfo[] parameters = methodInfo.GetParameters();
						if (parameters.Length != 0 && !(parameters[0].ParameterType.Name != "Rot4"))
						{
							_matAt = methodInfo;
							_matAtTwoArgs = parameters.Length >= 2;
							_materialType = methodInfo.ReturnType;
							break;
						}
					}
				}
				if (_matAt != null)
				{
					_pMainTexture = Prop(_materialType, "mainTexture");
				}
			}
		}
		catch (Exception ex)
		{
			WarnOnce("graphic: " + ex.Message);
		}
		try
		{
			Type type2 = Refl.T("Verse.BaseContent");
			if (type2 != null)
			{
				FieldInfo fieldInfo = type2.GetField("BadTex", BindingFlags.Static | BindingFlags.Public) ?? type2.GetField("BadTex", BindingFlags.Static | BindingFlags.NonPublic);
				if (fieldInfo != null)
				{
					_badTex = fieldInfo.GetValue(null);
				}
			}
		}
		catch (Exception ex2)
		{
			WarnOnce("BadTex: " + ex2.Message);
		}
		try
		{
			Type type3 = _colorType ?? Refl.T("UnityEngine.Color");
			if (type3 != null)
			{
				_colorType = type3;
				PropertyInfo propertyInfo = null;
				Type type4 = type3;
				while (type4 != null && propertyInfo == null)
				{
					propertyInfo = type4.GetProperty("white", BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
					type4 = type4.BaseType;
				}
				if (propertyInfo != null)
				{
					_white = propertyInfo.GetValue(null, null);
				}
				else
				{
					FieldInfo fieldInfo2 = type3.GetField("white", BindingFlags.Static | BindingFlags.Public) ?? type3.GetField("white", BindingFlags.Static | BindingFlags.NonPublic);
					if (fieldInfo2 != null)
					{
						_white = fieldInfo2.GetValue(null);
					}
				}
			}
			if (_white == null)
			{
				WarnOnce("Color.white not found");
			}
		}
		catch (Exception ex3)
		{
			WarnOnce("Color.white: " + ex3.Message);
		}
	}

	private static FieldInfo Field(Type t, string name)
	{
		Type type = t;
		while (type != null)
		{
			FieldInfo field = type.GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
			if (field != null)
			{
				return field;
			}
			type = type.BaseType;
		}
		return null;
	}

	private static PropertyInfo Prop(Type t, string name)
	{
		Type type = t;
		while (type != null)
		{
			PropertyInfo property = type.GetProperty(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
			if (property != null && property.GetIndexParameters().Length == 0)
			{
				return property;
			}
			type = type.BaseType;
		}
		return null;
	}

	private static ParameterInfo Param(ParameterInfo[] ps, string name)
	{
		for (int i = 0; i < ps.Length; i++)
		{
			if (ps[i].Name == name)
			{
				return ps[i];
			}
		}
		return null;
	}

	internal static void Install()
	{
		//IL_0083: Unknown result type (might be due to invalid IL or missing references)
		//IL_0089: Expected Obj, but got Unknown
		//IL_01dd: Unknown result type (might be due to invalid IL or missing references)
		//IL_01e9: Expected Obj, but got Unknown
		try
		{
			if (_off)
			{
				return;
			}
			Type type = Refl.T("Verse.Widgets");
			if (type == null)
			{
				Refl.Warn("iconfallback: Verse.Widgets not found");
				return;
			}
			Resolve();
			if (_thingDefType == null)
			{
				Refl.Warn("iconfallback: Verse.ThingDef not found");
				return;
			}
			MethodInfo method = typeof(IconFallbackFix).GetMethod("PostfixThing", BindingFlags.Static | BindingFlags.NonPublic);
			MethodInfo method2 = typeof(IconFallbackFix).GetMethod("PostfixDef", BindingFlags.Static | BindingFlags.NonPublic);
			Harmony val = new Harmony("sleepsheep.waylith.agenttouchfix.iconfallback");
			int num = 0;
			MethodInfo[] methods = type.GetMethods(BindingFlags.Static | BindingFlags.Public);
			foreach (MethodInfo methodInfo in methods)
			{
				if (methodInfo.Name != "GetIconFor")
				{
					continue;
				}
				ParameterInfo[] parameters = methodInfo.GetParameters();
				if (parameters.Length == 0)
				{
					continue;
				}
				bool flag = _thingType != null && parameters[0].ParameterType == _thingType;
				bool flag2 = parameters[0].ParameterType == _thingDefType;
				if (!flag && !flag2)
				{
					continue;
				}
				ParameterInfo parameterInfo = Param(parameters, "material");
				if (parameterInfo == null || !parameterInfo.ParameterType.IsByRef)
				{
					continue;
				}
				try
				{
					MethodInfo methodInfo2;
					if (flag)
					{
						ParameterInfo parameterInfo2 = Param(parameters, "color");
						if (parameterInfo2 != null && (!(_colorType != null) || !(parameterInfo2.ParameterType != _colorType)))
						{
							methodInfo2 = method.MakeGenericMethod(methodInfo.ReturnType, parameterInfo.ParameterType.GetElementType(), parameterInfo2.ParameterType.GetElementType());
							goto IL_01d7;
						}
						continue;
					}
					methodInfo2 = method2.MakeGenericMethod(methodInfo.ReturnType, parameterInfo.ParameterType.GetElementType());
					goto IL_01d7;
					IL_01d7:
					val.Patch((MethodBase)methodInfo, (HarmonyMethod)null, new HarmonyMethod(methodInfo2), (HarmonyMethod)null, (HarmonyMethod)null);
					num++;
				}
				catch (Exception ex)
				{
					Refl.Warn("iconfallback: " + methodInfo.Name + "/" + parameters.Length + " not patched: " + ex.Message);
				}
			}
			Refl.Info("iconfallback: patched " + num + " GetIconFor overload(s)");
		}
		catch (Exception ex2)
		{
			WarnOnce("install: " + ex2.Message);
		}
	}
}
internal static class IconFieldFix
{
	private sealed class ReferenceEqualityComparer : IEqualityComparer<object>
	{
		internal static readonly ReferenceEqualityComparer Instance = new ReferenceEqualityComparer();

		bool IEqualityComparer<object>.Equals(object a, object b)
		{
			return a == b;
		}

		int IEqualityComparer<object>.GetHashCode(object o)
		{
			return RuntimeHelpers.GetHashCode(o);
		}
	}

	private const int DoneCap = 4096;

	private const int NameCap = 512;

	private static int _filled;

	private static int _cleared;

	private static int _warned;

	private static FieldInfo _fIcon;

	private static FieldInfo _fMat;

	private static FieldInfo _fGraphic;

	private static FieldInfo _fGraphicData;

	private static FieldInfo _fTexPath;

	private static FieldInfo _fPath;

	private static FieldInfo _fDefName;

	private static Type _defType;

	private static Type _badTexType;

	private static object _badTex;

	private static MethodInfo _finder;

	private static string _mode = "plain";

	private static readonly HashSet<object> _done = new HashSet<object>(ReferenceEqualityComparer.Instance);

	private static readonly Dictionary<object, string> _names = new Dictionary<object, string>(ReferenceEqualityComparer.Instance);

	private static readonly Dictionary<Type, PropertyInfo> _nameProp = new Dictionary<Type, PropertyInfo>();

	private static int _nextProbe;

	private static bool _probeOff;

	private static bool _probeSeen;

	private static object _sentinel;

	private static MethodInfo _defDbGet;

	internal static void Init(string mode)
	{
		_mode = (string.IsNullOrEmpty(mode) ? "plain" : mode.Trim().ToLowerInvariant());
	}

	[HarmonyPriority(200)]
	internal static void Prefix(object[] __args)
	{
		try
		{
			if (__args == null || __args.Length < 2)
			{
				return;
			}
			object obj = __args[1];
			if (obj == null)
			{
				return;
			}
			if (Environment.TickCount - _nextProbe >= 0)
			{
				Probe();
			}
			if (_done.Contains(obj))
			{
				return;
			}
			object obj2 = obj;
			if (obj.GetType().Name != "ThingDef")
			{
				object obj3 = Prop(obj, "def");
				if (obj3 != null && obj3 != obj)
				{
					obj2 = obj3;
				}
				if (obj2 != obj && _done.Contains(obj2))
				{
					Remember(obj);
					return;
				}
			}
			if (_defType != obj2.GetType())
			{
				Resolve(obj2.GetType());
			}
			if (_fIcon == null)
			{
				WarnOnce("uiIcon field not found on " + obj2.GetType().Name);
				return;
			}
			object value = _fIcon.GetValue(obj2);
			bool flag = value != null && !IsBad(value);
			if (!flag)
			{
				flag = Fill(obj2);
			}
			if (_fMat != null)
			{
				object value2 = _fMat.GetValue(obj2);
				if (value2 != null)
				{
					string text = NameOf(value2);
					if (IconPath.UsePlain(text, _mode))
					{
						_fMat.SetValue(obj2, null);
						if (Interlocked.Increment(ref _cleared) <= 5)
						{
							Refl.Info("drawfix: dropped icon material '" + text + "' on " + DefName(obj2));
						}
					}
				}
			}
			if (flag)
			{
				Remember(obj2);
				if (obj2 != obj)
				{
					Remember(obj);
				}
			}
		}
		catch (Exception ex)
		{
			WarnOnce(ex.Message);
		}
	}

	private static void Remember(object def)
	{
		if (_done.Count >= 4096)
		{
			_done.Clear();
		}
		_done.Add(def);
	}

	private static bool Fill(object def)
	{
		object obj = ((_fGraphic == null) ? null : _fGraphic.GetValue(def));
		string text = null;
		if (obj != null && _fPath != null)
		{
			text = _fPath.GetValue(obj) as string;
		}
		if (string.IsNullOrEmpty(text) && _fGraphicData != null && _fTexPath != null)
		{
			object value = _fGraphicData.GetValue(def);
			if (value != null)
			{
				text = _fTexPath.GetValue(value) as string;
			}
		}
		if (string.IsNullOrEmpty(text))
		{
			return false;
		}
		object obj2 = Load(text);
		if (obj2 == null)
		{
			obj2 = Load(text + "_south");
		}
		if (obj2 == null)
		{
			return false;
		}
		_fIcon.SetValue(def, obj2);
		int num = Interlocked.Increment(ref _filled);
		if (num <= 5)
		{
			Refl.Info("drawfix: uiIcon <- " + text + " on " + DefName(def));
		}
		else if (num % 100 == 0)
		{
			Refl.Info("drawfix: filled " + num + " icons at draw time");
		}
		return true;
	}

	private static object Load(string path)
	{
		try
		{
			return (_finder == null) ? null : _finder.Invoke(null, new object[2] { path, false });
		}
		catch
		{
			return null;
		}
	}

	private static bool IsBad(object tex)
	{
		if (_badTex == null)
		{
			return false;
		}
		return tex == _badTex;
	}

	private static string DefName(object def)
	{
		object obj;
		if (!(_fDefName == null))
		{
			obj = _fDefName.GetValue(def) as string;
			if (obj == null)
			{
				return "?";
			}
		}
		else
		{
			obj = "?";
		}
		return (string)obj;
	}

	private static string NameOf(object mat)
	{
		if (_names.TryGetValue(mat, out var value))
		{
			return value;
		}
		value = ReadName(mat);
		if (_names.Count >= 512)
		{
			_names.Clear();
		}
		_names[mat] = value;
		return value;
	}

	private static string ReadName(object mat)
	{
		try
		{
			Type type = mat.GetType();
			if (!_nameProp.TryGetValue(type, out var value))
			{
				PropertyInfo[] properties = type.GetProperties(BindingFlags.Instance | BindingFlags.Public);
				foreach (PropertyInfo propertyInfo in properties)
				{
					if (propertyInfo.Name == "name" && propertyInfo.GetIndexParameters().Length == 0)
					{
						value = propertyInfo;
						break;
					}
				}
				_nameProp[type] = value;
			}
			return (value == null) ? null : (value.GetValue(mat, null) as string);
		}
		catch
		{
			return null;
		}
	}

	private static void Resolve(Type defType)
	{
		_defType = defType;
		_fIcon = Field(defType, "uiIcon");
		_fMat = Field(defType, "uiIconMaterial");
		_fGraphic = Field(defType, "graphic");
		_fGraphicData = Field(defType, "graphicData");
		_fDefName = Field(defType, "defName");
		try
		{
			Type type = ((_fGraphicData == null) ? null : _fGraphicData.FieldType);
			if (type != null)
			{
				_fTexPath = Field(type, "texPath");
			}
			Type type2 = ((_fGraphic == null) ? null : _fGraphic.FieldType);
			if (type2 != null)
			{
				_fPath = Field(type2, "path");
			}
		}
		catch
		{
		}
		try
		{
			_badTexType = Refl.T("Verse.BaseContent");
			if (_badTexType != null)
			{
				FieldInfo fieldInfo = _badTexType.GetField("BadTex", BindingFlags.Static | BindingFlags.Public) ?? _badTexType.GetField("BadTex", BindingFlags.Static | BindingFlags.NonPublic);
				if (fieldInfo != null)
				{
					_badTex = fieldInfo.GetValue(null);
				}
			}
		}
		catch
		{
		}
		try
		{
			Type type3 = Type.GetType("Verse.ContentFinder`1, Assembly-CSharp");
			Type type4 = Refl.T("Waylith.Rendering.Texture2D");
			if (type3 != null && type4 != null)
			{
				_finder = type3.MakeGenericType(type4).GetMethod("Get", BindingFlags.Static | BindingFlags.Public, null, new Type[2]
				{
					typeof(string),
					typeof(bool)
				}, null);
			}
		}
		catch (Exception ex)
		{
			WarnOnce("ContentFinder: " + ex.Message);
		}
	}

	private static FieldInfo Field(Type t, string name)
	{
		Type type = t;
		while (type != null)
		{
			FieldInfo field = type.GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
			if (field != null)
			{
				return field;
			}
			type = type.BaseType;
		}
		return null;
	}

	private static object Prop(object o, string name)
	{
		if (o == null)
		{
			return null;
		}
		try
		{
			Type type = o.GetType();
			while (type != null)
			{
				PropertyInfo property = type.GetProperty(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
				if (property != null)
				{
					return property.GetValue(o, null);
				}
				type = type.BaseType;
			}
		}
		catch
		{
		}
		return null;
	}

	private static void WarnOnce(string m)
	{
		if (Interlocked.Exchange(ref _warned, 1) == 0)
		{
			Refl.Warn("drawfix: " + m);
		}
	}

	private static void ClearCaches(string why)
	{
		_done.Clear();
		_names.Clear();
		Refl.Info("drawfix: cache cleared (" + why + ")");
	}

	private static void OnPlayDataReload()
	{
		try
		{
			ClearCaches("play data reload");
		}
		catch (Exception ex)
		{
			WarnOnce(ex.Message);
		}
	}

	private static void Probe()
	{
		_nextProbe = Environment.TickCount + 250;
		if (_probeOff)
		{
			return;
		}
		try
		{
			object obj = Sentinel();
			if (obj != null && obj != _sentinel)
			{
				if (_probeSeen)
				{
					ClearCaches("sentinel changed");
				}
				_sentinel = obj;
				_probeSeen = true;
			}
		}
		catch (Exception ex)
		{
			_probeOff = true;
			WarnOnce("probe disabled: " + ex.Message);
		}
	}

	private static object Sentinel()
	{
		if (_defDbGet == null)
		{
			return null;
		}
		return _defDbGet.Invoke(null, new object[1] { "Steel" });
	}

	private static void InstallInvalidation()
	{
		//IL_007d: Unknown result type (might be due to invalid IL or missing references)
		//IL_0086: Unknown result type (might be due to invalid IL or missing references)
		//IL_0092: Expected Obj, but got Unknown
		Type type = Refl.T("Verse.PlayDataLoader");
		MethodInfo method = typeof(IconFieldFix).GetMethod("OnPlayDataReload", BindingFlags.Static | BindingFlags.NonPublic);
		int num = 0;
		if (type != null)
		{
			MethodInfo[] methods = type.GetMethods(BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
			foreach (MethodInfo methodInfo in methods)
			{
				if ((!(methodInfo.Name != "ClearAllPlayData") || !(methodInfo.Name != "HotReloadDefs")) && methodInfo.GetParameters().Length == 0)
				{
					try
					{
						new Harmony("sleepsheep.waylith.agenttouchfix.drawfix.reload").Patch((MethodBase)methodInfo, (HarmonyMethod)null, new HarmonyMethod(method), (HarmonyMethod)null, (HarmonyMethod)null);
						num++;
					}
					catch (Exception ex)
					{
						Refl.Warn("drawfix: hook " + methodInfo.Name + " failed: " + ex.Message);
					}
				}
			}
		}
		Refl.Info("drawfix: invalidation hooks on " + num + " PlayDataLoader method(s)");
		try
		{
			Type type2 = null;
			Type[] types = _defType.Assembly.GetTypes();
			foreach (Type type3 in types)
			{
				if (type3.Name == "DefDatabase`1" && type3.Namespace == "Verse")
				{
					type2 = type3;
					break;
				}
			}
			if (type2 != null)
			{
				_defDbGet = type2.MakeGenericType(_defType).GetMethod("GetNamedSilentFail", BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
			}
			Refl.Info("drawfix: sentinel " + ((_defDbGet == null) ? "unavailable" : "ready"));
		}
		catch (Exception ex2)
		{
			Refl.Warn("drawfix: sentinel setup failed: " + ex2.Message);
		}
	}

	internal static void Install()
	{
		//IL_0120: Unknown result type (might be due to invalid IL or missing references)
		//IL_0129: Unknown result type (might be due to invalid IL or missing references)
		//IL_0136: Expected Obj, but got Unknown
		if (_defType == null)
		{
			_defType = Refl.T("Verse.ThingDef");
		}
		Type type = Refl.T("Verse.Widgets");
		if (type == null)
		{
			Refl.Warn("drawfix: Verse.Widgets not found");
			return;
		}
		List<MethodInfo> list = new List<MethodInfo>();
		MethodInfo[] methods = type.GetMethods(BindingFlags.Static | BindingFlags.Public);
		foreach (MethodInfo methodInfo in methods)
		{
			if (!(methodInfo.Name != "ThingIcon"))
			{
				ParameterInfo[] parameters = methodInfo.GetParameters();
				if (parameters.Length >= 2 && !(parameters[0].ParameterType.Name != "Rect") && (parameters[1].ParameterType.Name == "ThingDef" || parameters[1].ParameterType.Name == "Thing"))
				{
					list.Add(methodInfo);
				}
			}
		}
		if (list.Count == 0)
		{
			Refl.Warn("drawfix: no ThingIcon(Rect, Thing|ThingDef, ...) overloads found");
			return;
		}
		try
		{
			MethodInfo method = typeof(IconFieldFix).GetMethod("Prefix", BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
			foreach (MethodInfo item in list)
			{
				new Harmony("sleepsheep.waylith.agenttouchfix.drawfix").Patch((MethodBase)item, new HarmonyMethod(method), (HarmonyMethod)null, (HarmonyMethod)null, (HarmonyMethod)null);
			}
			Refl.Info("drawfix: patched " + list.Count + " ThingIcon overload(s)");
			Refl.Info("drawfix: prefix on Verse.Widgets.ThingIcon (uiIcon repaired, icon material dropped)");
		}
		catch (Exception ex)
		{
			Refl.Warn("drawfix: patch failed: " + ex.Message);
		}
		InstallInvalidation();
	}
}
internal static class IconPath
{
	internal const string Plain = "plain";

	internal const string Material = "material";

	internal static bool UsePlain(string materialName, string mode)
	{
		if (mode != null && mode.Trim().ToLowerInvariant() == "material")
		{
			return false;
		}
		if (string.IsNullOrEmpty(materialName))
		{
			return false;
		}
		return materialName.StartsWith("CutoutComplexUI", StringComparison.Ordinal);
	}
}
internal static class MaskName
{
	internal const string Suffix = "_m";

	private static readonly string[] DirectionSuffixes = new string[4] { "_northm", "_eastm", "_southm", "_westm" };

	private static readonly string[] Extensions = new string[5] { ".png", ".jpg", ".jpeg", ".psd", ".dds" };

	internal static bool IsMask(string name)
	{
		string text = Strip(name);
		if (text == null)
		{
			return false;
		}
		if (text.Length <= "_m".Length)
		{
			return false;
		}
		if (!text.EndsWith("_m", StringComparison.Ordinal))
		{
			return false;
		}
		char c = text[text.Length - "_m".Length - 1];
		if (c != 'm')
		{
			return c != 'M';
		}
		return false;
	}

	private static string Strip(string name)
	{
		if (string.IsNullOrEmpty(name))
		{
			return null;
		}
		string text = name.Trim();
		if (text.Length == 0)
		{
			return null;
		}
		bool flag = true;
		while (flag)
		{
			flag = false;
			string[] extensions = Extensions;
			foreach (string text2 in extensions)
			{
				if (text.Length > text2.Length && text.EndsWith(text2, StringComparison.OrdinalIgnoreCase))
				{
					text = text.Substring(0, text.Length - text2.Length);
					flag = true;
					break;
				}
			}
		}
		return text;
	}

	internal static bool IsDirectionMask(string name)
	{
		string text = Strip(name);
		if (text == null)
		{
			return false;
		}
		string[] directionSuffixes = DirectionSuffixes;
		foreach (string text2 in directionSuffixes)
		{
			if (text.Length > text2.Length && text.EndsWith(text2, StringComparison.Ordinal))
			{
				return true;
			}
		}
		return false;
	}

	internal static bool IsVariantMask(string name)
	{
		if (!IsMask(name))
		{
			return IsDirectionMask(name);
		}
		return true;
	}

	internal static string VariantKey(string name)
	{
		string text = Strip(name);
		if (text == null)
		{
			return null;
		}
		if (IsMask(text))
		{
			return text.Substring(0, text.Length - "_m".Length);
		}
		if (IsDirectionMask(text))
		{
			return text.Substring(0, text.Length - 1);
		}
		return text;
	}
}
internal static class Refl
{
	internal const string P = "[AgentTouchFix] ";

	internal static readonly string LogPath = "/data/data/com.ports1de.waylith/files/game/agenttouchfix.log";

	private const long MaxLogBytes = 1048576L;

	private static readonly object _lock = new object();

	private static FileStream _fs;

	private static StreamWriter _w;

	private static long _written;

	private static int _errLogged;

	internal static void Info(string m)
	{
		Write("INFO", m);
	}

	internal static void Warn(string m)
	{
		Write("WARN", m);
	}

	internal static void ErrOnce(string m)
	{
		Write("ERROR", m);
		if (Interlocked.Exchange(ref _errLogged, 1) == 0)
		{
			try
			{
				Log.Error("[AgentTouchFix] " + m);
			}
			catch
			{
			}
		}
	}

	private static void Write(string level, string m)
	{
		try
		{
			lock (_lock)
			{
				if (_w == null)
				{
					Open();
				}
				if (_w != null)
				{
					string text = DateTime.Now.ToString("HH:mm:ss.fff") + " " + level + " " + m;
					_w.WriteLine(text);
					_w.Flush();
					_written += text.Length + 2;
					if (_written > 1048576)
					{
						Close();
					}
				}
			}
		}
		catch
		{
		}
	}

	private static void Open()
	{
		try
		{
			string directoryName = Path.GetDirectoryName(LogPath);
			if (!string.IsNullOrEmpty(directoryName))
			{
				Directory.CreateDirectory(directoryName);
			}
			_fs = new FileStream(LogPath, FileMode.Append, FileAccess.Write, FileShare.ReadWrite);
			_w = new StreamWriter(_fs, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false));
			_written = _fs.Length;
		}
		catch
		{
			_w = null;
		}
	}

	private static void Close()
	{
		try
		{
			_w?.Flush();
			_w?.Dispose();
		}
		catch
		{
		}
		_w = null;
		_fs = null;
		_written = 0L;
	}

	internal static Type T(string fullName)
	{
		try
		{
			Assembly[] assemblies = AppDomain.CurrentDomain.GetAssemblies();
			for (int i = 0; i < assemblies.Length; i++)
			{
				Type type = assemblies[i].GetType(fullName, throwOnError: false);
				if (type != null)
				{
					return type;
				}
			}
		}
		catch
		{
		}
		return null;
	}

	internal static MethodInfo M(Type t, string name, int argc = -1)
	{
		if (t == null)
		{
			return null;
		}
		MethodInfo[] methods = t.GetMethods(BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
		foreach (MethodInfo methodInfo in methods)
		{
			if (!(methodInfo.Name != name) && (argc < 0 || methodInfo.GetParameters().Length == argc))
			{
				return methodInfo;
			}
		}
		return null;
	}
}
internal static class TestSpawn
{
	private delegate string LineBuilder(string defName, int id, string graphicType, string texName, int width, int height, string uiIcon, bool same);

	private const string HarmonyId = "sleepsheep.waylith.agenttouchfix.testspawn";

	private const int LineCap = 20;

	private static bool _resolved;

	private static int _warned;

	private static bool _gateOpen;

	private static bool _done;

	private static bool _tickHooked;

	private static Type _tThing;

	private static Type _tDef;

	private static Type _tPawn;

	private static Type _tFaction;

	private static Type _tMap;

	private static Type _tThingMaker;

	private static Type _tGenSpawn;

	private static Type _tBaseContent;

	private static Type _tIntVec3;

	private static FieldInfo _fDef;

	private static FieldInfo _fId;

	private static FieldInfo _fFaction;

	private static FieldInfo _fGraphicInt;

	private static FieldInfo _fPawnEquipment;

	private static PropertyInfo _pId;

	private static PropertyInfo _pLabel;

	private static PropertyInfo _pLabelCap;

	private static PropertyInfo _pGraphic;

	private static PropertyInfo _pDefaultGraphic;

	private static PropertyInfo _pRotation;

	private static PropertyInfo _pPosition;

	private static PropertyInfo _pPositionHeld;

	private static PropertyInfo _pStuff;

	private static PropertyInfo _pHitPoints;

	private static PropertyInfo _pMaxHitPoints;

	private static PropertyInfo _pFaction;

	private static PropertyInfo _pPawnEquipment;

	private static FieldInfo _fDefName;

	private static FieldInfo _fDefLabel;

	private static FieldInfo _fUiIcon;

	private static PropertyInfo _pDefName;

	private static PropertyInfo _pDefLabel;

	private static PropertyInfo _pUiIcon;

	private static FieldInfo _fListerThings;

	private static FieldInfo _fAllThings;

	private static PropertyInfo _pListerThings;

	private static PropertyInfo _pAllThings;

	private static PropertyInfo _pPrimary;

	private static MethodInfo _mStandable;

	private static ConstructorInfo _cCell;

	private static readonly Dictionary<string, FieldInfo> _fields = new Dictionary<string, FieldInfo>();

	private static readonly Dictionary<string, PropertyInfo> _props = new Dictionary<string, PropertyInfo>();

	private static readonly Dictionary<string, MethodInfo> _matAt = new Dictionary<string, MethodInfo>();

	private static object _badTex;

	internal static void Install()
	{
		//IL_000a: Unknown result type (might be due to invalid IL or missing references)
		//IL_0010: Expected Obj, but got Unknown
		//IL_0047: Unknown result type (might be due to invalid IL or missing references)
		//IL_0053: Expected Obj, but got Unknown
		try
		{
			Resolve();
			Harmony val = new Harmony("sleepsheep.waylith.agenttouchfix.testspawn");
			MethodInfo methodInfo = LoadCallback();
			if (methodInfo == null)
			{
				Refl.Warn("testspawn: no load callback found, module inactive");
				return;
			}
			val.Patch((MethodBase)methodInfo, (HarmonyMethod)null, new HarmonyMethod(typeof(TestSpawn).GetMethod("OnLoadCallback", BindingFlags.Static | BindingFlags.NonPublic)), (HarmonyMethod)null, (HarmonyMethod)null);
			Refl.Info("testspawn: gated on " + methodInfo.DeclaringType?.Name + "." + methodInfo.Name);
			_tickHooked = PatchTick(val);
			Refl.Info("testspawn: tick hooks=" + (int)(_tickHooked ? 1 : 0) + (_tickHooked ? "" : " (snapshot runs inside the load callback)"));
		}
		catch (Exception ex)
		{
			WarnOnce("install: " + ex.Message);
		}
	}

	private static MethodInfo LoadCallback()
	{
		string[][] array = new string[3][]
		{
			new string[2] { "Verse.Root_Play", "LoadedGame" },
			new string[2] { "Verse.Game", "LoadGame" },
			new string[2] { "Verse.SavedGameLoaderNow", "LoadGameFromSaveFileNow" }
		};
		foreach (string[] array2 in array)
		{
			Type type = Refl.T(array2[0]);
			if (!(type == null))
			{
				MethodInfo methodInfo = Refl.M(type, array2[1]);
				if (methodInfo != null)
				{
					return methodInfo;
				}
			}
		}
		return null;
	}

	private static bool PatchTick(Harmony harmony)
	{
		//IL_005a: Unknown result type (might be due to invalid IL or missing references)
		//IL_0066: Expected Obj, but got Unknown
		MethodInfo methodInfo = ((_tMap == null) ? null : (Refl.M(_tMap, "MapUpdate", 0) ?? Refl.M(_tMap, "Update", 0)));
		if (methodInfo == null)
		{
			return false;
		}
		try
		{
			harmony.Patch((MethodBase)methodInfo, (HarmonyMethod)null, new HarmonyMethod(typeof(TestSpawn).GetMethod("TickWithMap", BindingFlags.Static | BindingFlags.NonPublic)), (HarmonyMethod)null, (HarmonyMethod)null);
			Refl.Info("testspawn: patched " + _tMap.Name + "." + methodInfo.Name);
			return true;
		}
		catch (Exception ex)
		{
			Refl.Warn("testspawn: " + methodInfo.Name + " not patched: " + ex.Message);
		}
		return false;
	}

	internal static void OnLoadCallback()
	{
		try
		{
			_gateOpen = true;
			_done = false;
			Refl.Info("testspawn: save loaded, snapshot armed");
			if (!_tickHooked)
			{
				TryRun(CurrentMap());
			}
		}
		catch (Exception ex)
		{
			WarnOnce("gate: " + ex.Message);
		}
	}

	private static void TickWithMap(object __instance)
	{
		try
		{
			TryRun(__instance);
		}
		catch (Exception ex)
		{
			WarnOnce("tick: " + ex.Message);
		}
	}

	private static void TryRun(object map)
	{
		if (_gateOpen && !_done && map != null)
		{
			_done = true;
			Run(map);
		}
	}

	private static object CurrentMap()
	{
		Type type = Refl.T("Verse.Find");
		return Read(null, (type == null) ? null : Prop(type, "CurrentMap"), null);
	}

	private static void Run(object map)
	{
		try
		{
			object obj = PlayerFaction();
			if (obj == null)
			{
				Refl.Warn("testspawn: Faction.OfPlayer not found");
				return;
			}
			int num = 0;
			int num2 = 0;
			int num3 = 0;
			foreach (object item in AllThings(map))
			{
				if (!IsPawn(item) || FactionOf(item) != obj)
				{
					continue;
				}
				num++;
				object obj2 = PrimaryOf(item);
				if (obj2 != null)
				{
					num2++;
					if (num3 >= 20)
					{
						Refl.Info(TestSpawnDecision.SkipLine("line cap reached cap=" + 20));
						break;
					}
					if (SpawnCopy(item, obj2, map))
					{
						num3++;
					}
				}
			}
			Refl.Info("testspawn: done pawns=" + num + " with-primary=" + num2 + " copies=" + num3);
		}
		catch (Exception ex)
		{
			WarnOnce("run: " + ex.Message);
		}
	}

	private static bool SpawnCopy(object pawn, object weapon, object map)
	{
		try
		{
			object obj = Read(_fDef, null, weapon);
			if (obj == null)
			{
				Refl.Info(TestSpawnDecision.SkipLine("no def"));
				return false;
			}
			object stuff = Read(null, _pStuff, weapon);
			object obj2 = MakeThing(obj, stuff);
			if (obj2 == null)
			{
				Refl.Info(TestSpawnDecision.SkipLine("MakeThing returned null"));
				return false;
			}
			CopyQuality(weapon, obj2);
			CopyDurability(weapon, obj2);
			string m = SnapshotLine(TestSpawnDecision.OriginLine, weapon);
			string m2 = SnapshotLine(TestSpawnDecision.SpawnLine, obj2);
			object obj3 = CellOf(weapon, pawn);
			if (obj3 == null)
			{
				Refl.Info(TestSpawnDecision.SkipLine("no position"));
				return false;
			}
			bool flag = Usable(obj3, map);
			object obj4 = (flag ? null : FindNeighbour(obj3, map));
			TestSpawnDecision.Placement placement = TestSpawnDecision.Choose(flag, obj4 != null);
			object cell = ((placement == TestSpawnDecision.Placement.Here) ? obj3 : obj4);
			if (placement == TestSpawnDecision.Placement.None)
			{
				Refl.Info(TestSpawnDecision.SkipLine("no placeable cell at " + CellText(obj3)));
				DestroyQuietly(obj2);
				return false;
			}
			try
			{
				if (!SpawnThing(obj2, cell, map))
				{
					throw new Exception("GenSpawn.Spawn not resolvable");
				}
			}
			catch (Exception ex)
			{
				Refl.Info(TestSpawnDecision.SkipLine("spawn failed: " + ex.GetType().Name + " " + ex.Message));
				DestroyQuietly(obj2);
				return false;
			}
			if (placement == TestSpawnDecision.Placement.Adjacent)
			{
				Refl.Info(TestSpawnDecision.FallbackLine(LabelOf(weapon), CellText(obj3), CellText(cell)));
			}
			Refl.Info(m);
			Refl.Info(m2);
			return true;
		}
		catch (Exception ex2)
		{
			Refl.Info(TestSpawnDecision.SkipLine(ex2.GetType().Name + " " + ex2.Message));
			return false;
		}
	}

	private static string SnapshotLine(LineBuilder build, object thing)
	{
		object def = Read(_fDef, null, thing);
		object obj = GraphicOf(thing);
		object obj2 = TextureOf(obj, thing);
		int width = 0;
		int height = 0;
		if (obj2 != null)
		{
			Type type = obj2.GetType();
			width = IntOf(Prop(type, "width"), null, obj2);
			height = IntOf(Prop(type, "height"), null, obj2);
		}
		string uiIcon = UiIconName(def, out var icon);
		bool same = TestSpawnDecision.Same(obj2 == null, icon == null, obj2 == icon);
		return build(StringOf(def, _fDefName, _pDefName), IntOf(_pId, _fId, thing), obj?.GetType().Name, NameOf(obj2), width, height, uiIcon, same);
	}

	private static void CopyQuality(object from, object to)
	{
		try
		{
			object obj = QualityCompOf(from);
			object obj2 = QualityCompOf(to);
			if (obj == null || obj2 == null)
			{
				return;
			}
			object obj3 = Read(null, Prop(obj.GetType(), "Quality"), obj);
			if (obj3 == null)
			{
				return;
			}
			PropertyInfo propertyInfo = Prop(obj2.GetType(), "Quality");
			if (propertyInfo != null && propertyInfo.CanWrite)
			{
				propertyInfo.SetValue(obj2, obj3, null);
				return;
			}
			Type type = obj2.GetType();
			while (type != null)
			{
				MethodInfo[] methods = type.GetMethods(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
				foreach (MethodInfo methodInfo in methods)
				{
					if (!(methodInfo.Name != "SetQuality"))
					{
						ParameterInfo[] parameters = methodInfo.GetParameters();
						if (parameters.Length != 0 && !(parameters[0].ParameterType != obj3.GetType()))
						{
							object[] array = Defaults(parameters);
							array[0] = obj3;
							Invoke(methodInfo, obj2, array);
							return;
						}
					}
				}
				type = type.BaseType;
			}
		}
		catch (Exception ex)
		{
			WarnOnce("quality copy: " + ex.Message);
		}
	}

	private static void CopyDurability(object from, object to)
	{
		try
		{
			int num = IntOf(_pHitPoints, null, from);
			if (num <= 0)
			{
				return;
			}
			int num2 = IntOf(_pMaxHitPoints, null, to);
			if (num2 > 0)
			{
				PropertyInfo propertyInfo = _pHitPoints ?? Prop(to.GetType(), "HitPoints");
				if (!(propertyInfo == null) && propertyInfo.CanWrite)
				{
					propertyInfo.SetValue(to, Math.Min(num, num2), null);
				}
			}
		}
		catch (Exception ex)
		{
			WarnOnce("durability copy: " + ex.Message);
		}
	}

	private static object PrimaryOf(object pawn)
	{
		object obj = Read(_fPawnEquipment, _pPawnEquipment, pawn);
		if (obj != null)
		{
			return Read(null, _pPrimary, obj);
		}
		return null;
	}

	private static object CellOf(object thing, object pawn)
	{
		return Read(null, _pPositionHeld, thing) ?? Read(null, _pPosition, thing) ?? Read(null, _pPositionHeld, pawn) ?? Read(null, _pPosition, pawn);
	}

	private static bool Usable(object cell, object map)
	{
		if (cell == null || map == null)
		{
			return false;
		}
		if (_mStandable == null)
		{
			return true;
		}
		try
		{
			object obj = Invoke(_mStandable, cell, new object[1] { map });
			bool flag = default;
			int num;
			if (obj is bool)
			{
				flag = (bool)obj;
				num = 1;
			}
			else
			{
				num = 0;
			}
			return (byte)((uint)num & (flag ? 1u : 0u)) != 0;
		}
		catch
		{
			return true;
		}
	}

	private static object FindNeighbour(object cell, object map)
	{
		if (_cCell == null || _tIntVec3 == null)
		{
			return null;
		}
		int num = IntOf(Prop(_tIntVec3, "x"), Field(_tIntVec3, "x"), cell);
		int num2 = IntOf(Prop(_tIntVec3, "z"), Field(_tIntVec3, "z"), cell);
		int[,] array = new int[8, 2]
		{
			{ 0, 1 },
			{ 1, 0 },
			{ 0, -1 },
			{ -1, 0 },
			{ 1, 1 },
			{ 1, -1 },
			{ -1, 1 },
			{ -1, -1 }
		};
		for (int i = 0; i < array.GetLength(0); i++)
		{
			object obj;
			try
			{
				obj = _cCell.Invoke(new object[3]
				{
					num + array[i, 0],
					0,
					num2 + array[i, 1]
				});
			}
			catch
			{
				continue;
			}
			if (Usable(obj, map))
			{
				return obj;
			}
		}
		return null;
	}

	private static string CellText(object cell)
	{
		if (cell == null || _tIntVec3 == null)
		{
			return "?";
		}
		return IntOf(Prop(_tIntVec3, "x"), Field(_tIntVec3, "x"), cell) + "," + IntOf(Prop(_tIntVec3, "z"), Field(_tIntVec3, "z"), cell);
	}

	private static object GraphicOf(object thing)
	{
		object obj = Read(null, _pGraphic, thing);
		if (obj != null)
		{
			return obj;
		}
		obj = Read(_fGraphicInt, null, thing);
		if (obj != null)
		{
			return obj;
		}
		return Read(null, _pDefaultGraphic, thing);
	}

	private static object TextureOf(object graphic, object thing)
	{
		if (graphic == null)
		{
			return null;
		}
		try
		{
			MethodInfo methodInfo = MatAtOf(graphic.GetType());
			if (methodInfo != null)
			{
				ParameterInfo[] parameters = methodInfo.GetParameters();
				object[] array = Defaults(parameters);
				object obj = Read(null, _pRotation, thing);
				if (obj != null && parameters.Length != 0 && parameters[0].ParameterType.IsInstanceOfType(obj))
				{
					array[0] = obj;
				}
				object obj2 = MainTextureOf(Invoke(methodInfo, graphic, array));
				if (obj2 != null)
				{
					return obj2;
				}
			}
		}
		catch (Exception ex)
		{
			WarnOnce("matAt: " + ex.Message);
		}
		try
		{
			Type type = graphic.GetType();
			object obj3 = MainTextureOf(Read(Field(type, "matSingle"), Prop(type, "MatSingle"), graphic));
			if (obj3 != null)
			{
				return obj3;
			}
		}
		catch (Exception ex2)
		{
			WarnOnce("matSingle: " + ex2.Message);
		}
		return null;
	}

	private static MethodInfo MatAtOf(Type graphicType)
	{
		if (graphicType == null)
		{
			return null;
		}
		string key = graphicType.FullName ?? graphicType.Name;
		if (_matAt.TryGetValue(key, out var value))
		{
			return value;
		}
		MethodInfo methodInfo = null;
		Type type = graphicType;
		while (type != null && methodInfo == null)
		{
			MethodInfo[] methods = type.GetMethods(BindingFlags.Instance | BindingFlags.Public);
			foreach (MethodInfo methodInfo2 in methods)
			{
				if (!(methodInfo2.Name != "MatAt"))
				{
					ParameterInfo[] parameters = methodInfo2.GetParameters();
					if (parameters.Length != 0 && !(parameters[0].ParameterType.Name != "Rot4"))
					{
						methodInfo = methodInfo2;
						break;
					}
				}
			}
			type = type.BaseType;
		}
		_matAt[key] = methodInfo;
		return methodInfo;
	}

	private static object MainTextureOf(object material)
	{
		if (material == null)
		{
			return null;
		}
		Type type = material.GetType();
		return Read(Field(type, "mainTexture"), Prop(type, "mainTexture"), material);
	}

	private static object QualityCompOf(object thing)
	{
		foreach (object item in Enumerate(Read(null, Prop(thing.GetType(), "AllComps"), thing)))
		{
			if (item != null && HasTypeNamed(item.GetType(), "CompQuality"))
			{
				return item;
			}
		}
		return null;
	}

	private static bool HasTypeNamed(Type t, string name)
	{
		Type type = t;
		while (type != null)
		{
			if (type.Name == name)
			{
				return true;
			}
			type = type.BaseType;
		}
		return false;
	}

	private static object MakeThing(object def, object stuff)
	{
		if (_tThingMaker == null)
		{
			return null;
		}
		MethodInfo[] methods = _tThingMaker.GetMethods(BindingFlags.Static | BindingFlags.Public);
		foreach (MethodInfo methodInfo in methods)
		{
			if (methodInfo.Name != "MakeThing")
			{
				continue;
			}
			ParameterInfo[] parameters = methodInfo.GetParameters();
			if (parameters.Length < 1 || !parameters[0].ParameterType.IsInstanceOfType(def))
			{
				continue;
			}
			try
			{
				object[] array = Defaults(parameters);
				array[0] = def;
				if (parameters.Length > 1)
				{
					array[1] = stuff;
				}
				return methodInfo.Invoke(null, array);
			}
			catch (Exception ex)
			{
				WarnOnce("MakeThing: " + ex.Message);
			}
		}
		return null;
	}

	private static bool SpawnThing(object thing, object cell, object map)
	{
		if (_tGenSpawn == null || cell == null || map == null)
		{
			return false;
		}
		MethodInfo methodInfo = null;
		MethodInfo[] methods = _tGenSpawn.GetMethods(BindingFlags.Static | BindingFlags.Public);
		foreach (MethodInfo methodInfo2 in methods)
		{
			if (!(methodInfo2.Name != "Spawn"))
			{
				ParameterInfo[] parameters = methodInfo2.GetParameters();
				if (parameters.Length >= 3 && parameters[0].ParameterType.IsInstanceOfType(thing) && !(parameters[1].ParameterType != cell.GetType()) && parameters[2].ParameterType.IsInstanceOfType(map) && (methodInfo == null || parameters.Length < methodInfo.GetParameters().Length))
				{
					methodInfo = methodInfo2;
				}
			}
		}
		if (methodInfo == null)
		{
			return false;
		}
		object[] array = Defaults(methodInfo.GetParameters());
		array[0] = thing;
		array[1] = cell;
		array[2] = map;
		Invoke(methodInfo, null, array);
		return true;
	}

	private static void DestroyQuietly(object thing)
	{
		try
		{
			MethodInfo methodInfo = SingleParam(thing.GetType(), "Destroy") ?? SingleParam(thing.GetType(), "DeSpawn");
			if (!(methodInfo == null))
			{
				Type parameterType = methodInfo.GetParameters()[0].ParameterType;
				Invoke(methodInfo, thing, new object[1] { parameterType.IsValueType ? Activator.CreateInstance(parameterType) : null });
			}
		}
		catch (Exception ex)
		{
			WarnOnce("destroy: " + ex.Message);
		}
	}

	private static MethodInfo SingleParam(Type t, string name)
	{
		Type type = t;
		while (type != null)
		{
			MethodInfo[] methods = type.GetMethods(BindingFlags.Instance | BindingFlags.Public);
			foreach (MethodInfo methodInfo in methods)
			{
				if (methodInfo.Name == name && methodInfo.GetParameters().Length == 1)
				{
					return methodInfo;
				}
			}
			type = type.BaseType;
		}
		return null;
	}

	private static object PlayerFaction()
	{
		if (_tFaction == null)
		{
			return null;
		}
		PropertyInfo propertyInfo = Prop(_tFaction, "OfPlayer");
		if (propertyInfo != null && propertyInfo.GetGetMethod(nonPublic: true) != null && propertyInfo.GetGetMethod(nonPublic: true).IsStatic)
		{
			return Read(null, propertyInfo, null);
		}
		return Read(Field(_tFaction, "OfPlayer"), propertyInfo, null);
	}

	private static IEnumerable<object> AllThings(object map)
	{
		object obj = Read(_fListerThings, _pListerThings, map);
		return Enumerate((obj == null) ? null : Read(_fAllThings, _pAllThings, obj));
	}

	private static IEnumerable<object> Enumerate(object collection)
	{
		if (collection == null || !(collection is IEnumerable enumerable))
		{
			yield break;
		}
		foreach (object item in enumerable)
		{
			yield return item;
		}
	}

	private static object FactionOf(object thing)
	{
		object obj = Read(null, _pFaction, thing);
		if (obj != null)
		{
			return obj;
		}
		return Read(_fFaction, null, thing);
	}

	private static bool IsPawn(object thing)
	{
		if (_tPawn != null && thing != null)
		{
			return _tPawn.IsInstanceOfType(thing);
		}
		return false;
	}

	private static string LabelOf(object thing)
	{
		object obj = Read(null, _pLabel, thing);
		if (obj == null)
		{
			obj = Read(null, _pLabelCap, thing);
		}
		if (obj == null)
		{
			obj = Read(_fDefLabel, _pDefLabel, Read(_fDef, null, thing));
		}
		return obj as string;
	}

	private static string UiIconName(object def, out object icon)
	{
		icon = null;
		if (def == null)
		{
			return "null";
		}
		icon = Read(_fUiIcon, _pUiIcon, def);
		if (icon == null)
		{
			return "null";
		}
		if (_badTex != null && icon == _badTex)
		{
			return "BadTex";
		}
		return NameOf(icon);
	}

	private static string NameOf(object texture)
	{
		if (texture == null)
		{
			return null;
		}
		Type type = texture.GetType();
		return (Read(Field(type, "name"), Prop(type, "name"), texture) as string) ?? type.Name;
	}

	private static string StringOf(object def, FieldInfo f, PropertyInfo p)
	{
		if (def == null)
		{
			return null;
		}
		return Read(f, p, def) as string;
	}

	private static int IntOf(PropertyInfo p, FieldInfo f, object o)
	{
		object obj = Read(f, p, o);
		if (obj is int)
		{
			return (int)obj;
		}
		try
		{
			if (obj != null)
			{
				return Convert.ToInt32(obj, CultureInfo.InvariantCulture);
			}
		}
		catch
		{
		}
		return 0;
	}

	private static object Read(FieldInfo f, PropertyInfo p, object o)
	{
		try
		{
			if (f != null)
			{
				return f.GetValue(o);
			}
			if (p != null && p.CanRead && p.GetIndexParameters().Length == 0)
			{
				return p.GetValue(o, null);
			}
		}
		catch
		{
		}
		return null;
	}

	private static object Invoke(MethodInfo m, object target, object[] args)
	{
		try
		{
			return m.Invoke(target, args);
		}
		catch (TargetInvocationException ex)
		{
			throw ex.InnerException ?? ex;
		}
	}

	private static object[] Defaults(ParameterInfo[] ps)
	{
		object[] array = new object[ps.Length];
		for (int i = 0; i < ps.Length; i++)
		{
			ParameterInfo parameterInfo = ps[i];
			try
			{
				if (parameterInfo.HasDefaultValue && parameterInfo.DefaultValue != null && parameterInfo.DefaultValue != DBNull.Value && parameterInfo.DefaultValue != Type.Missing)
				{
					array[i] = parameterInfo.DefaultValue;
					continue;
				}
			}
			catch
			{
			}
			array[i] = (parameterInfo.ParameterType.IsValueType ? Activator.CreateInstance(parameterInfo.ParameterType) : null);
		}
		return array;
	}

	private static FieldInfo Field(Type t, string name)
	{
		if (t == null)
		{
			return null;
		}
		string key = (t.FullName ?? t.Name) + "::" + name;
		if (_fields.TryGetValue(key, out var value))
		{
			return value;
		}
		FieldInfo fieldInfo = null;
		Type type = t;
		while (type != null && fieldInfo == null)
		{
			fieldInfo = type.GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
			type = type.BaseType;
		}
		_fields[key] = fieldInfo;
		return fieldInfo;
	}

	private static PropertyInfo Prop(Type t, string name)
	{
		if (t == null)
		{
			return null;
		}
		string key = (t.FullName ?? t.Name) + "::" + name;
		if (_props.TryGetValue(key, out var value))
		{
			return value;
		}
		PropertyInfo propertyInfo = null;
		Type type = t;
		while (type != null && propertyInfo == null)
		{
			PropertyInfo property = type.GetProperty(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
			if (property != null && property.GetIndexParameters().Length == 0)
			{
				propertyInfo = property;
			}
			type = type.BaseType;
		}
		_props[key] = propertyInfo;
		return propertyInfo;
	}

	private static void Resolve()
	{
		if (_resolved)
		{
			return;
		}
		_resolved = true;
		_tThing = Refl.T("Verse.Thing");
		_tDef = Refl.T("Verse.ThingDef");
		_tPawn = Refl.T("Verse.Pawn");
		_tFaction = Refl.T("Verse.Faction");
		_tMap = Refl.T("Verse.Map");
		_tThingMaker = Refl.T("Verse.ThingMaker");
		_tGenSpawn = Refl.T("Verse.GenSpawn");
		_tBaseContent = Refl.T("Verse.BaseContent");
		if (_tDef != null)
		{
			_fDefName = Field(_tDef, "defName");
			_pDefName = Prop(_tDef, "defName");
			_fDefLabel = Field(_tDef, "label");
			_pDefLabel = Prop(_tDef, "label");
			_fUiIcon = Field(_tDef, "uiIcon");
			_pUiIcon = Prop(_tDef, "uiIcon");
		}
		if (_tThing != null)
		{
			_fDef = Field(_tThing, "def");
			_fId = Field(_tThing, "thingIDNumber");
			_pId = Prop(_tThing, "thingIDNumber");
			_fFaction = Field(_tThing, "factionInt");
			_pFaction = Prop(_tThing, "Faction");
			_fGraphicInt = Field(_tThing, "graphicInt");
			_pGraphic = Prop(_tThing, "Graphic");
			_pDefaultGraphic = Prop(_tThing, "DefaultGraphic");
			_pLabel = Prop(_tThing, "Label");
			_pLabelCap = Prop(_tThing, "LabelCap");
			_pRotation = Prop(_tThing, "Rotation");
			_pPosition = Prop(_tThing, "Position");
			_pPositionHeld = Prop(_tThing, "PositionHeld");
			_pStuff = Prop(_tThing, "Stuff");
			_pHitPoints = Prop(_tThing, "HitPoints");
			_pMaxHitPoints = Prop(_tThing, "MaxHitPoints");
			_tIntVec3 = ((_pPosition == null) ? null : _pPosition.PropertyType);
		}
		if (_tPawn != null)
		{
			_fPawnEquipment = Field(_tPawn, "equipment");
			_pPawnEquipment = Prop(_tPawn, "equipment");
			Type type = ((_fPawnEquipment == null) ? Refl.T("Verse.Pawn_EquipmentTracker") : _fPawnEquipment.FieldType);
			if (type != null)
			{
				_pPrimary = Prop(type, "Primary");
			}
		}
		if (_tMap != null)
		{
			_fListerThings = Field(_tMap, "listerThings");
			_pListerThings = Prop(_tMap, "listerThings");
			Type type2;
			if (_fListerThings != null)
			{
				type2 = _fListerThings.FieldType;
			}
			else
			{
				type2 = ((_pListerThings != null) ? _pListerThings.PropertyType : null);
			}
			if (type2 != null)
			{
				_fAllThings = Field(type2, "AllThings");
				_pAllThings = Prop(type2, "AllThings");
			}
		}
		if (_tIntVec3 != null)
		{
			_cCell = _tIntVec3.GetConstructor(new Type[3]
			{
				typeof(int),
				typeof(int),
				typeof(int)
			});
			if (_tMap != null)
			{
				MethodInfo[] methods = _tIntVec3.GetMethods(BindingFlags.Instance | BindingFlags.Public);
				foreach (MethodInfo methodInfo in methods)
				{
					if (!(methodInfo.Name != "Standable"))
					{
						ParameterInfo[] parameters = methodInfo.GetParameters();
						if (parameters.Length == 1 && parameters[0].ParameterType.IsAssignableFrom(_tMap))
						{
							_mStandable = methodInfo;
							break;
						}
					}
				}
			}
		}
		if (_tBaseContent != null)
		{
			FieldInfo fieldInfo = _tBaseContent.GetField("BadTex", BindingFlags.Static | BindingFlags.Public) ?? _tBaseContent.GetField("BadTex", BindingFlags.Static | BindingFlags.NonPublic);
			if (fieldInfo != null)
			{
				_badTex = fieldInfo.GetValue(null);
			}
		}
		Refl.Info("testspawn: resolved thing=" + (_tThing != null) + " def=" + (_tDef != null) + " pawn=" + (_tPawn != null) + " map=" + (_tMap != null) + " maker=" + (_tThingMaker != null) + " genspawn=" + (_tGenSpawn != null) + " allthings=" + (_fAllThings != null || _pAllThings != null) + " standable=" + (_mStandable != null) + " cell=" + (_cCell != null) + " badTex=" + (_badTex != null));
	}

	private static void WarnOnce(string m)
	{
		if (Interlocked.Exchange(ref _warned, 1) == 0)
		{
			Refl.Warn("testspawn: " + m);
		}
	}
}
internal static class TestSpawnDecision
{
	internal enum Placement
	{
		None,
		Here,
		Adjacent
	}

	internal const int LineCap = 20;

	internal const int MaxCell = 200;

	internal static Placement Choose(bool cellUsable, bool neighbourUsable)
	{
		if (cellUsable)
		{
			return Placement.Here;
		}
		if (neighbourUsable)
		{
			return Placement.Adjacent;
		}
		return Placement.None;
	}

	internal static bool Same(bool texNull, bool iconNull, bool referenceEqual)
	{
		if (texNull | iconNull)
		{
			return false;
		}
		return referenceEqual;
	}

	internal static string OriginLine(string defName, int id, string graphicType, string texName, int width, int height, string uiIcon, bool same)
	{
		return Line("test: origin ", defName, id, graphicType, texName, width, height, uiIcon, same);
	}

	internal static string SpawnLine(string defName, int id, string graphicType, string texName, int width, int height, string uiIcon, bool same)
	{
		return Line("test: spawn  ", defName, id, graphicType, texName, width, height, uiIcon, same);
	}

	private static string Line(string prefix, string defName, int id, string graphicType, string texName, int width, int height, string uiIcon, bool same)
	{
		return prefix + "def=" + Cell(defName) + " id=" + Int(id) + " graphic=" + Cell(graphicType) + " tex=" + Cell(texName) + " size=" + Size(width, height) + " uiIcon=" + Cell(uiIcon) + " same=" + (same ? "true" : "false");
	}

	internal static string SkipLine(string reason)
	{
		return "test: skip " + Cell(reason);
	}

	internal static string FallbackLine(string label, string from, string to)
	{
		return "test: fallback " + Cell(label) + " from=" + Cell(from) + " to=" + Cell(to);
	}

	internal static string Cell(string value)
	{
		if (value == null || value.Length == 0)
		{
			return "null";
		}
		char[] array = null;
		for (int i = 0; i < value.Length; i++)
		{
			char c = value[i];
			if (c < ' ' || c == '\u007f')
			{
				if (array == null)
				{
					array = value.ToCharArray();
				}
				array[i] = ' ';
			}
		}
		string text = ((array == null) ? value : new string(array)).Trim();
		if (text.Length == 0)
		{
			return "null";
		}
		if (text.Length > 200)
		{
			text = text.Substring(0, 200) + "~";
		}
		return text;
	}

	internal static string Size(int width, int height)
	{
		if (width <= 0 || height <= 0)
		{
			return "null";
		}
		return Int(width) + "x" + Int(height);
	}

	private static string Int(int value)
	{
		return value.ToString(CultureInfo.InvariantCulture);
	}
}
internal static class TexStMath
{
	internal const float IdentX = 0f;

	internal const float IdentY = 0f;

	internal const float IdentZ = 1f;

	internal const float IdentW = 1f;

	internal static void EngineTransform(ref float x, ref float y, ref float z, ref float w, bool flipV, bool scaleFirst)
	{
		if (flipV)
		{
			y = 1f - y;
			w = 0f - w;
		}
		if (scaleFirst)
		{
			float num = z;
			float num2 = w;
			float num3 = x;
			float num4 = y;
			x = num;
			y = num2;
			z = num3;
			w = num4;
		}
	}

	internal static void PropertyForIdentity(out float x, out float y, out float z, out float w, bool flipV, bool scaleFirst)
	{
		x = 0f;
		y = 0f;
		z = 1f;
		w = 1f;
		if (scaleFirst)
		{
			float num = z;
			float num2 = w;
			float num3 = x;
			float num4 = y;
			x = num;
			y = num2;
			z = num3;
			w = num4;
		}
		if (flipV)
		{
			y = 1f - y;
			w = 0f - w;
		}
	}
}
internal static class UvFix
{
	private static int _grayIndex = -1;

	private static int _flipped;

	private static bool _logged;

	internal static void Init()
	{
		//IL_0127: Unknown result type (might be due to invalid IL or missing references)
		//IL_012f: Unknown result type (might be due to invalid IL or missing references)
		//IL_013c: Expected Obj, but got Unknown
		try
		{
			Type type = FindType("Verse.Widgets");
			if (type == null)
			{
				Refl.Warn("grayfix: Verse.Widgets not found");
				return;
			}
			MethodInfo method = typeof(UvFix).GetMethod("Prefix", BindingFlags.Static | BindingFlags.NonPublic);
			if (method == null)
			{
				Refl.Warn("grayfix: prefix missing");
				return;
			}
			int num = 0;
			MethodInfo[] methods = type.GetMethods(BindingFlags.Static | BindingFlags.Public);
			bool flag = default;
			foreach (MethodInfo methodInfo in methods)
			{
				if (methodInfo.Name != "ThingIcon")
				{
					continue;
				}
				ParameterInfo[] parameters = methodInfo.GetParameters();
				if (parameters.Length != 7 || parameters[0].ParameterType.Name != "Rect" || parameters[1].ParameterType.Name != "Thing" || parameters[6].ParameterType != typeof(bool))
				{
					continue;
				}
				int num3;
				if (parameters[6].HasDefaultValue)
				{
					object defaultValue = parameters[6].DefaultValue;
					int num2;
					if (defaultValue is bool)
					{
						flag = (bool)defaultValue;
						num2 = 1;
					}
					else
					{
						num2 = 0;
					}
					num3 = ((num2 == 0) ? 1 : 0);
				}
				else
				{
					num3 = 1;
				}
				if (((uint)num3 | (flag ? 1u : 0u)) == 0)
				{
					_grayIndex = 6;
					new Harmony("sleepsheep.waylith.agenttouchfix.grayfix").Patch((MethodBase)methodInfo, new HarmonyMethod(method), (HarmonyMethod)null, (HarmonyMethod)null, (HarmonyMethod)null);
					num++;
				}
			}
			Refl.Info("grayfix: patched " + num + " ThingIcon(Rect,Thing,...) overload(s), grayscale at #" + _grayIndex);
			if (num == 0)
			{
				Refl.Warn("grayfix: no matching overload - nothing patched");
			}
		}
		catch (Exception ex)
		{
			Refl.Warn("grayfix: install threw " + ex.GetType().Name + ": " + ex.Message);
		}
	}

	private static bool Prefix(object[] __args)
	{
		try
		{
			if (_grayIndex < 0 || __args == null || __args.Length <= _grayIndex)
			{
				return true;
			}
			object obj = __args[_grayIndex];
			if (!(obj is bool) || !(bool)obj)
			{
				return true;
			}
			__args[_grayIndex] = false;
			_flipped++;
			if (!_logged)
			{
				_logged = true;
				Refl.Info("grayfix: first grayscale flip (icon " + _flipped + ")");
			}
		}
		catch (Exception ex)
		{
			if (!_logged)
			{
				_logged = true;
				Refl.Warn("grayfix: prefix threw " + ex.GetType().Name + ": " + ex.Message);
			}
		}
		return true;
	}

	private static Type FindType(string name)
	{
		Type type = Type.GetType(name);
		if (type != null)
		{
			return type;
		}
		Assembly[] assemblies = AppDomain.CurrentDomain.GetAssemblies();
		foreach (Assembly assembly in assemblies)
		{
			try
			{
				type = assembly.GetType(name);
				if (type != null)
				{
					return type;
				}
			}
			catch
			{
			}
		}
		return null;
	}
}
