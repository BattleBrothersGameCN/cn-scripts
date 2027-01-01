this.warehouse_burned_down_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.warehouse_burned_down";
		this.m.Name = "仓库烧毁";
		this.m.Description = "最近仓库发生的火灾造成了严重的损失。幸免于火灾的货物如今都卖出了高价。";
		this.m.Icon = "ui/settlement_status/settlement_effect_21.png";
		this.m.Rumors = [
			"昨晚看见地平线上的烟了吗？他们说是 %settlement% 的一个大仓库被烧成了平地。",
			"听说在%settlement%纵火烧仓库的家伙被抓了，当场就被吊死在树上。可要重建仓库，花的时间就长多了。"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 5;
	}

	function getAddedString( _s )
	{
		return _s + "发生了" + this.m.Name;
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
		_modifiers.BuyPriceMult *= 1.25;
		_modifiers.SellPriceMult *= 1.05;
		_modifiers.RarityMult *= 0.5;
	}

});
