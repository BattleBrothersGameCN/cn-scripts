this.abducted_children_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.abducted_children";
		this.m.Name = "儿童遭拐";
		this.m.Description = "这座定居点接连有孩子失踪。街头巷尾弥漫着猜疑与恐惧，邻里关系也在日渐恶化。";
		this.m.Icon = "ui/settlement_status/settlement_effect_34.png";
		this.m.Rumors = [
			"听说%settlement%有孩子躺在摇篮里，竟然凭空消失了。想想孩子的爹娘该有多害怕……",
			"我奶奶以前讲过女巫拐走孩子、取他们纯洁鲜血的故事。如今%settlement%真有孩子失踪了，跟故事里一模一样。",
			"千万别和女巫做交易！我有个亲戚住在%settlement%，几年前就和女巫做过一笔交易。现在他家孩子失踪了。"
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

	function onAdded( _settlement )
	{
		_settlement.resetRoster(true);
	}

	function onUpdate( _modifiers )
	{
		_modifiers.BuyPriceMult *= 1.25;
		_modifiers.SellPriceMult *= 0.75;
		_modifiers.RecruitsMult *= 0.5;
	}

});
