using System.Runtime.CompilerServices;

namespace Verse;

public class ThingDefStyle
{
	public ThingDef thingDef;

	public ThingStyleDef styleDef;

	public ThingDef ThingDef
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return thingDef;
		}
	}

	public ThingStyleDef StyleDef
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return styleDef;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public ThingDefStyle()
	{
	}
}
