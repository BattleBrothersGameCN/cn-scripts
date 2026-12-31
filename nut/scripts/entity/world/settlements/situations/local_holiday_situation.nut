this.local_holiday_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.local_holiday";
		this.m.Name = "本地节日";
		this.m.Description = "赶上当地过节，人们出手都大方起来。吃喝的时候到了！";
		this.m.Icon = "ui/settlement_status/settlement_effect_22.png";
		this.m.Rumors = [
			"如果你想玩得开心，就去 %settlement% 参加他们的庆祝活动吧！天呐，我真希望我能在那里。",
			"恕我直言，你看着不大爱凑热闹，不过手下的弟兄们兴许想大吃大喝一顿。%settlement%正过节呢，好吃好喝的管够！",
			"%settlement%那帮人正过一年一度的节日呢。我兜里要是有几个克朗，早就去那儿大吃大喝了。朋友，能再请我喝杯啤酒吗？"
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
		_modifiers.SellPriceMult *= 1.05;
		_modifiers.BuyPriceMult *= 0.95;
		_modifiers.FoodRarityMult *= 1.5;
		_modifiers.FoodPriceMult *= 0.9;
	}

});
