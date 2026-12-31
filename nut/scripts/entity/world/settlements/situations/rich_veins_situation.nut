this.rich_veins_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.rich_veins";
		this.m.Name = "富集矿脉";
		this.m.Description = "某个幸运的矿工找到了一条储量尤其丰富的矿脉！在开采殆尽前，矿产和金属的产量将大幅增加，但定居点的物价也因此而上涨。";
		this.m.Icon = "ui/settlement_status/settlement_effect_33.png";
		this.m.Rumors = [
			"他们在%settlement%挖到一条大富矿脉。我也下了几十年矿，到头来就落了个咳嗽的老毛病。",
			"%settlement%那群走运的混蛋挖到了新矿脉。挖出来的矿石多得连商队都来不及运！",
			"听说%settlement%的矿山最近产量高得惊人。要是你做买卖，这可是个赚钱的好机会。"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 4;
	}

	function getAddedString( _s )
	{
		return _s + "有" + this.m.Name;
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
		_modifiers.SellPriceMult *= 1.1;
		_modifiers.BuyPriceMult *= 1.1;
		_modifiers.MineralRarityMult = 1.5;
	}

});
