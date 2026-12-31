this.sickness_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.sickness";
		this.m.Name = "疾病";
		this.m.Description = "疫病使这里许多居民病倒了。可招募的人手减少，食物和医疗用品也很紧缺。";
		this.m.Icon = "ui/settlement_status/settlement_effect_23.png";
		this.m.Rumors = [
			"可别靠近%settlement%！那座倒霉的小镇闹了疫病，人正一批批地死去……",
			"前阵子有些人从%settlement%来到我们这儿，我们只好在城门口把他们打发走。谁都知道那座倒霉的镇子正在闹恶疫。",
			"喜欢我的草药项链吗？它保护我免受最严重的恶疾的侵袭。你最好也买一个，如果你打算去 %settlement%。"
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
		_settlement.resetRoster(true);
	}

	function onUpdate( _modifiers )
	{
		_modifiers.FoodPriceMult *= 2.0;
		_modifiers.MedicalPriceMult *= 3.0;
		_modifiers.RecruitsMult *= 0.25;
	}

});
