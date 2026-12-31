this.short_on_food_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.short_on_food";
		this.m.Name = "食物短缺";
		this.m.Description = "最近的事件使这个地方缺少食物。由于人们处于饥饿的边缘，食物很难得到，价格也在上涨。";
		this.m.Icon = "ui/settlement_status/settlement_effect_04.png";
		this.m.Rumors = [
			"我听说 %settlement% 的男男女女都在挨饿，除了土什么都没得吃。我想我再也不会抱怨我的霉粮汤了！",
			"今天刚有个农夫从%settlement%过来，说那边牛被宰了，地被烧了，粮仓也空了。他自己就瘦得跟具活骷髅似的！"
		];
		this.m.IsStacking = false;
	}

	function getAddedString( _s )
	{
		return _s + "现在有" + this.m.Name;
	}

	function getRemovedString( _s )
	{
		return _s + "不再有" + this.m.Name;
	}

	function onAdded( _settlement )
	{
		_settlement.resetShop();
	}

	function onUpdate( _modifiers )
	{
		_modifiers.FoodRarityMult *= 0.5;
		_modifiers.FoodPriceMult *= 3.0;
	}

});
