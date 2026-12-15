using System.Runtime.CompilerServices;
using UnityEngine;

namespace Verse;

public class Graphic_Indexed : Graphic_Collection
{
	public override Material MatSingle
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return subGraphics[0].MatSingle;
		}
	}

	public int SubGraphicsCount
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return subGraphics.Length;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Graphic GetColoredVersion(Shader newShader, Color newColor, Color newColorTwo)
	{
		if (newColorTwo != Color.white)
		{
			Log.ErrorOnce("Cannot use Graphic_Indexed.GetColoredVersion with a non-white colorTwo.", 9910251);
		}
		return GraphicDatabase.Get<Graphic_Indexed>(path, newShader, drawSize, newColor, Color.white, data);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Material MatAt(Rot4 rot, Thing thing = null)
	{
		if (thing == null)
		{
			return MatSingle;
		}
		return MatSingleFor(thing);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Material MatSingleFor(Thing thing)
	{
		if (thing == null)
		{
			return MatSingle;
		}
		return SubGraphicFor(thing).MatSingle;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void DrawWorker(Vector3 loc, Rot4 rot, ThingDef thingDef, Thing thing, float extraRotation)
	{
		Graphic graphic = ((thing == null) ? subGraphics[0] : SubGraphicFor(thing));
		graphic.DrawWorker(loc, rot, thingDef, thing, extraRotation);
		if (ShadowGraphic != null)
		{
			ShadowGraphic.DrawWorker(loc, rot, thingDef, thing, extraRotation);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic SubGraphicFor(Thing thing)
	{
		if (thing == null)
		{
			return subGraphics[0];
		}
		int valueOrDefault = thing.OverrideGraphicIndex.GetValueOrDefault();
		return subGraphics[valueOrDefault % subGraphics.Length];
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic SubGraphicAtIndex(int index)
	{
		return subGraphics[index % subGraphics.Length];
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic FirstSubgraphic()
	{
		return subGraphics[0];
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override string ToString()
	{
		return "Indexed(path=" + path + ", count=" + subGraphics.Length + ")";
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic_Indexed()
	{
	}
}
