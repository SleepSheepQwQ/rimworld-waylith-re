using System.Collections.Generic;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using UnityEngine;
using Verse;
using Verse.Grammar;

namespace RimWorld;

public class CompUniqueWeapon : ThingComp
{
	public List<WeaponTraitDef> traits = new List<WeaponTraitDef>();

	public ColorDef color;

	public string name;

	public CompStyleable styleable;

	public static readonly IntRange NumTraitsRange = new IntRange(1, 3);

	public bool? ignoreAccuracyMaluses;

	public CompProperties_UniqueWeapon Props
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return (CompProperties_UniqueWeapon)props;
		}
	}

	public List<WeaponTraitDef> TraitsListForReading
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			return traits;
		}
	}

	public bool IgnoreAccuracyMaluses
	{
		[MethodImpl(MethodImplOptions.NoInlining)]
		get
		{
			if (!ignoreAccuracyMaluses.HasValue)
			{
				ignoreAccuracyMaluses = false;
				foreach (WeaponTraitDef item in TraitsListForReading)
				{
					if (item.ignoresAccuracyMaluses)
					{
						ignoreAccuracyMaluses = true;
						break;
					}
				}
			}
			return ignoreAccuracyMaluses.Value;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void PostExposeData()
	{
		Scribe_Collections.Look(ref traits, "traits", LookMode.Def);
		Scribe_Defs.Look(ref color, "color");
		Scribe_Values.Look(ref name, "name");
		if (Scribe.mode == LoadSaveMode.PostLoadInit)
		{
			if (traits == null)
			{
				traits = new List<WeaponTraitDef>();
			}
			Setup(fromSave: true);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override string TransformLabel(string label)
	{
		if (parent.compStyleable?.SourcePrecept?.Label != null)
		{
			return label;
		}
		if (!name.NullOrEmpty())
		{
			return name;
		}
		return label;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void PostPostMake()
	{
		if (!ModLister.CheckOdyssey("Unique Weapons"))
		{
			return;
		}
		InitializeTraits();
		if (parent.TryGetComp<CompQuality>(out var comp))
		{
			comp.SetQuality(QualityUtility.GenerateQuality(QualityGenerator.Super), ArtGenerationContext.Outsider);
		}
		List<string> list = new List<string>();
		color = DefDatabase<ColorDef>.AllDefs.Where([MethodImpl(MethodImplOptions.NoInlining)] (ColorDef c) => c.colorType == ColorType.Weapon && c.randomlyPickable).RandomElement();
		foreach (WeaponTraitDef item in TraitsListForReading)
		{
			if (item.forcedColor != null)
			{
				color = item.forcedColor;
			}
			if (item.traitAdjectives != null)
			{
				list.AddRange(item.traitAdjectives);
			}
		}
		GrammarRequest request = new GrammarRequest
		{
			Rules = 
			{
				(Rule)new Rule_String("weapon_type", Props.namerLabels.RandomElement()),
				(Rule)new Rule_String("color", color.label),
				(Rule)new Rule_String("trait_adjective", list.RandomElement())
			}
		};
		foreach (Rule rule in TaleData_Pawn.GenerateRandom(humanLike: true).GetRules("ANYPAWN", request.Constants))
		{
			request.Rules.Add(rule);
		}
		request.Includes.Add(RulePackDefOf.NamerUniqueWeapon);
		name = NameGenerator.GenerateName(request, null, appendNumberIfNameUsed: false, "r_weapon_name").StripTags();
		if (parent.TryGetComp<CompArt>(out var comp2))
		{
			comp2.Title = name;
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void InitializeTraits()
	{
		IEnumerable<WeaponTraitDef> allDefs = DefDatabase<WeaponTraitDef>.AllDefs;
		if (traits == null)
		{
			traits = new List<WeaponTraitDef>();
		}
		using (new RandBlock(MapGenerator.mapBeingGenerated?.NextGenSeed ?? parent.HashOffset()))
		{
			int randomInRange = NumTraitsRange.RandomInRange;
			for (int i = 0; i < randomInRange; i++)
			{
				IEnumerable<WeaponTraitDef> source = allDefs.Where(CanAddTrait);
				if (source.Any())
				{
					AddTrait(source.RandomElementByWeight([MethodImpl(MethodImplOptions.NoInlining)] (WeaponTraitDef x) => x.commonality));
				}
			}
			Setup(fromSave: false);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public bool CanAddTrait(WeaponTraitDef trait)
	{
		if (!ModLister.CheckOdyssey("Unique Weapons"))
		{
			return false;
		}
		if (!Props.weaponCategories.Contains(trait.weaponCategory))
		{
			return false;
		}
		if (TraitsListForReading.Empty() && !trait.canGenerateAlone)
		{
			return false;
		}
		if (!traits.NullOrEmpty())
		{
			foreach (WeaponTraitDef trait2 in traits)
			{
				if (trait.Overlaps(trait2))
				{
					return false;
				}
			}
		}
		return true;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void AddTrait(WeaponTraitDef traitDef)
	{
		if (ModLister.CheckOdyssey("Unique Weapons"))
		{
			traits.Add(traitDef);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void Setup(bool fromSave)
	{
		foreach (WeaponTraitDef trait in traits)
		{
			if (trait.abilityProps != null)
			{
				CompEquippableAbilityReloadable compEquippableAbilityReloadable = parent.TryGetComp<CompEquippableAbilityReloadable>();
				compEquippableAbilityReloadable.props = trait.abilityProps;
				if (!fromSave)
				{
					compEquippableAbilityReloadable.Notify_PropsChanged();
				}
			}
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void Notify_Equipped(Pawn pawn)
	{
		if (!ModLister.CheckOdyssey("Unique weapon"))
		{
			return;
		}
		foreach (WeaponTraitDef trait in traits)
		{
			trait.Worker.Notify_Equipped(pawn);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public void Notify_EquipmentLost(Pawn pawn)
	{
		foreach (WeaponTraitDef trait in traits)
		{
			trait.Worker.Notify_EquipmentLost(pawn);
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override float GetStatOffset(StatDef stat)
	{
		float num = 0f;
		foreach (WeaponTraitDef item in TraitsListForReading)
		{
			num += item.statOffsets.GetStatOffsetFromList(stat);
		}
		return num;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override float GetStatFactor(StatDef stat)
	{
		float num = 1f;
		foreach (WeaponTraitDef item in TraitsListForReading)
		{
			num *= item.statFactors.GetStatFactorFromList(stat);
		}
		return num;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override void GetStatsExplanation(StatDef stat, StringBuilder sb, string whitespace = "")
	{
		StringBuilder stringBuilder = new StringBuilder();
		foreach (WeaponTraitDef item in TraitsListForReading)
		{
			float statOffsetFromList = item.statOffsets.GetStatOffsetFromList(stat);
			if (!Mathf.Approximately(statOffsetFromList, 0f))
			{
				stringBuilder.AppendLine(whitespace + "    " + item.LabelCap + ": " + stat.Worker.ValueToString(statOffsetFromList, finalized: false, ToStringNumberSense.Offset));
			}
			float statFactorFromList = item.statFactors.GetStatFactorFromList(stat);
			if (!Mathf.Approximately(statFactorFromList, 1f))
			{
				stringBuilder.AppendLine(whitespace + "    " + item.LabelCap + ": " + stat.Worker.ValueToString(statFactorFromList, finalized: false, ToStringNumberSense.Factor));
			}
		}
		if (stringBuilder.Length != 0)
		{
			sb.AppendLine(whitespace + "StatsReport_WeaponTraits".Translate() + ":");
			sb.Append(stringBuilder.ToString());
		}
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override Color? ForceColor()
	{
		return color?.color;
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override string CompInspectStringExtra()
	{
		if (traits.NullOrEmpty())
		{
			return null;
		}
		return "WeaponTraits".Translate() + ": " + traits.Select([MethodImpl(MethodImplOptions.NoInlining)] (WeaponTraitDef x) => x.label).ToCommaList().CapitalizeFirst();
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override IEnumerable<StatDrawEntry> SpecialDisplayStats()
	{
		if (traits.NullOrEmpty())
		{
			yield break;
		}
		StringBuilder stringBuilder = new StringBuilder();
		stringBuilder.AppendLine("Stat_ThingUniqueWeaponTrait_Desc".Translate());
		stringBuilder.AppendLine();
		for (int i = 0; i < traits.Count; i++)
		{
			WeaponTraitDef weaponTraitDef = traits[i];
			stringBuilder.AppendLine(weaponTraitDef.LabelCap.Colorize(ColorLibrary.Yellow));
			stringBuilder.AppendLine(weaponTraitDef.description);
			if (!weaponTraitDef.statOffsets.NullOrEmpty())
			{
				stringBuilder.Append(weaponTraitDef.statOffsets.Select([MethodImpl(MethodImplOptions.NoInlining)] (StatModifier x) => $"{x.stat.LabelCap} {x.stat.Worker.ValueToString(x.value, finalized: false, ToStringNumberSense.Offset)}").ToLineList(" - "));
				stringBuilder.AppendLine();
			}
			if (!weaponTraitDef.statFactors.NullOrEmpty())
			{
				stringBuilder.Append(weaponTraitDef.statFactors.Select([MethodImpl(MethodImplOptions.NoInlining)] (StatModifier x) => $"{x.stat.LabelCap} {x.stat.Worker.ValueToString(x.value, finalized: false, ToStringNumberSense.Factor)}").ToLineList(" - "));
				stringBuilder.AppendLine();
			}
			if (!Mathf.Approximately(weaponTraitDef.burstShotCountMultiplier, 1f))
			{
				stringBuilder.AppendLine($" - {"StatsReport_BurstShotCountMultiplier".Translate()} {weaponTraitDef.burstShotCountMultiplier.ToStringByStyle(ToStringStyle.PercentZero, ToStringNumberSense.Factor)}");
			}
			if (!Mathf.Approximately(weaponTraitDef.burstShotSpeedMultiplier, 1f))
			{
				stringBuilder.AppendLine($" - {"StatsReport_BurstShotSpeedMultiplier".Translate()} {weaponTraitDef.burstShotSpeedMultiplier.ToStringByStyle(ToStringStyle.PercentZero, ToStringNumberSense.Factor)}");
			}
			if (!Mathf.Approximately(weaponTraitDef.additionalStoppingPower, 0f))
			{
				stringBuilder.AppendLine($" - {"StatsReport_AdditionalStoppingPower".Translate()} {weaponTraitDef.additionalStoppingPower.ToStringByStyle(ToStringStyle.FloatOne, ToStringNumberSense.Offset)}");
			}
			if (i < traits.Count - 1)
			{
				stringBuilder.AppendLine();
			}
		}
		yield return new StatDrawEntry(parent.def.IsMeleeWeapon ? StatCategoryDefOf.Weapon_Melee : StatCategoryDefOf.Weapon_Ranged, "Stat_ThingUniqueWeaponTrait_Label".Translate(), traits.Select([MethodImpl(MethodImplOptions.NoInlining)] (WeaponTraitDef x) => x.label).ToCommaList().CapitalizeFirst(), stringBuilder.ToString(), 1104);
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public override string CompTipStringExtra()
	{
		return "WeaponTraits".Translate() + ": " + TraitsListForReading.Select([MethodImpl(MethodImplOptions.NoInlining)] (WeaponTraitDef x) => x.label).ToCommaList().CapitalizeFirst();
	}

	[MethodImpl(MethodImplOptions.NoInlining)]
	public CompUniqueWeapon()
	{
	}
}
