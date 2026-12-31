this.oath_of_valor_ambition <- this.inherit("scripts/ambitions/oaths/oath_ambition", {
	m = {},
	function create()
	{
		this.oath_ambition.create();
		this.m.ID = "ambition.oath_of_valor";
		this.m.Duration = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.ButtonText = "我们必须有勇气面对任何挑战，无论挑战多么艰巨。\n让我们立下英勇誓言，向所有人证明我们的勇敢！";
		this.m.TooltipText = "“危难之际，切记勇气能胜过技巧。单凭勇气固然学不到多少东西，但坚定的决心能让你活下来。能活着上完战场这一课，便是再好不过的结局。”——小安瑟姆";
		this.m.SuccessText = "[img]gfx/ui/events/event_180.png[/img]{一个人不能仅凭技能和能力就获得成功。很多人都知道如何挥舞剑，举起斧头或者放箭。真正塑造一个人的并非武艺，而是他的内心。心中锻出的钢铁，谁也击不垮。即便勇士倒下了，他也将永载史册，受人敬仰，名字在同样勇敢的人们口中代代相传。\n\n如今战团已证明自己意志如钢，准备好立下新的誓言了！}";
		this.m.SuccessButtonText = "{为了小安瑟姆！ | 执誓者万岁！ | 给渡誓者以死亡！}";
		this.m.OathName = "英勇誓言";
		this.m.OathBoonText = "你的战团成员在战斗中永远不会逃跑。";
		this.m.OathBurdenText = "你的所有战团成员获得[color=" + this.Const.UI.Color.NegativeValue + "]-15%[/color] 经验值";
	}

	function getRenownOnSuccess()
	{
		local additionalRenown = this.getBonusObjectiveProgress() >= this.getBonusObjectiveGoal() ? this.Const.World.Assets.ReputationOnOathBonusObjective : 0;
		return this.Const.World.Assets.ReputationOnOathAmbition + additionalRenown;
	}

	function getRewardTooltip()
	{
		return "誓言目标: 以寡敌众赢得目标的战斗次数(" + this.getBonusObjectiveProgress() + "/" + this.getBonusObjectiveGoal() + ").";
	}

	function getBonusObjectiveProgress()
	{
		return this.World.Statistics.getFlags().getAsInt("OathtakersDefeatedOutnumbering");
	}

	function getBonusObjectiveGoal()
	{
		if (this.World.Assets.getCombatDifficulty() >= this.Const.Difficulty.Hard)
		{
			return 5;
		}
		else if (this.World.Assets.getCombatDifficulty() >= this.Const.Difficulty.Normal)
		{
			return 4;
		}
		else
		{
			return 3;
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
			bro.getSkills().add(this.new("scripts/skills/traits/oath_of_valor_trait"));
		}

		this.World.Statistics.getFlags().set("OathtakersDefeatedOutnumbering", 0);
	}

	function onReward()
	{
		this.World.Statistics.getFlags().increment("OathsCompleted");
		local brothers = this.World.getPlayerRoster().getAll();

		foreach( bro in brothers )
		{
			bro.getSkills().removeByID("trait.oath_of_valor");
		}

		this.World.Statistics.getFlags().set("OathtakersDefeatedOutnumbering", 0);
	}

});
