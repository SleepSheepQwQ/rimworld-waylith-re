using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.IO;
using System.Linq;

namespace Waylith.Utils;

public static class ResourceFiles
{
	private sealed class DirectoryListing
	{
		public static readonly DirectoryListing Unlistable = new DirectoryListing();

		public readonly HashSet<string> ExactFiles = new HashSet<string>(StringComparer.Ordinal);

		public readonly HashSet<string> ExactDirectories = new HashSet<string>(StringComparer.Ordinal);

		public readonly Dictionary<string, string> FilesByName = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);

		public readonly Dictionary<string, string> DirectoriesByName = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);

		public readonly List<string> Files = new List<string>();

		public readonly List<string> Directories = new List<string>();

		public readonly HashSet<string> DiskDirectories = new HashSet<string>(StringComparer.Ordinal);

		public void AddFile(string name, string path)
		{
			if (ExactFiles.Add(name))
			{
				FilesByName.TryAdd(name, path);
				Files.Add(path);
			}
		}

		public void AddDirectory(string name, string path)
		{
			if (ExactDirectories.Add(name))
			{
				DirectoriesByName.TryAdd(name, path);
				Directories.Add(path);
			}
		}
	}

	private sealed class VirtualRoot
	{
		public required string Root { get; init; }

		public required Dictionary<string, (HashSet<string> Files, HashSet<string> Directories)> Entries { get; init; }
	}

	private static readonly ConcurrentDictionary<string, DirectoryListing?> Listings = new ConcurrentDictionary<string, DirectoryListing>(StringComparer.Ordinal);

	private static readonly StringComparison VirtualPathComparison = StringComparison.OrdinalIgnoreCase;

	private static volatile VirtualRoot[] VirtualRoots = Array.Empty<VirtualRoot>();

	private static readonly Lazy<bool> DiskIgnoresCase = new Lazy<bool>(() =>
	{
		string text = Path.TrimEndingDirectorySeparator(AppContext.BaseDirectory);
		return Directory.Exists(text.ToUpperInvariant()) && Directory.Exists(text.ToLowerInvariant());
	});

	private static readonly ConcurrentDictionary<string, string?> ResolvedDirectories = new ConcurrentDictionary<string, string>(StringComparer.Ordinal);

	public static string NormalizePath(string? path)
	{
		return (path ?? string.Empty).Replace('\\', '/').TrimStart('/');
	}

	public static void SetVirtualFiles(string root, IEnumerable<string> fullPaths)
	{
		VirtualRoots = Array.Empty<VirtualRoot>();
		AddVirtualFiles(root, fullPaths);
	}

	public static void AddVirtualFiles(string root, IEnumerable<string> fullPaths)
	{
		root = Normalize(root);
		Dictionary<string, (HashSet<string>, HashSet<string>)> dictionary = new Dictionary<string, (HashSet<string>, HashSet<string>)>(StringComparer.FromComparison(VirtualPathComparison));
		foreach (string fullPath in fullPaths)
		{
			string path = Normalize(fullPath);
			bool flag = true;
			while (true)
			{
				string directoryName = Path.GetDirectoryName(path);
				if (directoryName == null || directoryName.Length <= 0 || (!string.Equals(directoryName, root, VirtualPathComparison) && !directoryName.StartsWith(root + Path.DirectorySeparatorChar, VirtualPathComparison)))
				{
					break;
				}
				if (!dictionary.TryGetValue(directoryName, out var value))
				{
					value = (dictionary[directoryName] = (new HashSet<string>(StringComparer.Ordinal), new HashSet<string>(StringComparer.Ordinal)));
				}
				HashSet<string> hashSet;
				if (flag)
				{
					(hashSet, _) = value;
				}
				else
				{
					hashSet = value.Item2;
				}
				if (!hashSet.Add(Path.GetFileName(path)) && !flag)
				{
					break;
				}
				path = directoryName;
				flag = false;
			}
		}
		if (dictionary.Count > 0)
		{
			string directoryName2 = Path.GetDirectoryName(root);
			if (directoryName2 != null && directoryName2.Length > 0)
			{
				if (!dictionary.TryGetValue(directoryName2, out var value2))
				{
					value2 = (dictionary[directoryName2] = (new HashSet<string>(StringComparer.Ordinal), new HashSet<string>(StringComparer.Ordinal)));
				}
				value2.Item2.Add(Path.GetFileName(root));
			}
		}
		List<VirtualRoot> list = new List<VirtualRoot>();
		list.AddRange(VirtualRoots.Where((VirtualRoot r) => !string.Equals(r.Root, root, VirtualPathComparison)));
		list.Add(new VirtualRoot
		{
			Root = root,
			Entries = dictionary
		});
		VirtualRoots = list.ToArray();
		Listings.Clear();
		ResolvedDirectories.Clear();
	}

	public static void RemoveVirtualFiles(string root)
	{
		root = Normalize(root);
		VirtualRoots = VirtualRoots.Where((VirtualRoot r) => !string.Equals(r.Root, root, VirtualPathComparison)).ToArray();
		Listings.Clear();
		ResolvedDirectories.Clear();
	}

	private static (HashSet<string> Files, HashSet<string> Directories)? VirtualEntriesOf(string directory)
	{
		HashSet<string> hashSet = null;
		HashSet<string> hashSet2 = null;
		bool flag = false;
		VirtualRoot[] virtualRoots = VirtualRoots;
		for (int i = 0; i < virtualRoots.Length; i++)
		{
			if (!virtualRoots[i].Entries.TryGetValue(directory, out (HashSet<string>, HashSet<string>) value))
			{
				continue;
			}
			if (hashSet == null || hashSet2 == null)
			{
				(hashSet, hashSet2) = value;
				continue;
			}
			if (!flag)
			{
				hashSet = new HashSet<string>(hashSet, StringComparer.Ordinal);
				hashSet2 = new HashSet<string>(hashSet2, StringComparer.Ordinal);
				flag = true;
			}
			hashSet.UnionWith(value.Item1);
			hashSet2.UnionWith(value.Item2);
		}
		if (hashSet != null && hashSet2 != null)
		{
			return (hashSet, hashSet2);
		}
		return null;
	}

	public static bool FileExists(string path)
	{
		return ExistsAsTheDiskDoes(Normalize(path), expectFile: true);
	}

	public static bool DirectoryExists(string path)
	{
		return ExistsAsTheDiskDoes(Normalize(path), expectFile: false);
	}

	public static void ForgetListings()
	{
		Listings.Clear();
		ResolvedDirectories.Clear();
	}

	public static IEnumerable<string> EnumerateFiles(string directory, bool recursive)
	{
		DirectoryListing listing = GetListing(Normalize(directory));
		if (listing == null)
		{
			yield break;
		}
		foreach (string file in listing.Files)
		{
			yield return file;
		}
		if (!recursive)
		{
			yield break;
		}
		foreach (string directory2 in listing.Directories)
		{
			foreach (string item in EnumerateFiles(directory2, recursive: true))
			{
				yield return item;
			}
		}
	}

	private static string Normalize(string path)
	{
		return Path.TrimEndingDirectorySeparator(Path.GetFullPath(path));
	}

	private static DirectoryListing? GetListing(string directory)
	{
		return Listings.GetOrAdd(directory, (string d) =>
		{
			(HashSet<string>, HashSet<string>)? tuple = VirtualEntriesOf(Normalize(d));
			bool flag = IsOnDisk(d);
			if (!flag && !tuple.HasValue)
			{
				return (DirectoryListing?)null;
			}
			DirectoryListing directoryListing = new DirectoryListing();
			try
			{
				if (flag)
				{
					foreach (string item in Directory.EnumerateFiles(d))
					{
						directoryListing.AddFile(Path.GetFileName(item), item);
					}
					foreach (string item2 in Directory.EnumerateDirectories(d))
					{
						directoryListing.AddDirectory(Path.GetFileName(item2), item2);
						directoryListing.DiskDirectories.Add(Path.GetFileName(item2));
					}
				}
			}
			catch
			{
				return DirectoryListing.Unlistable;
			}
			if (tuple.HasValue)
			{
				(HashSet<string>, HashSet<string>) valueOrDefault = tuple.GetValueOrDefault();
				foreach (string item3 in valueOrDefault.Item1.Order(StringComparer.Ordinal))
				{
					directoryListing.AddFile(item3, Path.Combine(d, item3));
				}
				foreach (string item4 in valueOrDefault.Item2.Order(StringComparer.Ordinal))
				{
					directoryListing.AddDirectory(item4, Path.Combine(d, item4));
				}
			}
			return directoryListing;
		});
	}

	private static bool IsOnDisk(string directory)
	{
		string directoryName = Path.GetDirectoryName(directory);
		if (string.IsNullOrEmpty(directoryName))
		{
			return Directory.Exists(directory);
		}
		DirectoryListing listing = GetListing(directoryName);
		if (listing == DirectoryListing.Unlistable)
		{
			return Directory.Exists(directory);
		}
		if (listing == null)
		{
			return false;
		}
		string fileName = Path.GetFileName(directory);
		if (!listing.DiskDirectories.Contains(fileName))
		{
			return IsCaseOnlyMissOnDisk(listing, directory, expectFile: false);
		}
		return true;
	}

	private static bool IsCaseOnlyMissOnDisk(DirectoryListing listing, string fullPath, bool expectFile)
	{
		string fileName = Path.GetFileName(fullPath);
		if (expectFile)
		{
			if (listing.FilesByName.ContainsKey(fileName))
			{
				return File.Exists(fullPath);
			}
			return false;
		}
		if (listing.DirectoriesByName.ContainsKey(fileName))
		{
			return Directory.Exists(fullPath);
		}
		return false;
	}

	private static bool ExistsAsTheDiskDoes(string fullPath, bool expectFile)
	{
		if (ExistsExact(fullPath, expectFile))
		{
			return true;
		}
		string directoryName = Path.GetDirectoryName(fullPath);
		if (!string.IsNullOrEmpty(directoryName))
		{
			DirectoryListing listing = GetListing(directoryName);
			if (listing != null)
			{
				if (!IsCaseOnlyMissOnDisk(listing, fullPath, expectFile))
				{
					return IsCaseOnlyMissInPack(listing, directoryName, fullPath, expectFile);
				}
				return true;
			}
		}
		return false;
	}

	private static bool IsCaseOnlyMissInPack(DirectoryListing listing, string parent, string fullPath, bool expectFile)
	{
		if (DiskIgnoresCase.Value && (expectFile ? listing.FilesByName : listing.DirectoriesByName).TryGetValue(Path.GetFileName(fullPath), out string value))
		{
			(HashSet<string>, HashSet<string>)? tuple = VirtualEntriesOf(parent);
			if (tuple.HasValue)
			{
				(HashSet<string>, HashSet<string>) valueOrDefault = tuple.GetValueOrDefault();
				HashSet<string> hashSet;
				if (expectFile)
				{
					(hashSet, _) = valueOrDefault;
				}
				else
				{
					hashSet = valueOrDefault.Item2;
				}
				return hashSet.Contains(Path.GetFileName(value));
			}
		}
		return false;
	}

	private static bool ExistsExact(string fullPath, bool expectFile)
	{
		string directoryName = Path.GetDirectoryName(fullPath);
		string fileName = Path.GetFileName(fullPath);
		if (string.IsNullOrEmpty(directoryName) || string.IsNullOrEmpty(fileName))
		{
			if (!expectFile)
			{
				return Directory.Exists(fullPath);
			}
			return File.Exists(fullPath);
		}
		DirectoryListing listing = GetListing(directoryName);
		if (listing != null)
		{
			return (expectFile ? listing.ExactFiles : listing.ExactDirectories).Contains(fileName);
		}
		return false;
	}

	public static string? FindExistingFile(IEnumerable<string> candidatePaths)
	{
		IReadOnlyList<string> readOnlyList = (candidatePaths as IReadOnlyList<string>) ?? candidatePaths.ToList();
		foreach (string item in readOnlyList)
		{
			if (ExistsExact(item, expectFile: true))
			{
				return TryResolveCaseInsensitive(item, expectFile: true) ?? item;
			}
		}
		foreach (string item2 in readOnlyList)
		{
			string text = TryResolveCaseInsensitive(item2, expectFile: true);
			if (text != null)
			{
				return text;
			}
		}
		return null;
	}

	public static string? TryResolveCaseInsensitive(string fullPath, bool expectFile)
	{
		fullPath = Path.TrimEndingDirectorySeparator(fullPath);
		if (!expectFile)
		{
			return ResolvedDirectories.GetOrAdd(fullPath, (string d) => ResolveCaseInsensitive(d, expectFile: false));
		}
		return ResolveCaseInsensitive(fullPath, expectFile: true);
	}

	private static string? ResolveCaseInsensitive(string fullPath, bool expectFile)
	{
		string directoryName = Path.GetDirectoryName(fullPath);
		string fileName = Path.GetFileName(fullPath);
		if (string.IsNullOrEmpty(directoryName) || string.IsNullOrEmpty(fileName))
		{
			if (!(expectFile ? File.Exists(fullPath) : Directory.Exists(fullPath)))
			{
				return null;
			}
			return fullPath;
		}
		string text = TryResolveCaseInsensitive(directoryName, expectFile: false);
		if (text == null)
		{
			return null;
		}
		DirectoryListing listing = GetListing(text);
		if (listing == null)
		{
			return null;
		}
		if ((expectFile ? listing.ExactFiles : listing.ExactDirectories).Contains(fileName))
		{
			return Path.Combine(text, fileName);
		}
		if (!(expectFile ? listing.FilesByName : listing.DirectoriesByName).TryGetValue(fileName, out string value))
		{
			return null;
		}
		return value;
	}

	public static IEnumerable<string> EnumerateCandidatePaths(IReadOnlyList<string> roots, string normalizedPath, string[] extensions, bool includeBareIfHasExtension = false)
	{
		foreach (string root in roots)
		{
			if (includeBareIfHasExtension && Path.HasExtension(normalizedPath))
			{
				yield return Path.Combine(root, normalizedPath);
			}
			foreach (string text in extensions)
			{
				yield return Path.Combine(root, normalizedPath + text);
			}
		}
	}
}
