this.oath_of_endurance_ambition <- this.inherit("scripts/ambitions/oaths/oath_ambition", {
	m = {},
	function create()
	{
		this.oath_ambition.create();
		this.m.ID = "ambition.oath_of_endurance";
		this.m.Duration = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.ButtonText = "恪守小安瑟姆的誓言就是承担起一种无穷无尽的责任。\n让我们立下坚韧誓言，为即将到来的任务做好准备！";
		this.m.TooltipText = "“三三得九，登高方知耐力久。”据说当年小安瑟姆爬上希加利亚山脉最高的峰顶时，他带着他最值得信任的九名追随者。";
		this.m.SuccessText = "[img]gfx/ui/events/event_180.png[/img]{一位著名将军被问到他希望看到哪支军队在他面前部署，他回答道：‘一支不需要呼吸的军队。’任你身手再好，没力气打了，一身本事也只能化作阵阵喘息。这时候，连剑术大师也未必比酒馆里的侍女更有威胁。此刻好好喘口气，稍后才能一剑击中要害。%companyname%已经充分遵循了这个格言！\n\n如今战团胸中燃起了斗志，已准备好立下新的誓言！}";
		this.m.SuccessButtonText = "{为了小安瑟姆！ | 执誓者万岁！ | 给渡誓者以死亡！}";
		this.m.OathName = "坚韧誓言";
		this.m.OathBoonText = "你的所有战团成员每回合额外恢复[color=" + this.Const.UI.Color.PositiveValue + "]+3[/color] 疲劳值。";
		this.m.OathBurdenText = "你在每场战斗中最多出动 [color=" + this.Const.UI.Color.NegativeValue + "]10[/color] 人.";
	}

	function getRenownOnSuccess()
	{
		local additionalRenown = this.getBonusObjectiveProgress() >= this.getBonusObjectiveGoal() ? this.Const.World.Assets.ReputationOnOathBonusObjective : 0;
		return this.Const.World.Assets.ReputationOnOathAmbition + additionalRenown;
	}

	function getRewardTooltip()
	{
		return "誓言目标: 赢得目标的战斗次数(" + this.getBonusObjectiveProgress() + "/" + this.getBonusObjectiveGoal() + ").";
	}

	function getBonusObjectiveProgress()
	{
		return this.World.Statistics.getFlags().getAsInt("OathtakersBattlesWon");
	}

	function getBonusObjectiveGoal()
	{
		if (this.World.Assets.getCombatDifficulty() >= this.Const.Difficulty.Hard)
		{
			return 10;
		}
		else if (this.World.Assets.getCombatDifficulty() >= this.Const.Difficulty.Normal)
		{
			return 9;
		}
		else
		{
			return 8;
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

		if (this.World.Ambitions.getDone() < 3)
		{
			return;
		}

		if (this.World.getPlayerRoster().getSize() < 10)
		{
			return;
		}

		this.m.Score = 1 + this.Math.rand(0, 5) + (this.m.IsDone ? 0 : 10) + this.m.TimesSkipped * 2;
	}

	function onUpdateEffect()
	{
		this.World.Assets.m.BrothersMaxInCombat = 10;
	}

	function onStart()
	{
		local brothers = this.World.getPlayerRoster().getAll();

		foreach( bro in brothers )
		{
			bro.getSkills().add(this.new("scripts/skills/traits/oath_of_endurance_trait"));
		}

		this.World.Statistics.getFlags().set("OathtakersBattlesWon", 0);
		this.World.Assets.resetToDefaults();
		this.World.Assets.updateFormation(true);
	}

	function onReward()
	{
		this.World.Statistics.getFlags().increment("OathsCompleted");
		local brothers = this.World.getPlayerRoster().getAll();

		foreach( bro in brothers )
		{
			bro.getSkills().removeByID("trait.oath_of_endurance");
		}

		this.World.Statistics.getFlags().set("OathtakersBattlesWon", 0);
	}

});
