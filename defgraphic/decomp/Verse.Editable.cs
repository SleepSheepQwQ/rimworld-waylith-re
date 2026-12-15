using System.Collections.Generic;
using System.Linq;
using System.Runtime.CompilerServices;

namespace Verse;

public class Editable
{
	[MethodImpl(MethodImplOptions.NoInlining)]
	public virtual void ResolveReferences()
	{
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public virtual void PostLoad()
	{
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public virtual IEnumerable<string> ConfigErrors()
	{
		return Enumerable.Empty<string>();
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Editable()
	{
	}
}
