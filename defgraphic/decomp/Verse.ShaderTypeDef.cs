using System.Runtime.CompilerServices;
using UnityEngine;

namespace Verse;

public class ShaderTypeDef : Def
{
	[NoTranslate]
	public string shaderPath;

	[NoTranslate]
	public string uiShaderPath;

	[Unsaved(false)]
	public Shader shaderInt;

	public Shader Shader
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			if ((object)shaderInt == null)
			{
				shaderInt = ShaderDatabase.LoadShader(this);
			}
			return shaderInt;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public ShaderTypeDef()
	{
	}
}
