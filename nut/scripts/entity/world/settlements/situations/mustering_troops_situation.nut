this.mustering_troops_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.mustering_troops";
		this.m.Name = "集合部队";
		this.m.Description = "这座定居点奉命征兵。装备和新兵都很紧缺，来这里卖武器和盔甲倒能赚笔快钱。";
		this.m.Icon = "ui/settlement_status/settlement_effect_35.png";
		this.m.Rumors = [
			"又有个该死的贵族在%settlement%抓年轻人当壮丁了。唉，我干吗跟你说这些，佣兵？你也好不到哪儿去！",
			"我要是个商人，手上有一整车武器和盔甲，我准知道上哪儿卖。%settlement%正在征兵，肯定愿意出高价。唉，可惜我既不是商人，手上也没武器。",
			"我只是路过。刚在%settlement%躲过抓壮丁，差一点就让人拉去给什么领主卖命了。我说免了吧，没门儿！说完就溜了。我打算再往南走走，碰碰运气。"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 4;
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
		_settlement.resetRoster(false);
	}

	function onUpdate( _modifiers )
	{
		_modifiers.PriceMult *= 1.25;
		_modifiers.RecruitsMult *= 0.5;
		_modifiers.RarityMult *= 0.5;
	}

});
