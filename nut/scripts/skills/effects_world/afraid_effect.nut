this.afraid_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.afraid";
		this.m.Name = "害怕";
		this.m.Description = "最近发生的事让该角色担心起自己的小命。也许他预感没错，死期真的快到了。要不然，这份担忧迟早也会消散。";
		this.m.Icon = "skills/status_effect_52.png";
		this.m.IconMini = "status_effect_52_mini";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = false;
	}

	function isTreated()
	{
		return true;
	}

	function getTooltip()
	{
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 13,
				type = "text",
				icon = "ui/icons/bravery.png",
				text = "[color=" + this.Const.UI.Color.NegativeValue + "]-50%[/color] 决心"
			},
			{
				id = 16,
				type = "text",
				icon = "ui/icons/special.png",
				text = "满足于充当后备"
			}
		];
	}

	function onNewDay()
	{
		if (this.Math.rand(1, 100) <= 25)
		{
			this.removeSelf();
		}
	}

	function onUpdate( _properties )
	{
		_properties.BraveryMult *= 0.5;
		_properties.IsContentWithBeingInReserve = true;
	}

});
