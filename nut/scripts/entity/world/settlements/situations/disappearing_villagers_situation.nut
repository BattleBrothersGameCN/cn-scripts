this.disappearing_villagers_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.disappearing_villagers";
		this.m.Name = "消失的村民";
		this.m.Description = "镇上的居民接连失踪，弄得人人自危。街上能招募的人少了，当地人与陌生人交易时开出的条件也更苛刻。";
		this.m.Icon = "ui/settlement_status/settlement_effect_11.png";
		this.m.Rumors = [
			"听说那边有人失踪，我就取消了%settlement%之行。到目前为止，远离麻烦对我很有帮助！",
			"俺的邻居%randomname%大约一周前去了%settlement%。从那以后就再也没有听到过他的消息。我只希望他别出什么事，你知道，那些强盗和怪物，到处游荡……",
			"邪恶势力在这个世界上很强大。他们躲在树林里，山里，阴影里，时不时地带走一些人，却不留下任何痕迹。眼下%settlement%又出了这种事。"
		];
	}

	function getAddedString( _s )
	{
		return _s + "现在有" + this.m.Name;
	}

	function getRemovedString( _s )
	{
		return _s + "不再有" + this.m.Name;
	}

	function onUpdate( _modifiers )
	{
		_modifiers.BuyPriceMult *= 1.25;
		_modifiers.SellPriceMult *= 0.75;
		_modifiers.RecruitsMult *= 0.5;
	}

});
