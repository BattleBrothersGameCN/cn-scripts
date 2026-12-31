this.safe_roads_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.safe_roads";
		this.m.Name = "安全道路";
		this.m.Description = "最近通往这里的道路相当安全，这使得许多有利可图的贸易得以进行，定居点也有所繁荣。";
		this.m.Icon = "ui/settlement_status/settlement_effect_06.png";
		this.m.Rumors = [
			"%settlement%附近到处都有巡逻队，看来那帮强盗的日子不好过了。",
			"昨晚刚从 %settlement% 回来。路上看不到强盗，感谢诸神。",
			"这些年我一直劝我堂兄别干拦路抢劫的勾当，早晚没好下场。果然让我说中了，前几天他就在%settlement%附近遭了报应。那儿到处都是民兵。"
		];
		this.m.IsStacking = false;
	}

	function onAdded( _settlement )
	{
		_settlement.removeSituationByID("situation.ambushed_trade_routes");
		_settlement.resetShop();
	}

	function onUpdate( _modifiers )
	{
		_modifiers.PriceMult *= 1.1;
		_modifiers.RarityMult *= 1.1;
	}

});
