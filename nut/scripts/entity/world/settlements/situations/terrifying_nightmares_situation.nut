this.terrifying_nightmares_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.terrifying_nightmares";
		this.m.Name = "可怕的噩梦";
		this.m.Description = "这个定居点的居民受到噩梦的恐吓。为了安全起见，许多人宁愿整夜保持清醒。";
		this.m.Icon = "ui/settlement_status/settlement_effect_25.png";
		this.m.Rumors = [
			"前几天我路过%settlement%，那儿有点不对劲。人人脸色苍白，两眼无神，走路都打晃，像是整整一星期没合过眼！",
			"我刚收到我在 %settlement% 的姑姑的一封信，信中说整个城市都在做可怕的噩梦。我不知道，她总是小题大做。",
			"要想睡个好觉，白天卖力干活，晚上来一品脱啤酒就成！说起来，真该把这法子告诉%settlement%的人，听说他们全镇都睡不好觉。"
		];
	}

	function getAddedString( _s )
	{
		return _s + "遭受" + this.m.Name;
	}

	function getRemovedString( _s )
	{
		return _s + "不再遭受" + this.m.Name;
	}

	function onUpdate( _modifiers )
	{
		_modifiers.RecruitsMult *= 0.75;
	}

});
