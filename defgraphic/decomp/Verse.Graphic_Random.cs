using System.Runtime.CompilerServices;
using UnityEngine;

namespace Verse;

public class Graphic_Random : Graphic_Collection
{
	public override Material MatSingle
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return subGraphics[Rand.Range(0, subGraphics.Length)].MatSingle;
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
			Log.ErrorOnce("Cannot use Graphic_Random.GetColoredVersion with a non-white colorTwo.", 9910251);
		}
		return GraphicDatabase.Get<Graphic_Random>(path, newShader, drawSize, newColor, Color.white, data);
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
		((thing != null) ? SubGraphicFor(thing) : subGraphics[0]).DrawWorker(loc, rot, thingDef, thing, extraRotation);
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
		int num = thing.OverrideGraphicIndex ?? thing.thingIDNumber;
		return subGraphics[num % subGraphics.Length];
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
	public override void Print(SectionLayer layer, Thing thing, float extraRotation)
	{
		((thing != null) ? SubGraphicFor(thing) : subGraphics[0]).Print(layer, thing, extraRotation);
		if (ShadowGraphic != null && thing != null)
		{
			ShadowGraphic.Print(layer, thing, extraRotation);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override string ToString()
	{
		return "Random(path=" + path + ", count=" + subGraphics.Length + ")";
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic_Random()
	{
	}
}
