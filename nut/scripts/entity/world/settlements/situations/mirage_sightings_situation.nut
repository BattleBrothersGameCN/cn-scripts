this.mirage_sightings_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.mirage_sightings";
		this.m.Name = "目睹海市蜃楼";
		this.m.Description = "酷热让空气阵阵扭曲，许多人都看到了海市蜃楼。据说还有诡异的身影在幻象中蹒跚徘徊。";
		this.m.Icon = "ui/settlement_status/settlement_effect_43.png";
		this.m.Rumors = [
			"我告诉你，一片郁郁葱葱的绿洲，远处的金色屋顶闪闪发光，彩虹色的鸟儿在前方飞翔！我在哪里看到的？嗯，是在去 %settlement% 的路上。我发誓！",
			"有些邪祟既不在夜里降临，也不藏在阴影中。它们偏偏要在正午的烈日下现身。如果你想知道我在说什么，就去 %settlement% 吧。",
			"沙漠中偶尔可以看到海市蜃楼，跟着它走可能会导致比在沙漠中迷路更糟糕的命运。"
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
		_settlement.removeSituationByID("situation.safe_roads");
		_settlement.resetShop();
	}

	function onUpdate( _modifiers )
	{
	}

});
