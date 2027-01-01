this.preparing_feast_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.preparing_feast";
		this.m.Name = "准备盛宴";
		this.m.Description = "贵族们正在准备宴会。烹调室和厨房大量购买食物。";
		this.m.Icon = "ui/settlement_status/settlement_effect_29.png";
		this.m.Rumors = [
			"那些高贵得不得了的老爷们正忙着在%settlement%筹备盛宴，咱们农民却只能啃些噎人的陈粮……",
			"我叔叔是 %settlement% 的仆人，他告诉我他们正在准备一场盛大的宴会。不过，除非你被邀请，否则去那里没有意义。"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 3;
	}

	function getAddedString( _s )
	{
		return _s + "现在正在" + this.m.Name;
	}

	function getRemovedString( _s )
	{
		return _s + "不再" + this.m.Name;
	}

	function onAdded( _settlement )
	{
		_settlement.resetShop();
	}

	function onUpdate( _modifiers )
	{
		_modifiers.FoodRarityMult *= 0.25;
		_modifiers.FoodPriceMult *= 2.0;
	}

});
