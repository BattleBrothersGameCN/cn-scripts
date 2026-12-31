this.slave_revolt_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.slave_revolt";
		this.m.Name = "奴隶起义";
		this.m.Description = "城邦的奴隶阶层负债者拿起武器，起来反抗主人了！如今负债者很难招到，市面上的武器和盔甲也已被抢购一空。";
		this.m.Icon = "ui/settlement_status/settlement_effect_40.png";
		this.m.Rumors = [
			"%settlement%的奴隶抄起家伙当了强盗，专干拦路抢劫的勾当。我是说那些无垢者，还是叫别的什么来着。像你这样的佣兵，过去准能找到活儿干。",
			"有消息说 %settlement% 的奴隶们正在反抗。一场像样的起义可以推翻他们整个城市，我希望是这样。"
		];
		this.m.IsStacking = false;
	}

	function getAddedString( _s )
	{
		return _s + "有一个" + this.m.Name;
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
		_modifiers.RecruitsMult *= 0.75;
		_modifiers.RarityMult *= 0.5;
	}

	function onUpdateDraftList( _draftList )
	{
		for( local i = _draftList.len() - 1; i >= 0; i = --i )
		{
			if (_draftList[i] == "slave_background" || _draftList[i] == "slave_southern_background")
			{
				_draftList.remove(i);
			}
		}
	}

});
