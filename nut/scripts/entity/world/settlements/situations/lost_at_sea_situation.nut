this.lost_at_sea_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.lost_at_sea";
		this.m.Name = "海上遇难";
		this.m.Description = "一艘渔船在风暴中失踪，船上的渔民也下落不明。如今鲜鱼难得，愿意应募的人也少得很。";
		this.m.Icon = "ui/settlement_status/settlement_effect_18.png";
		this.m.Rumors = [
			"他们出海后再也没有回来……一想到%settlement%那些遇难的可怜人，我就不寒而栗。",
			"%settlement%那帮该死的娘们儿，哭个没完没了。我本想去那儿卖几头猪，结果光听见她们号丧，连个男人的影子都没见着。好像是有条船在海上失踪了。我只好原路返回，一头猪也没卖出去。",
			"出海向来危险，所以我才放弃航海。要我说，幸亏收手得早，不然%settlement%附近失踪的那条船上恐怕就有我一个了。"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 4;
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
		_settlement.resetRoster(true);
	}

	function onUpdate( _modifiers )
	{
		_modifiers.FoodRarityMult *= 0.5;
		_modifiers.FoodPriceMult *= 2.0;
		_modifiers.RecruitsMult *= 0.5;
	}

});
