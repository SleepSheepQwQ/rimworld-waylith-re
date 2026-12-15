using System.Collections.Generic;
using System.Linq;
using System.Runtime.CompilerServices;
using RimWorld;
using UnityEngine;

namespace Verse;

public class Graphic_Appearances : Graphic
{
	public Graphic[] subGraphics;

	public override Material MatSingle
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return subGraphics[StuffAppearanceDefOf.Smooth.index].MatSingle;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public ThingDef StuffOfThing(Thing thing)
	{
		if (thing is IConstructible constructible)
		{
			return constructible.EntityToBuildStuff();
		}
		return thing.Stuff;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Material MatAt(Rot4 rot, Thing thing = null)
	{
		return SubGraphicFor(thing).MatAt(rot, thing);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void Init(GraphicRequest req)
	{
		data = req.graphicData;
		path = req.path;
		color = req.color;
		drawSize = req.drawSize;
		List<StuffAppearanceDef> allDefsListForReading = DefDatabase<StuffAppearanceDef>.AllDefsListForReading;
		subGraphics = new Graphic[allDefsListForReading.Count];
		for (int i = 0; i < subGraphics.Length; i++)
		{
			StuffAppearanceDef stuffAppearance = allDefsListForReading[i];
			string text = req.path;
			if (!stuffAppearance.pathPrefix.NullOrEmpty())
			{
				text = stuffAppearance.pathPrefix + "/" + text.Split('/').Last();
			}
			Texture2D texture2D = (from x in ContentFinder<Texture2D>.GetAllInFolder(text)
				where x.name.EndsWith(stuffAppearance.defName)
				select x).FirstOrDefault();
			if (texture2D != null)
			{
				subGraphics[i] = GraphicDatabase.Get<Graphic_Single>(text + "/" + texture2D.name, req.shader, drawSize, color);
			}
		}
		for (int num = 0; num < subGraphics.Length; num++)
		{
			if (subGraphics[num] == null)
			{
				subGraphics[num] = subGraphics[StuffAppearanceDefOf.Smooth.index];
			}
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Graphic GetColoredVersion(Shader newShader, Color newColor, Color newColorTwo)
	{
		if (newColorTwo != Color.white)
		{
			Log.ErrorOnce("Cannot use Graphic_Appearances.GetColoredVersion with a non-white colorTwo.", 9910251);
		}
		return GraphicDatabase.Get<Graphic_Appearances>(path, newShader, drawSize, newColor, Color.white, data);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Material MatSingleFor(Thing thing)
	{
		return SubGraphicFor(thing).MatSingleFor(thing);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void DrawWorker(Vector3 loc, Rot4 rot, ThingDef thingDef, Thing thing, float extraRotation)
	{
		SubGraphicFor(thing).DrawWorker(loc, rot, thingDef, thing, extraRotation);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic SubGraphicFor(Thing thing)
	{
		StuffAppearanceDef smooth = StuffAppearanceDefOf.Smooth;
		if (thing != null)
		{
			return SubGraphicFor(StuffOfThing(thing));
		}
		return subGraphics[smooth.index];
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic SubGraphicFor(ThingDef stuff)
	{
		StuffAppearanceDef app = StuffAppearanceDefOf.Smooth;
		if (stuff != null && stuff.stuffProps.appearance != null)
		{
			app = stuff.stuffProps.appearance;
		}
		return SubGraphicFor(app);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic SubGraphicFor(StuffAppearanceDef app)
	{
		return subGraphics[app.index];
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override string ToString()
	{
		return "Appearance(path=" + path + ", color=" + color.ToString() + ", colorTwo=unsupported)";
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic_Appearances()
	{
	}
}
