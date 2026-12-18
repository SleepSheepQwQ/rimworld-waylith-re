using System.Runtime.CompilerServices;
using UnityEngine;

namespace Verse;

public class CompColorable : ThingComp
{
	public Color? desiredColor;

	public Color color = Color.white;

	public bool active;

	public Color? DesiredColor
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return desiredColor;
		}
		[MethodImpl(MethodImplOptions.NoInlining)]
		set
		{
			desiredColor = value;
		}
	}

	public Color Color
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			if (!active)
			{
				return parent.def.graphicData.color;
			}
			return color;
		}
	}

	public bool Active
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return active;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void Initialize(CompProperties props)
	{
		base.Initialize(props);
		if (parent.def.colorGenerator != null && (parent.Stuff == null || parent.Stuff.stuffProps.allowColorGenerators))
		{
			SetColor(parent.def.colorGenerator.NewRandomizedColor());
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void PostExposeData()
	{
		base.PostExposeData();
		Scribe_Values.Look(ref desiredColor, "desiredColor");
		if (Scribe.mode != LoadSaveMode.Saving || active)
		{
			Scribe_Values.Look(ref color, "color");
			Scribe_Values.Look(ref active, "colorActive", defaultValue: false);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void PostSplitOff(Thing piece)
	{
		base.PostSplitOff(piece);
		if (active)
		{
			piece.SetColor(color);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void Recolor()
	{
		if (!desiredColor.HasValue)
		{
			Log.Error($"Tried recoloring apparel {parent} which does not have a desired color set!");
		}
		else
		{
			SetColor(DesiredColor.Value);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void Disable()
	{
		active = false;
		color = Color.white;
		desiredColor = null;
		parent.Notify_ColorChanged();
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void SetColor(Color value)
	{
		if (!(value == color))
		{
			active = true;
			color = value;
			desiredColor = null;
			parent.Notify_ColorChanged();
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public CompColorable()
	{
	}
}
