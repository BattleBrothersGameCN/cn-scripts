this.raided_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.raided";
		this.m.Name = "被掠夺";
		this.m.Description = "这地方最近被掠夺了！它遭受了破坏，失去了宝贵的货物和补给，许多人因此丧命。";
		this.m.Icon = "ui/settlement_status/settlement_effect_08.png";
		this.m.Rumors = [
			"你也是那帮掠袭者里的？看着像，闻着也像！是你的人洗劫了%settlement%？给我滚，我们这儿可不欢迎你这种人！",
			"从%settlement%逃来的人说，那儿叫人洗劫了个干净。可怜的家伙，可咱们能有什么办法？自己都没剩多少。保护他们是领主的事！",
			"这年头确实不太平啊，佣兵。我刚听说，就在不到两天前，%settlement%遭了洗劫。"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 4;
	}

	function getAddedString( _s )
	{
		return _s + "有" + this.m.Name;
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
		_modifiers.RecruitsMult *= 0.5;
		_modifiers.RarityMult *= 0.5;
	}

});
