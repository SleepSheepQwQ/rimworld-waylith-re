using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using UnityEngine;

namespace Verse;

public static class ContentFinder<T> where T : class
{
	public static readonly Dictionary<string, T> bundleAssetCache = new Dictionary<string, T>();

	public static int bundleAssetCacheStamp = -1;

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static T Get(string itemPath, bool reportFailure = true)
	{
		if (!UnityData.IsInMainThread)
		{
			Log.Error("Tried to get a resource \"" + itemPath + "\" from a different thread. All resources must be loaded in the main thread.");
			return null;
		}
		T val = null;
		if (typeof(T) != typeof(Shader) && ModContentHolder<T>.anyReloaded)
		{
			List<ModContentPack> runningModsListForReading = LoadedModManager.RunningModsListForReading;
			for (int num = runningModsListForReading.Count - 1; num >= 0; num--)
			{
				ModContentHolder<T> contentHolder = runningModsListForReading[num].GetContentHolder<T>();
				if (contentHolder.contentList.Count != 0)
				{
					val = contentHolder.Get(itemPath);
					if (val != null)
					{
						return val;
					}
				}
			}
		}
		if (typeof(T) == typeof(Texture2D))
		{
			val = (T)(object)Resources.Load<Texture2D>(GenFilePaths.ContentPath<Texture2D>() + itemPath);
		}
		if (typeof(T) == typeof(AudioClip))
		{
			val = (T)(object)Resources.Load<AudioClip>(GenFilePaths.ContentPath<AudioClip>() + itemPath);
		}
		if (val != null)
		{
			return val;
		}
		if (typeof(T) == typeof(Texture2D) || typeof(T) == typeof(AudioClip) || typeof(T) == typeof(Shader))
		{
			T val2 = TryFindAssetInModBundles(itemPath);
			if (val2 != null)
			{
				return val2;
			}
		}
		if (reportFailure)
		{
			string value = ((ContentFinderRequester.requester != null) ? (" for def '" + ContentFinderRequester.requester.defName + "'") : "");
			Log.Error($"Could not load {typeof(T).Name} at '{itemPath}'{value} in any active mod or in base resources.");
		}
		return null;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static T TryFindAssetInModBundles(string itemPath)
	{
		if (!UnityData.IsInMainThread)
		{
			return TryFindAssetInModBundlesUncached(itemPath);
		}
		int num = LoadedAssetBundlesStamp();
		if (num != bundleAssetCacheStamp)
		{
			bundleAssetCache.Clear();
			bundleAssetCacheStamp = num;
		}
		if (bundleAssetCache.TryGetValue(itemPath, out var value) && (value == null || (value is UnityEngine.Object obj && obj != null)))
		{
			return value;
		}
		T val = TryFindAssetInModBundlesUncached(itemPath);
		bundleAssetCache[itemPath] = val;
		return val;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static int LoadedAssetBundlesStamp()
	{
		List<ModContentPack> runningModsListForReading = LoadedModManager.RunningModsListForReading;
		int num = runningModsListForReading.Count;
		for (int i = 0; i < runningModsListForReading.Count; i++)
		{
			num = num * 31 + runningModsListForReading[i].assetBundles.loadedAssetBundles.Count;
		}
		return num;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static T TryFindAssetInModBundlesUncached(string itemPath)
	{
		string[] array;
		if (typeof(T) == typeof(Texture2D))
		{
			array = ModAssetBundlesHandler.TextureExtensions;
		}
		else if (typeof(T) == typeof(AudioClip))
		{
			array = ModAssetBundlesHandler.AudioClipExtensions;
		}
		else
		{
			if (!(typeof(T) == typeof(Shader)))
			{
				throw new NotSupportedException($"Unsupported type {typeof(T)} for asset bundle loading. Did you forget to add a new type?");
			}
			array = ModAssetBundlesHandler.ShaderExtensions;
		}
		List<ModContentPack> runningModsListForReading = LoadedModManager.RunningModsListForReading;
		string path = Path.Combine("Assets", "Data");
		for (int num = runningModsListForReading.Count - 1; num >= 0; num--)
		{
			string path2 = Path.Combine(path, runningModsListForReading[num].FolderName);
			string path3 = Path.Combine(path, runningModsListForReading[num].PackageIdPlayerFacing);
			bool flag = !runningModsListForReading[num].IsOfficialMod;
			foreach (AssetBundle loadedAssetBundle in runningModsListForReading[num].assetBundles.loadedAssetBundles)
			{
				string text = Path.Combine(Path.Combine(path2, GenFilePaths.ContentPath<T>()), itemPath);
				string text2 = Path.Combine(Path.Combine(path3, GenFilePaths.ContentPath<T>()), itemPath);
				string[] array2 = array;
				foreach (string text3 in array2)
				{
					if (loadedAssetBundle.LoadAsset(text + text3, typeof(T)) is T result)
					{
						return result;
					}
					if (flag && loadedAssetBundle.LoadAsset(text2 + text3, typeof(T)) is T result2)
					{
						return result2;
					}
				}
			}
		}
		return null;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public static IEnumerable<T> GetAllInFolder(string folderPath)
	{
		if (!UnityData.IsInMainThread)
		{
			Log.Error("Tried to get all resources in a folder \"" + folderPath + "\" from a different thread. All resources must be loaded in the main thread.");
			yield break;
		}
		foreach (ModContentPack item in LoadedModManager.RunningModsListForReading)
		{
			foreach (T item2 in item.GetContentHolder<T>().GetAllUnderPath(folderPath))
			{
				yield return item2;
			}
		}
		T[] array = null;
		if (typeof(T) == typeof(Texture2D))
		{
			array = (T[])(object)Resources.LoadAll<Texture2D>(GenFilePaths.ContentPath<Texture2D>() + folderPath);
		}
		if (typeof(T) == typeof(AudioClip))
		{
			array = (T[])(object)Resources.LoadAll<AudioClip>(GenFilePaths.ContentPath<AudioClip>() + folderPath);
		}
		if (array != null)
		{
			T[] array2 = array;
			for (int i = 0; i < array2.Length; i++)
			{
				yield return array2[i];
			}
		}
		List<ModContentPack> mods = LoadedModManager.RunningModsListForReading;
		string modsDir = Path.Combine("Assets", "Data");
		if (!(typeof(T) == typeof(Texture2D)) && !(typeof(T) == typeof(AudioClip)))
		{
			yield break;
		}
		for (int i = mods.Count - 1; i >= 0; i--)
		{
			string dirForBundleWithFolderName = Path.Combine(modsDir, mods[i].FolderName);
			string dirForBundleWithPackageId = Path.Combine(modsDir, mods[i].PackageIdPlayerFacing);
			bool canLoadViaPackageId = !mods[i].IsOfficialMod;
			string[] validExtensions;
			if (typeof(T) == typeof(Texture2D))
			{
				validExtensions = ModAssetBundlesHandler.TextureExtensions;
			}
			else
			{
				if (!(typeof(T) == typeof(AudioClip)))
				{
					throw new NotSupportedException($"Unsupported type {typeof(T)} for asset bundle loading. Did you forget to add a new type?");
				}
				validExtensions = ModAssetBundlesHandler.AudioClipExtensions;
			}
			for (int j = 0; j < mods[i].assetBundles.loadedAssetBundles.Count; j++)
			{
				AssetBundle assetBundle = mods[i].assetBundles.loadedAssetBundles[j];
				string text = Path.Combine(Path.Combine(dirForBundleWithFolderName, GenFilePaths.ContentPath<T>()).Replace('\\', '/'), folderPath).ToLower();
				string pathWithoutExtWithPackageId = Path.Combine(Path.Combine(dirForBundleWithPackageId, GenFilePaths.ContentPath<T>()).Replace('\\', '/'), folderPath).ToLower();
				string text2 = text;
				if (text2[text2.Length - 1] != '/')
				{
					text += "/";
				}
				string text3 = pathWithoutExtWithPackageId;
				if (text3[text3.Length - 1] != '/')
				{
					pathWithoutExtWithPackageId += "/";
				}
				IEnumerable<string> byPrefix = mods[i].AllAssetNamesInBundleTrie(j).GetByPrefix(text);
				foreach (string item3 in byPrefix)
				{
					if (Enumerable.Contains(validExtensions, Path.GetExtension(item3)))
					{
						yield return (T)(object)assetBundle.LoadAsset(item3, typeof(T));
					}
				}
				if (!canLoadViaPackageId)
				{
					continue;
				}
				IEnumerable<string> byPrefix2 = mods[i].AllAssetNamesInBundleTrie(j).GetByPrefix(pathWithoutExtWithPackageId);
				foreach (string item4 in byPrefix2)
				{
					if (Enumerable.Contains(validExtensions, Path.GetExtension(item4)))
					{
						yield return (T)(object)assetBundle.LoadAsset(item4, typeof(T));
					}
				}
			}
		}
	}
}
