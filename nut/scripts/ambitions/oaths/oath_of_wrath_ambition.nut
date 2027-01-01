this.oath_of_wrath_ambition <- this.inherit("scripts/ambitions/oaths/oath_ambition", {
	m = {},
	function create()
	{
		this.oath_ambition.create();
		this.m.ID = "ambition.oath_of_wrath";
		this.m.Duration = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.ButtonText = "在战斗中，没有比懦弱更致命的错误。\n让我们立下愤怒誓言，让敌人尝尝被彻底击溃的滋味！";
		this.m.TooltipText = "小安瑟姆写过许多近战手册，其中最受欢迎的几本力主挥起双手武器，抛开战术。这些书页上斑斑点点，尽是干涸的血迹。";
		this.m.SuccessText = "[img]gfx/ui/events/event_180.png[/img]在生死战中，只有一种方法可以保证胜利：彻底的歼灭。要大开杀戒，首选自然是双手武器。%companyname%的兄弟们扑向愤怒誓言，犹如飞蛾扑向铁匠刚从炭火中夹出的通红铁坯。铁匠活像个发狂的刽子手，举着锤子，要把炽亮的边缘锻平，打造成一件杀人利器。他把铁坯翻过来一看，这大块头常人哪里使得动？可只要交到合适的人手里，就足以把人一劈两半。于是，%companyname%抛开防御，张开双臂迎接血战。\n\n饮饱鲜血、泄尽怒火，%companyname%已经准备好接受他们的下一个誓言！";
		this.m.SuccessButtonText = "{为了小安瑟姆！ | 执誓者万岁！ | 给渡誓者以死亡！}";
		this.m.OathName = "愤怒誓言";
		this.m.OathBoonText = "你的所有战团成员获得[color=" + this.Const.UI.Color.PositiveValue + "]+15%[/color] 命中率加成（使用双手近战武器或双手持握单手近战武器时）。只要武器允许，所有击杀都将是必死击杀。";
		this.m.OathBurdenText = "你的所有战团成员获得[color=" + this.Const.UI.Color.NegativeValue + "]-5[/color] 近战防御和 [color=" + this.Const.UI.Color.NegativeValue + "]-10[/color] 远程防御。";
	}

	function getRenownOnSuccess()
	{
		local additionalRenown = this.getBonusObjectiveProgress() >= this.getBonusObjectiveGoal() ? this.Const.World.Assets.ReputationOnOathBonusObjective : 0;
		return this.Const.World.Assets.ReputationOnOathAmbition + additionalRenown;
	}

	function getRewardTooltip()
	{
		return "誓言目标: 击杀目标的敌人数目(" + this.getBonusObjectiveProgress() + "/" + this.getBonusObjectiveGoal() + ").";
	}

	function getBonusObjectiveProgress()
	{
		return this.World.Statistics.getFlags().getAsInt("OathtakersWrathSlain");
	}

	function getBonusObjectiveGoal()
	{
		if (this.World.Assets.getCombatDifficulty() >= this.Const.Difficulty.Hard)
		{
			return 100;
		}
		else if (this.World.Assets.getCombatDifficulty() >= this.Const.Difficulty.Normal)
		{
			return 75;
		}
		else
		{
			return 50;
		}
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.paladins")
		{
			return;
		}

		this.m.Score = 1 + this.Math.rand(0, 5) + (this.m.IsDone ? 0 : 10) + this.m.TimesSkipped * 2;
	}

	function onStart()
	{
		local brothers = this.World.getPlayerRoster().getAll();

		foreach( bro in brothers )
		{
			bro.getSkills().add(this.new("scripts/skills/traits/oath_of_wrath_trait"));
		}

		this.World.Statistics.getFlags().set("OathtakersWrathSlain", 0);
	}

	function onReward()
	{
		this.World.Statistics.getFlags().increment("OathsCompleted");
		local brothers = this.World.getPlayerRoster().getAll();

		foreach( bro in brothers )
		{
			bro.getSkills().removeByID("trait.oath_of_wrath");
		}

		this.World.Statistics.getFlags().set("OathtakersWrathSlain", 0);
	}

});
