this.rallied_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.rallied";
		this.m.Name = "被集结";
		this.m.Description = "你能扭转战局！一位鼓舞人心的领袖集结了这名角色，让他重振精神，继续奋战。每名角色每回合只能被集结一次，刚被集结后也不能立刻集结他人。";
		this.m.Icon = "skills/status_effect_56.png";
		this.m.IconMini = "status_effect_56_mini";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function onTurnEnd()
	{
		this.removeSelf();
	}

});
