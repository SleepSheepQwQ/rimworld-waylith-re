using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using Waylith.Graphics.Textures;
using Waylith.Utils;

namespace Waylith.Assets;

public static class ContentPack
{
	public sealed class MountPoint
	{
		public required string Root { get; init; }

		public required AssetPack Pack { get; init; }

		public required IReadOnlyDictionary<string, string> Stamps { get; init; }

		public required Dictionary<string, AssetPackTextureInfo.Info> TextureInfo { get; init; }
	}

	public const string TextureSuffix = ".dds";

	public const string PremultipliedTextureSuffix = "-premul.dds";

	public const string MeshSuffix = ".nbmesh";

	public const string SplitSuffix = ".split";

	private static readonly string[] Suffixes = new string[5] { "-premul.dds.split", ".dds.split", "-premul.dds", ".dds", ".nbmesh" };

	private static readonly object MountLock = new object();

	private static volatile MountPoint[] mounts = Array.Empty<MountPoint>();

	private static volatile MountPoint? primary;

	private static readonly StringComparison RootComparison = (OperatingSystem.IsWindows() ? StringComparison.OrdinalIgnoreCase : StringComparison.Ordinal);

	public static AssetPack? Pack => primary?.Pack;

	public static string? ContentRoot => primary?.Root;

	public static IReadOnlyList<MountPoint> Mounts => mounts;

	public static void Use(AssetPack? pack, string? contentRoot, IReadOnlyDictionary<string, string> stamps)
	{
		lock (MountLock)
		{
			if (primary != null)
			{
				Unmount(primary.Root, primary.Pack != pack);
			}
			if (pack != null && contentRoot != null)
			{
				primary = Mount(contentRoot, pack, stamps);
			}
		}
	}

	public static MountPoint Mount(string contentRoot, AssetPack pack, IReadOnlyDictionary<string, string> stamps)
	{
		string root = NormalizeRoot(contentRoot);
		MountPoint mountPoint = new MountPoint
		{
			Root = root,
			Pack = pack,
			Stamps = stamps,
			TextureInfo = AssetPackTextureInfo.Read(pack)
		};
		lock (MountLock)
		{
			MountPoint mountPoint2 = FindMount(root);
			if (mountPoint2 != null)
			{
				Unmount(root, mountPoint2.Pack != pack);
			}
			List<MountPoint> list = new List<MountPoint>(mounts);
			list.Add(mountPoint);
			list.Sort((MountPoint a, MountPoint b) => b.Root.Length.CompareTo(a.Root.Length));
			mounts = list.ToArray();
			ResourceFiles.AddVirtualFiles(root, pack.ContentHashes.Keys.Select((string name) => Path.Combine(root, SourcePathOf(name))));
			return mountPoint;
		}
	}

	public static void Unmount(string contentRoot)
	{
		Unmount(contentRoot, dispose: true);
	}

	public static void DropResidentPages()
	{
		MountPoint[] array = mounts;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].Pack.DropResidentPages();
		}
	}

	private static void Unmount(string contentRoot, bool dispose)
	{
		string root = NormalizeRoot(contentRoot);
		lock (MountLock)
		{
			MountPoint mount = FindMount(root);
			if (mount != null)
			{
				mounts = mounts.Where((MountPoint m) => m != mount).ToArray();
				if (primary == mount)
				{
					primary = null;
				}
				ResourceFiles.RemoveVirtualFiles(root);
				if (dispose)
				{
					mount.Pack.Dispose();
				}
			}
		}
	}

	private static MountPoint? FindMount(string root)
	{
		return mounts.FirstOrDefault((MountPoint m) => string.Equals(m.Root, root, RootComparison));
	}

	private static string NormalizeRoot(string root)
	{
		return Path.TrimEndingDirectorySeparator(Path.GetFullPath(root));
	}

	private static bool TryGetMount(string fullPath, out MountPoint mount, out string relative)
	{
		string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(fullPath));
		MountPoint[] array = mounts;
		foreach (MountPoint mountPoint in array)
		{
			if (text.Length == mountPoint.Root.Length && string.Equals(text, mountPoint.Root, RootComparison))
			{
				mount = mountPoint;
				relative = string.Empty;
				return true;
			}
			if (text.Length > mountPoint.Root.Length && text[mountPoint.Root.Length] == Path.DirectorySeparatorChar && text.StartsWith(mountPoint.Root, RootComparison))
			{
				mount = mountPoint;
				relative = text.Substring(mountPoint.Root.Length + 1).Replace('\\', '/');
				return true;
			}
		}
		mount = null;
		relative = string.Empty;
		return false;
	}

	public static bool TryGetContentRelativePath(string fullPath, out string relative)
	{
		AssetPack pack;
		return TryGetContentRelativePath(fullPath, out pack, out relative);
	}

	public static bool TryGetContentRelativePath(string fullPath, out AssetPack pack, out string relative)
	{
		bool flag = TryGetMount(fullPath, out MountPoint mount, out relative);
		pack = (flag ? mount.Pack : null);
		return flag;
	}

	public static bool TryGetEntryName(string sourcePath, string suffix, out string name)
	{
		AssetPack pack;
		return TryGetEntryName(sourcePath, suffix, out pack, out name);
	}

	public static bool TryGetEntryName(string sourcePath, string suffix, out AssetPack pack, out string name)
	{
		bool flag = TryGetMount(sourcePath, out MountPoint mount, out name);
		pack = (flag ? mount.Pack : null);
		if (flag)
		{
			name += suffix;
		}
		return flag;
	}

	public static bool TryGetTextureContentHash(string sourcePath, out string hash)
	{
		hash = string.Empty;
		if (TryGetCurrentTextureEntry(sourcePath, premultiplied: false, out MountPoint mount, out string name) || TryGetCurrentTextureEntry(sourcePath, premultiplied: true, out mount, out name))
		{
			return mount.Pack.ContentHashes.TryGetValue(name, out hash);
		}
		return false;
	}

	public static bool TryGetCurrentEntry(string sourcePath, string suffix, out string name)
	{
		MountPoint mount;
		return TryGetCurrentMount(sourcePath, suffix, out mount, out name);
	}

	public static bool TryGetCurrentEntry(string sourcePath, string suffix, out AssetPack pack, out string name)
	{
		bool flag = TryGetCurrentMount(sourcePath, suffix, out MountPoint mount, out name);
		pack = (flag ? mount.Pack : null);
		return flag;
	}

	public static bool TryGetCurrentTextureEntry(string sourcePath, bool premultiplied, out MountPoint mount, out string name)
	{
		if (!TryGetMount(sourcePath, out mount, out string relative))
		{
			name = string.Empty;
			return false;
		}
		name = relative + (premultiplied ? "-premul.dds" : ".dds") + ".split";
		if (!mount.Pack.Contains(name))
		{
			string text = name;
			int length = ".split".Length;
			name = text.Substring(0, text.Length - length);
			if (!mount.Pack.Contains(name))
			{
				return false;
			}
		}
		return IsCurrent(mount, name, sourcePath);
	}

	public static bool TryGetCurrentMount(string sourcePath, string suffix, out MountPoint mount, out string name)
	{
		if (!TryGetMount(sourcePath, out mount, out name))
		{
			return false;
		}
		name += suffix;
		if (mount.Pack.Contains(name))
		{
			return IsCurrent(mount, name, sourcePath);
		}
		return false;
	}

	private static bool IsCurrent(MountPoint mount, string name, string sourcePath)
	{
		if (!mount.Stamps.TryGetValue(name, out string value))
		{
			return true;
		}
		FileInfo fileInfo = new FileInfo(sourcePath);
		if (fileInfo.Exists)
		{
			return value == AssetPackManifest.Stamp(fileInfo);
		}
		return true;
	}

	public static bool IsTextureEntry(string name)
	{
		if (!name.EndsWith(".dds", StringComparison.Ordinal))
		{
			return name.EndsWith(".dds.split", StringComparison.Ordinal);
		}
		return true;
	}

	public static bool TryRentTexture(AssetPack pack, string name, out byte[] dds, out int length)
	{
		if (!pack.TryRent(name, out dds, out length))
		{
			return false;
		}
		if (!name.EndsWith(".split", StringComparison.Ordinal))
		{
			return true;
		}
		byte[] array = dds;
		bool result = DdsFile.TryJoin(array.AsSpan(0, length), out dds, out length);
		AssetPack.Return(array);
		return result;
	}

	public static bool TryReadTexture(AssetPack pack, string name, out byte[] dds)
	{
		dds = Array.Empty<byte>();
		if (!TryRentTexture(pack, name, out byte[] dds2, out int length))
		{
			return false;
		}
		dds = dds2.AsSpan(0, length).ToArray();
		AssetPack.Return(dds2);
		return true;
	}

	public static bool HasFile(string fullPath)
	{
		MountPoint mount;
		string name;
		return TryGetCurrentMount(fullPath, string.Empty, out mount, out name);
	}

	public static bool TryReadFile(string fullPath, out byte[] data)
	{
		data = Array.Empty<byte>();
		if (TryGetCurrentMount(fullPath, string.Empty, out MountPoint mount, out string name))
		{
			return mount.Pack.TryRead(name, out data);
		}
		return false;
	}

	public static bool TryGetStoredFile(string fullPath, out ReadOnlySpan<byte> data)
	{
		data = default;
		if (TryGetCurrentMount(fullPath, string.Empty, out MountPoint mount, out string name))
		{
			return mount.Pack.TryGetStoredPayload(name, out data);
		}
		return false;
	}

	public static bool TryGetFileLength(string fullPath, out long length)
	{
		length = 0L;
		if (!TryGetCurrentMount(fullPath, string.Empty, out MountPoint mount, out string name) || !mount.Pack.TryGetCompressedInfo(name, out var _, out var length2, out var _, out var _))
		{
			return false;
		}
		length = length2;
		return true;
	}

	private static string SourcePathOf(string entryName)
	{
		string[] suffixes = Suffixes;
		foreach (string text in suffixes)
		{
			if (entryName.EndsWith(text, StringComparison.Ordinal))
			{
				int length = text.Length;
				return entryName.Substring(0, entryName.Length - length);
			}
		}
		return entryName;
	}
}
