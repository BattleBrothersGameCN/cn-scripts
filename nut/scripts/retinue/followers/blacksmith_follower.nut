this.blacksmith_follower <- this.inherit("scripts/retinue/follower", {
	m = {},
	function create()
	{
		this.follower.create();
		this.m.ID = "follower.blacksmith";
		this.m.Name = "铁匠";
		this.m.Description = "佣兵弄坏自己的武器铠甲倒很在行，说到保养却全是外行。铁匠可以高效快速地完成这些繁琐工作，甚至能修复一些本要报废的装备。";
		this.m.Image = "ui/campfire/blacksmith_01";
		this.m.Cost = 3000;
		this.m.Effects = [
			"回收队员身上穿戴的所有装备，包括损坏的装备和因队员阵亡而遗失的装备",
			"提升20%的修理速度。",
			"工具消耗减少20%"
		];
		this.m.Requirements = [
			{
				IsSatisfied = false,
				Text = ""
			}
		];
	}

	function onUpdate()
	{
		this.World.Assets.m.RepairSpeedMult *= 1.2;
		this.World.Assets.m.ArmorPartsPerArmor *= 0.8;
		this.World.Assets.m.IsBlacksmithed = true;
	}

	function onEvaluate()
	{
		this.m.Requirements[0].Text = "在城镇的铁匠处修复" + this.Math.min(5, this.World.Statistics.getFlags().getAsInt("ItemsRepaired")) + "/5件物品。";

		if (this.World.Statistics.getFlags().getAsInt("ItemsRepaired") >= 5)
		{
			this.m.Requirements[0].IsSatisfied = true;
		}
	}

});
