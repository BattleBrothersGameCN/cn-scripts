this.anatomist_helps_blighted_guy_2_event <- this.inherit("scripts/events/event", {
	m = {
		MilitiaCaptain = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_helps_blighted_guy_2";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_58.png[/img]{那个据说染了瘟疫、真的被解剖学家们从坟墓里救出来的人走上前来。他看上去比以往任何时候都要好。他向解剖学家们道谢，他们却爱搭不理。看来他们还是对生病的他更感兴趣，东戳戳西捅捅就能研究他的病。他们嘴上不说，心里只怕还有点盼着他真病死，那样能学到的就更多了。看到这一切，那个人就转向你。%SPEECH_ON%这份恩情我铭记在心，至少希望你知道。你不知道那帮想活埋我的人让我吃了多少苦头。依我看，他们明知道我没染上什么瘟疫，就是想霸占我的家产。我以前是当地的民兵队长，坐上那个位子，免不了遭人嫉妒，招人算计。%SPEECH_OFF%他揉了揉后脑勺，干脆直说了。%SPEECH_ON%那帮掘墓的把我的家当洗劫一空，我什么都没了，活着和死了也没两样。所以，唉，我就是想说，能跟着你打仗，在这儿另谋条生路，我很高兴。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "很高兴你感觉好些了，%militiacaptain%。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.MilitiaCaptain.getImagePath());
				local bg = this.new("scripts/skills/backgrounds/militia_background");
				bg.m.IsNew = false;
				_event.m.MilitiaCaptain.getSkills().removeByID("background.vagabond");
				_event.m.MilitiaCaptain.getSkills().add(bg);
				_event.m.MilitiaCaptain.getBackground().m.RawDescription = "你发现%name%因染上怪病正遭人活埋。解剖学家们对他颇感兴趣，便救下他，一直照料到他康复。如今，他靠着当年让自己坐上卫队长位子的那身本事为你而战。";
				_event.m.MilitiaCaptain.getBackground().buildDescription(true);
				_event.m.MilitiaCaptain.improveMood(1.0, "身上的疫病痊愈了");

				if (_event.m.MilitiaCaptain.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.MilitiaCaptain.getMoodState()],
						text = _event.m.MilitiaCaptain.getName() + this.Const.MoodStateEvent[_event.m.MilitiaCaptain.getMoodState()]
					});
				}

				_event.m.MilitiaCaptain.getBaseProperties().MeleeDefense += 4;
				_event.m.MilitiaCaptain.getBaseProperties().RangedDefense += 4;
				_event.m.MilitiaCaptain.getBaseProperties().MeleeSkill += 8;
				_event.m.MilitiaCaptain.getBaseProperties().RangedSkill += 7;
				_event.m.MilitiaCaptain.getBaseProperties().Stamina += 3;
				_event.m.MilitiaCaptain.getBaseProperties().Initiative += 6;
				_event.m.MilitiaCaptain.getBaseProperties().Bravery += 12;
				_event.m.MilitiaCaptain.getBaseProperties().Hitpoints += 5;
				_event.m.MilitiaCaptain.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/melee_defense.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+4[/color] 近战防御"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/ranged_defense.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+4[/color] 远程防御"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/melee_skill.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+8[/color] 近战技能"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/ranged_skill.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+7[/color] 远程技能"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/fatigue.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+3[/color] 点疲劳值上限"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+6[/color]主动值"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+12[/color] 决心"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/health.png",
					text = _event.m.MilitiaCaptain.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+5[/color] 生命值"
				});
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.anatomists")
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidate;

		foreach( bro in brothers )
		{
			if (!bro.getSkills().hasSkillOfType(this.Const.SkillType.TemporaryInjury) && !bro.getSkills().hasSkillOfType(this.Const.SkillType.SemiInjury) && bro.getDaysWithCompany() >= 5 && bro.getFlags().get("IsMilitiaCaptain"))
			{
				candidate = bro;
				break;
			}
		}

		if (candidate == null)
		{
			return;
		}

		this.m.MilitiaCaptain = candidate;
		this.m.Score = 20;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"militiacaptain",
			this.m.MilitiaCaptain.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.MilitiaCaptain = null;
	}

});
