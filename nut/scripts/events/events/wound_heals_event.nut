this.wound_heals_event <- this.inherit("scripts/events/event", {
	m = {
		Injured = null
	},
	function create()
	{
		this.m.ID = "event.wound_heals";
		this.m.Title = "露营时……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "{欢迎回来。 | 恢复如初。}",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local bg = _event.m.Injured.getBackground().getID();

				if (bg == "background.monk" || bg == "background.flagellant" || bg == "background.pacified_flagellant" || bg == "background.monk_turned_flagellant" || bg == "background.cultist")
				{
					this.Text = "[img]gfx/ui/events/event_34.png[/img]{你去慰问 %hurtbrother%，他不久前受了重伤，有时候仅仅让他知道有人关心他，就能令他精神振奋。 你原以为他还在养伤，没想到他已经生龙活虎了。伤口愈合得这么快，旁人见了怕是要称之为奇迹。 | %hurtbrother% 在战斗中受伤，你认为最好去看看他怎么样了。 令人惊讶的是，他恢复得相当不错。 他的伤口愈合得如此之快，以至于你差点以为他在没人的时候，接触并使用了黑魔法。 然而周围没有黑魔法的痕迹，只有一个身强体壮、命硬得很的血肉凡人。 | %hurtbrother% 进入了你的帐篷，把他的伤口给你看，伤疤几乎都没有了。 那个狰狞的伤口似乎已经完全愈合了。 这个雇佣兵满脸喜色地看着你。%SPEECH_ON%队长，他们想要干掉我得用出吃奶的力气。%SPEECH_OFF% | %hurtbrother% 进入你的帐篷，给你看了他的一个旧伤，他激动地说。%SPEECH_ON%这还不算奇迹吗？%SPEECH_OFF%伤口几乎完全愈合了。 你告诉他，那是因为他身子骨硬朗，和诸神没什么关系。他摇了摇头。%SPEECH_ON%你需要更多信仰。%SPEECH_OFF% | 你去找 %hurtbrother%。上回见面时，这名佣兵伤得很重，眼下他却兴致高昂。他放下手里正磨着的兵刃，转过身来。%SPEECH_ON%先生，你需要点什么？%SPEECH_OFF%你询问他的伤势，他耸耸肩。%SPEECH_ON%我不容易死。 {我年轻时吃了很多尖尖的橙色食物。 | 我打小就爱吃生菜。想要我的命？哪有那么容易，我可不是任人宰割的……小菜。}%SPEECH_OFF%}";
				}
				else
				{
					this.Text = "[img]gfx/ui/events/event_34.png[/img]{你去慰问 %hurtbrother%，他不久前受了重伤，有时候仅仅让他知道有人关心他，就能令他精神振奋。 你原以为他还在养伤，没想到他已经生龙活虎了。伤口愈合得这么快，旁人见了怕是要称之为奇迹。 | %hurtbrother% 在战斗中受伤，你认为最好去看看他怎么样了。 令人惊讶的是，他恢复得相当不错。 他的伤口愈合得如此之快，以至于你差点以为他在没人的时候，接触并使用了黑魔法。 然而周围没有黑魔法的痕迹，只有一个身强体壮、命硬得很的血肉凡人。 | %hurtbrother% 进入了你的帐篷，把他的伤口给你看，伤疤几乎都没有了。 那个狰狞的伤口似乎已经完全愈合了。 这个雇佣兵满脸喜色地看着你。%SPEECH_ON%队长，他们想要干掉我得用出吃奶的力气。%SPEECH_OFF% | %hurtbrother% 进入你的帐篷，给你看了他的一个旧伤，他激动地说。%SPEECH_ON%这还不算奇迹吗？%SPEECH_OFF%伤口几乎完全愈合了。 你告诉他，那是因为他身子骨硬朗，和诸神没什么关系。 他点头。%SPEECH_ON%是的，我知道。但如果他们也在照顾我，那就太好了。以防万一…%SPEECH_OFF% | 你去找 %hurtbrother%。上回见面时，这名佣兵伤得很重，眼下他却兴致高昂。他放下手里正磨着的兵刃，转过身来。%SPEECH_ON%先生，你需要点什么？%SPEECH_OFF%你询问他的伤势，他耸耸肩。%SPEECH_ON%我不容易死。 {我年轻时吃了很多尖尖的橙色食物。 | 我打小就爱吃生菜。想要我的命？哪有那么容易，我可不是任人宰割的……小菜。}%SPEECH_OFF%}";
				}

				this.Characters.push(_event.m.Injured.getImagePath());
				local injuries = _event.m.Injured.getSkills().query(this.Const.SkillType.TemporaryInjury);
				local injury = injuries[this.Math.rand(0, injuries.len() - 1)];
				this.List = [
					{
						id = 10,
						icon = injury.getIcon(),
						text = _event.m.Injured.getName() + "不再遭受" + injury.getNameOnly()
					}
				];
				injury.removeSelf();
				_event.m.Injured.updateInjuryVisuals();
				_event.m.Injured.getSkills().update();
			}

		});
	}

	function onUpdateScore()
	{
		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() != "background.slave" && bro.getSkills().hasSkillOfType(this.Const.SkillType.TemporaryInjury))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Injured = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hurtbrother",
			this.m.Injured.getName()
		]);
	}

	function onClear()
	{
		this.m.Injured = null;
	}

});
