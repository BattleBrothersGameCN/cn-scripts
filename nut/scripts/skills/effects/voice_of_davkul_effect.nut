this.voice_of_davkul_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.voice_of_davkul";
		this.m.Name = "达库尔之声";
		this.m.Description = "该角色听见达库尔借血肉之躯传达真言。他已准备好突破肉体的极限，听从神明的差遣。";
		this.m.Icon = "skills/status_effect_112.png";
		this.m.IconMini = "status_effect_112_mini";
		this.m.Overlay = "status_effect_112";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsHidden = true;
		this.m.IsRemovedAfterBattle = true;
	}

	function onAdded()
	{
		local actor = this.getContainer().getActor();
		actor.setFatigue(this.Math.max(0, actor.getFatigue() - 10));
		this.spawnIcon(this.m.Overlay, actor.getTile());
	}

	function onTurnEnd()
	{
		this.removeSelf();
	}

});
