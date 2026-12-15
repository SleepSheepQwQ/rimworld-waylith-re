using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using RimWorld.IO;
using UnityEngine;
using UnityStubs;

namespace Verse;

public static class ModContentLoader<T> where T : class
{
	public static string[] AcceptableExtensionsAudio = new string[7] { ".wav", ".mp3", ".ogg", ".xm", ".it", ".mod", ".s3m" };

	public static string[] AcceptableExtensionsTexture = new string[5] { ".png", ".jpg", ".jpeg", ".psd", ".dds" };

	public static string[] AcceptableExtensionsString = new string[1] { ".txt" };

	public static readonly ConcurrentDictionary<ModContentPack, Dictionary<string, FileInfo>> prefetchScans = new ConcurrentDictionary<ModContentPack, Dictionary<string, FileInfo>>();

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static bool IsAcceptableExtension(string extension)
	{
		string[] array;
		if (typeof(T) == typeof(AudioClip))
		{
			array = AcceptableExtensionsAudio;
		}
		else if (typeof(T) == typeof(Texture2D))
		{
			array = AcceptableExtensionsTexture;
		}
		else
		{
			if (!(typeof(T) == typeof(string)))
			{
				Log.Error("Unknown content type " + typeof(T));
				return false;
			}
			array = AcceptableExtensionsString;
		}
		string[] array2 = array;
		foreach (string text in array2)
		{
			if (extension.ToLower() == text)
			{
				return true;
			}
		}
		return false;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static IEnumerable<Pair<string, LoadedContentItem<T>>> LoadAllForMod(ModContentPack mod)
	{
		DeepProfiler.Start("Loading assets of type " + typeof(T)?.ToString() + " for mod " + mod);
		if (!prefetchScans.TryRemove(mod, out var value))
		{
			value = ModContentPack.GetAllFilesForMod(mod, GenFilePaths.ContentPath<T>(), IsAcceptableExtension);
		}
		HashSet<string> ddsFiles = (from k in value.Keys
			select k.ToLowerInvariant() into k
			where k.EndsWith(".dds")
			select k).ToHashSet();
		foreach (var (text2, fileInfo2) in value)
		{
			if (!ShadowedByDds(text2, ddsFiles))
			{
				LoadedContentItem<T> loadedContentItem = LoadItem((FilesystemFile)fileInfo2);
				if (loadedContentItem != null)
				{
					yield return new Pair<string, LoadedContentItem<T>>(text2, loadedContentItem);
				}
			}
		}
		DeepProfiler.End();
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static bool ShadowedByDds(string filename, HashSet<string> ddsFiles)
	{
		if (typeof(T) == typeof(Texture2D) && filename.Length > 4)
		{
			if (!filename.Substring(filename.Length - 4).Equals(".dds", StringComparison.OrdinalIgnoreCase))
			{
				string text = filename.ToLowerInvariant();
				return ddsFiles.Contains(text.Substring(0, text.Length - 4) + ".dds");
			}
		}
		return false;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static List<string> PrefetchPaths(ModContentPack mod)
	{
		Dictionary<string, FileInfo> allFilesForMod = ModContentPack.GetAllFilesForMod(mod, GenFilePaths.ContentPath<T>(), IsAcceptableExtension);
		prefetchScans[mod] = allFilesForMod;
		HashSet<string> ddsFiles = (from k in allFilesForMod.Keys
			select k.ToLowerInvariant() into k
			where k.EndsWith(".dds")
			select k).ToHashSet();
		List<string> list = new List<string>(allFilesForMod.Count);
		foreach (var (filename, fileInfo2) in allFilesForMod)
		{
			if (!ShadowedByDds(filename, ddsFiles))
			{
				list.Add(fileInfo2.FullName);
			}
		}
		return list;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static LoadedContentItem<T> LoadItem(VirtualFile file)
	{
		try
		{
			if (typeof(T) == typeof(string))
			{
				return new LoadedContentItem<T>(file, (T)(object)file.ReadAllText());
			}
			if (typeof(T) == typeof(Texture2D))
			{
				return new LoadedContentItem<T>(file, (T)(object)LoadTexture(file));
			}
			if (typeof(T) == typeof(AudioClip))
			{
				T val = (T)(object)AudioClip.LoadFromFile(file.FullPath);
				UnityEngine.Object obj = val as UnityEngine.Object;
				if (obj != null)
				{
					obj.name = Path.GetFileNameWithoutExtension(file.Name);
				}
				return new LoadedContentItem<T>(file, val);
			}
		}
		catch (Exception value)
		{
			Log.Error($"Exception loading {typeof(T)} from file.\nabsFilePath: {file.FullPath}\nException: {value}");
		}
		if (typeof(T) == typeof(Texture2D))
		{
			return (LoadedContentItem<T>)(object)new LoadedContentItem<Texture2D>(file, BaseContent.BadTex);
		}
		return null;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static Texture2D LoadTexture(VirtualFile file)
	{
		if ((file is FilesystemFile filesystemFile) ? (!ContentPacks.FileExists(filesystemFile.FullPath)) : (!file.Exists))
		{
			return null;
		}
		if (file.Name.EndsWith(".dds", StringComparison.OrdinalIgnoreCase))
		{
			return ModDdsLoader.TryLoadDds(file);
		}
		Texture2D texture2D = LoadTextureViaImageConversion(file);
		texture2D.name = Path.GetFileNameWithoutExtension(file.Name);
		return texture2D;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static Texture2D LoadTextureViaImageConversion(VirtualFile file)
	{
		Texture2D texture2D;
		if (file is FilesystemFile filesystemFile)
		{
			texture2D = Texture2D.LoadFromFile(filesystemFile.FullPath);
		}
		else
		{
			texture2D = new Texture2D(2, 2, TextureFormat.Alpha8, mipChain: true);
			texture2D.LoadImage(file.ReadAllBytes());
		}
		if ((texture2D.width < 4 || texture2D.height < 4 || !Mathf.IsPowerOfTwo(texture2D.width) || !Mathf.IsPowerOfTwo(texture2D.height)) && Prefs.TextureCompression)
		{
			int num = StaticTextureAtlas.CalculateMaxMipmapsForDxtSupport(texture2D);
			if (Prefs.LogVerbose)
			{
				Log.Warning($"Texture {file.Name} is being reloaded with reduced mipmap count (clamped to {num}) due to non-power-of-two dimensions: ({texture2D.width}x{texture2D.height}). This will be slower to load, and will look worse when zoomed out. Consider using a power-of-two texture size instead.");
			}
			if (!UnityData.ComputeShadersSupported && !(file is FilesystemFile))
			{
				Texture2D texture2D2 = new Texture2D(texture2D.width, texture2D.height, TextureFormat.Alpha8, num, linear: false);
				UnityEngine.Object.DestroyImmediate(texture2D);
				texture2D = texture2D2;
				texture2D.LoadImage(file.ReadAllBytes());
			}
		}
		bool flag = true;
		if (Prefs.TextureCompression & flag)
		{
			if (!UnityData.ComputeShadersSupported)
			{
				texture2D.Compress(_: true);
				texture2D.filterMode = FilterMode.Trilinear;
				texture2D.anisoLevel = 2;
				texture2D.Apply(updateMipmaps: true, makeNoLongerReadable: true);
			}
			else
			{
				texture2D.filterMode = FilterMode.Trilinear;
				texture2D.anisoLevel = 2;
				texture2D.Apply(updateMipmaps: true, makeNoLongerReadable: true);
				texture2D = StaticTextureAtlas.FastCompressDXT(texture2D, deleteOriginal: true);
			}
		}
		else
		{
			texture2D.filterMode = FilterMode.Trilinear;
			texture2D.anisoLevel = 2;
			texture2D.Apply(updateMipmaps: true, makeNoLongerReadable: true);
		}
		return texture2D;
	}
}
