using System.Runtime.CompilerServices;
using RimWorld;
using UnityEngine;

namespace Verse;

public class Graphic_Linked : Graphic
{
	public Graphic subGraphic;

	public virtual LinkDrawerType LinkerType
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return LinkDrawerType.Basic;
		}
	}

	public override Material MatSingle
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return MaterialAtlasPool.SubMaterialFromAtlas(subGraphic.MatSingle, LinkDirections.None);
		}
	}

	public Graphic SubGraphic
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return subGraphic;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic_Linked()
	{
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic_Linked(Graphic subGraphic)
	{
		this.subGraphic = subGraphic;
		data = subGraphic.data;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Graphic GetColoredVersion(Shader newShader, Color newColor, Color newColorTwo)
	{
		return new Graphic_Linked(subGraphic.GetColoredVersion(newShader, newColor, newColorTwo))
		{
			data = data
		};
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void Print(SectionLayer layer, Thing thing, float extraRotation)
	{
		Material mat = LinkedDrawMatFrom(thing, thing.Position);
		Printer_Plane.PrintPlane(layer, thing.TrueCenter(), new Vector2(1f, 1f), mat, extraRotation);
		if (ShadowGraphic != null && thing != null)
		{
			ShadowGraphic.Print(layer, thing, 0f);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Material MatSingleFor(Thing thing)
	{
		return LinkedDrawMatFrom(thing, thing.Position);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	protected virtual Material LinkedDrawMatFrom(Thing parent, IntVec3 cell)
	{
		int num = 0;
		int num2 = 1;
		for (int i = 0; i < 4; i++)
		{
			IntVec3 c = cell + GenAdj.CardinalDirections[i];
			if (ShouldLinkWith(c, parent))
			{
				num += num2;
			}
			num2 *= 2;
		}
		LinkDirections linkSet = (LinkDirections)num;
		return MaterialAtlasPool.SubMaterialFromAtlas(subGraphic.MatSingleFor(parent), linkSet);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public virtual bool ShouldLinkWith(IntVec3 c, Thing parent)
	{
		if (!parent.Spawned)
		{
			return false;
		}
		if (!c.InBounds(parent.Map))
		{
			return (parent.def.graphicData.linkFlags & LinkFlags.MapEdge) != 0;
		}
		if (ModsConfig.OdysseyActive && (parent.Map.terrainGrid.FoundationAt(c)?.IsSubstructure ?? false) != (parent.Map.terrainGrid.FoundationAt(parent.Position)?.IsSubstructure ?? false))
		{
			return false;
		}
		return (parent.Map.linkGrid.LinkFlagsAt(c) & parent.def.graphicData.linkFlags) != 0;
	}
}
