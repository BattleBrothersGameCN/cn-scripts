this.scavenger_follower <- this.inherit("scripts/retinue/follower", {
	m = {},
	function create()
	{
		this.follower.create();
		this.m.ID = "follower.scavenger";
		this.m.Name = "拾荒者";
		this.m.Description = "这孩子也许是某个弟兄的儿子，也许是你一时心软收留的流浪儿。每次打完仗，拾荒者都靠捡回来的零碎东西为战团出一份力。";
		this.m.Image = "ui/campfire/scavenger_01";
		this.m.Cost = 3000;
		this.m.Effects = [
			"回收一部分你在战斗中使用的弹药",
			"从你在战斗中摧毁的盔甲上回收工具和补给"
		];
		this.m.Requirements = [
			{
				IsSatisfied = false,
				Text = "心存怜悯"
			}
		];
	}

	function onUpdate()
	{
		this.World.Assets.m.IsRecoveringAmmo = true;
		this.World.Assets.m.IsRecoveringArmor = true;
	}

	function onEvaluate()
	{
		this.m.Requirements[0].IsSatisfied = true;
	}

});
