using System;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using RimWorld;
using UnityEngine;
using UnityStubs;

namespace Verse;

public class GraphicData
{
	[NoTranslate]
	public string name;

	[NoTranslate]
	public string texPath;

	[NoTranslate]
	public string maskPath;

	public Type graphicClass;

	public ShaderTypeDef shaderType;

	public List<ShaderParameter> shaderParameters;

	public bool textureRepeats;

	public bool borderMipMaps;

	public bool uncompressed;

	public Color color = Color.white;

	public Color colorTwo = Color.white;

	public Vector2 drawSize = Vector2.one;

	public Vector3 drawOffset = Vector3.zero;

	public Vector3? drawOffsetNorth;

	public Vector3? drawOffsetEast;

	public Vector3? drawOffsetSouth;

	public Vector3? drawOffsetWest;

	public float onGroundRandomRotateAngle;

	public bool drawRotated = true;

	public bool allowFlip = true;

	public float flipExtraRotation;

	public bool renderInstanced;

	public bool allowAtlasing = true;

	public int renderQueue;

	public float overlayOpacity;

	public List<GraphicData> attachments;

	public List<AttachPoint> attachPoints;

	public bool addTopAltitudeBias;

	public bool ignoreThingDrawColor;

	public Vector2 maxSnS;

	public Vector2 offsetSnS;

	public ShadowData shadowData;

	public DamageGraphicData damageData;

	public LinkDrawerType linkType;

	public LinkFlags linkFlags;

	public AsymmetricLinkData asymmetricLink;

	[NoTranslate]
	public string cornerOverlayPath;

	[Unsaved(false)]
	public Graphic cachedGraphic;

	public bool Linked
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return linkType != LinkDrawerType.None;
		}
	}

	public Graphic Graphic
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			if (cachedGraphic == null)
			{
				Init();
			}
			return cachedGraphic;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void ExplicitlyInitCachedGraphic()
	{
		cachedGraphic = Graphic;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void CopyFrom(GraphicData other)
	{
		texPath = other.texPath;
		maskPath = other.maskPath;
		graphicClass = other.graphicClass;
		shaderType = other.shaderType;
		textureRepeats = other.textureRepeats;
		borderMipMaps = other.borderMipMaps;
		uncompressed = other.uncompressed;
		color = other.color;
		colorTwo = other.colorTwo;
		drawSize = other.drawSize;
		drawOffset = other.drawOffset;
		drawOffsetNorth = other.drawOffsetNorth;
		drawOffsetEast = other.drawOffsetEast;
		drawOffsetSouth = other.drawOffsetSouth;
		drawOffsetWest = other.drawOffsetWest;
		attachments = other.attachments;
		onGroundRandomRotateAngle = other.onGroundRandomRotateAngle;
		drawRotated = other.drawRotated;
		allowFlip = other.allowFlip;
		flipExtraRotation = other.flipExtraRotation;
		shadowData = other.shadowData;
		damageData = other.damageData;
		linkType = other.linkType;
		linkFlags = other.linkFlags;
		asymmetricLink = other.asymmetricLink;
		allowAtlasing = other.allowAtlasing;
		renderInstanced = other.renderInstanced;
		renderQueue = other.renderQueue;
		ignoreThingDrawColor = other.ignoreThingDrawColor;
		maxSnS = other.maxSnS;
		offsetSnS = other.offsetSnS;
		cornerOverlayPath = other.cornerOverlayPath;
		cachedGraphic = null;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void Init()
	{
		if (graphicClass == null)
		{
			cachedGraphic = null;
			return;
		}
		ShaderTypeDef cutout = shaderType;
		if (cutout == null)
		{
			cutout = ShaderTypeDefOf.Cutout;
		}
		Shader shader = cutout.Shader;
		if (borderMipMaps)
		{
			ImportDefaults.BorderMipMaps(texPath);
		}
		if (uncompressed)
		{
			ImportDefaults.Uncompressed(texPath);
		}
		cachedGraphic = GraphicDatabase.Get(graphicClass, texPath, shader, drawSize, color, colorTwo, this, shaderParameters, maskPath);
		if (textureRepeats && cachedGraphic.MatSingle?.mainTexture != null)
		{
			cachedGraphic.MatSingle.mainTexture.wrapMode = TextureWrapMode.Repeat;
		}
		if (onGroundRandomRotateAngle > 0.01f)
		{
			cachedGraphic = new Graphic_RandomRotated(cachedGraphic, onGroundRandomRotateAngle);
		}
		if (Linked)
		{
			cachedGraphic = GraphicUtility.WrapLinked(cachedGraphic, linkType);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void ResolveReferencesSpecial()
	{
		if (damageData != null)
		{
			damageData.ResolveReferencesSpecial();
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Vector3 DrawOffsetForRot(Rot4 rot)
	{
		return rot.AsInt switch
		{
			0 => drawOffsetNorth ?? drawOffset, 
			1 => drawOffsetEast ?? drawOffset, 
			2 => drawOffsetSouth ?? drawOffset, 
			3 => drawOffsetWest ?? drawOffset, 
			_ => drawOffset, 
		};
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public Graphic GraphicColoredFor(Thing t)
	{
		if (ignoreThingDrawColor || (t.DrawColor.IndistinguishableFrom(Graphic.Color) && t.DrawColorTwo.IndistinguishableFrom(Graphic.ColorTwo)))
		{
			return Graphic;
		}
		return Graphic.GetColoredVersion(Graphic.Shader, t.DrawColor, t.DrawColorTwo);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public IEnumerable<string> ConfigErrors(ThingDef thingDef)
	{
		if (graphicClass == null)
		{
			yield return "graphicClass is null";
		}
		if (texPath.NullOrEmpty())
		{
			yield return "texPath is null or empty";
		}
		if (thingDef != null)
		{
			if (thingDef.drawerType == DrawerType.RealtimeOnly && Linked)
			{
				yield return "does not add to map mesh but has a link drawer. Link drawers can only work on the map mesh.";
			}
			if (!thingDef.rotatable && (drawOffsetNorth.HasValue || drawOffsetEast.HasValue || drawOffsetSouth.HasValue || drawOffsetWest.HasValue))
			{
				yield return "not rotatable but has rotational draw offset(s).";
			}
		}
		if ((shaderType == ShaderTypeDefOf.Cutout || shaderType == ShaderTypeDefOf.CutoutComplex) && thingDef.mote != null && (thingDef.mote.fadeInTime > 0f || thingDef.mote.fadeOutTime > 0f))
		{
			yield return "mote fades but uses cutout shader type. It will abruptly disappear when opacity falls under the cutout threshold.";
		}
		if (linkType == LinkDrawerType.Asymmetric != (asymmetricLink != null))
		{
			yield return "linkType=Asymmetric requires <asymmetricLink> and vice versa";
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public GraphicData()
	{
	}
}
