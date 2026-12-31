this.good_harvest_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.good_harvest";
		this.m.Name = "五谷丰登";
		this.m.Description = "风调雨顺，庄稼长势极佳。食物供应充足，价格也比平时低。";
		this.m.Icon = "ui/settlement_status/settlement_effect_17.png";
		this.m.Rumors = [
			"如果你需要重新储备食物，去 %settlement%。那些幸运的混蛋今年过了一个丰收的季节。",
			"我从%settlement%过来卖些多收的粮食。诸神眷顾，赐给我们多年来最好的一次收成！",
			"我刚刚了解到，由于丰收，%settlement% 的粮仓和食物贮藏室都堆满了。 "
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 7;
	}

	function getAddedString( _s )
	{
		return _s + "受益于" + this.m.Name;
	}

	function getRemovedString( _s )
	{
		return _s + "不再受益于" + this.m.Name;
	}

	function onAdded( _settlement )
	{
		_settlement.resetShop();
	}

	function onUpdate( _modifiers )
	{
		_modifiers.FoodRarityMult *= 2.0;
		_modifiers.FoodPriceMult *= 0.5;
	}

});
