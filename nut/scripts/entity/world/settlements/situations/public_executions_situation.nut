this.public_executions_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.public_executions";
		this.m.Name = "公开处决";
		this.m.Description = "公开行刑是全家老小都不愿错过的好戏。这时候吃喝应有尽有，不过商贩也可能趁机宰客。";
		this.m.Icon = "ui/settlement_status/settlement_effect_14.png";
		this.m.Rumors = [
			"好多人正往%settlement%赶着看热闹呢！男男女女，连孩子们也在路上，都要去看行刑！",
			"我听说他们在 %settlement% 附近抓了几个强盗，把他们送上了断头台。他们活该，在路上伏击穷人…",
			"咱们穷人如今没什么乐子，能看场绞刑总是好的。入秋以来这儿就没再绞死过人，倒是听%randomname%说，%settlement%那边正要绞人呢。"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 2;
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
		_modifiers.FoodRarityMult *= 1.35;
		_modifiers.FoodPriceMult *= 1.15;
	}

	function onUpdateShopList( _id, _list )
	{
		if (_id == "building.marketplace")
		{
			_list.push({
				R = 50,
				P = 1.0,
				S = "weapons/exesword"
			});
		}
	}

	function onUpdateDraftList( _draftList )
	{
		_draftList.push("executioner_background");
		_draftList.push("executioner_background");
		_draftList.push("executioner_background");
	}

});
