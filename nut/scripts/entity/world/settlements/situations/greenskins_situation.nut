this.greenskins_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.greenskins";
		this.m.Name = "绿皮劫掠";
		this.m.Description = "绿皮在周边地区肆虐。兽人和地精不断袭击偏远的农场，摧毁过往商队，已经害死了许多人。补给日渐短缺，民众陷入绝望。";
		this.m.Icon = "ui/settlement_status/settlement_effect_01.png";
		this.m.Rumors = [
			"我听说卑鄙的绿皮在 %settlement% 到处劫掠！是真的吗？我希望他们不要过来…",
			"你看见傍晚天空中的烟柱了吗？它们从 %settlement% 升起，绿皮在那里焚烧和掠夺乡村。",
			"来，瞧瞧我这只手还剩下什么！前阵子碰上绿皮，手指全没了，这只手也算废了。听说它们又回来了，咱们说话这会儿，它们就在%settlement%附近劫掠呢。"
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
		_settlement.resetShop();
		_settlement.resetRoster(true);
	}

	function onUpdate( _modifiers )
	{
		_modifiers.RarityMult *= 0.75;
		_modifiers.RecruitsMult *= 0.75;
	}

});
