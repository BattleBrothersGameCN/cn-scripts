this.unhold_attacks_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.unhold_attacks";
		this.m.Name = "巨魔攻击";
		this.m.Description = "这一带有人见过体形巨大的巨魔，也有人听到过它们的动静。镇上的人都不敢离定居点太远。";
		this.m.Icon = "ui/settlement_status/settlement_effect_26.png";
		this.m.Rumors = [
			"有个行商告诉我，从%settlement%过来的路边有些巨大的脚印。我可他娘的一点也不想碰上留下那些脚印的野兽！",
			"前几天我在 %settlement% 时，一群猎人失踪了。他们在追捕某种巨人…",
			"听说过巨魔吗？那种大怪物一脚就能踩扁整辆货车！听说最近有人在%settlement%附近见过它们。"
		];
		this.m.IsStacking = false;
	}

	function getAddedString( _s )
	{
		return _s + "处于" + this.m.Name;
	}

	function getRemovedString( _s )
	{
		return _s + "不再有" + this.m.Name;
	}

	function onAdded( _settlement )
	{
		_settlement.resetShop();
		_settlement.resetRoster(true);
	}

	function onUpdate( _modifiers )
	{
		_modifiers.BuyPriceMult *= 1.1;
		_modifiers.SellPriceMult *= 0.9;
		_modifiers.RarityMult *= 0.9;
		_modifiers.RecruitsMult *= 0.75;
	}

});
