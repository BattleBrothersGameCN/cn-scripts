this.anatomist_vs_ailing_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Ailing = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_vs_ailing";
		this.m.Title = "露营时……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{体虚多病的佣兵%ailing%蜷着身子，盯着篝火。他已经病了一段时间，看起来情况并没有好转。不过，解剖学家%anatomist%说自己兴许能给他配出一种药剂，让他喝下去强身治病。%SPEECH_ON%我亲眼见过这种药奏效，好多回了。眼下只有一个问题，这一带不出产所需的药材。不过我读过不少相关的书，要找合适的替代品易如反掌。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "去治疗他的疾病。",
					function getResult( _event )
					{
						local outcome = this.Math.rand(1, 100);

						if (outcome <= 33)
						{
							return "B";
						}
						else if (outcome <= 66)
						{
							return "C";
						}
						else
						{
							return "D";
						}
					}

				},
				{
					Text = "不，这听起来一点都不安全。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Ailing.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你让%anatomist%去做他的工作，不管那是什么。解剖学家和%ailing%消失在帐篷里一段时间。当战团准备继续前进时，%ailing%已经判若两人。他精神焕发，步履轻快。%anatomist%一边出来，一边往本子上记着什么。%SPEECH_ON%结果很好，真的很好。%SPEECH_OFF%你好奇地问他到底做了什么。他回过神来，瞪着你，然后把笔记本转开，不让你看。他继续自言自语。%SPEECH_ON%效果最佳？不，可不能写最佳。他说不定还会出现一些，怎么说呢，有点出人意料的反应。%SPEECH_OFF%嗯。希望%ailing%只是被治愈了，就这样吧。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那就继续上路吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Ailing.getSkills().removeByID("trait.ailing");
				this.List = [
					{
						id = 10,
						icon = "ui/traits/trait_icon_59.png",
						text = _event.m.Ailing.getName() + "不再虚弱。"
					}
				];
				local healthBoost = this.Math.rand(2, 4);
				_event.m.Ailing.getBaseProperties().Hitpoints += healthBoost;
				_event.m.Ailing.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/health.png",
					text = _event.m.Ailing.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + healthBoost + "[/color] 生命值"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Ailing.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你准许%anatomist%动手。他和%ailing%离开众人，一起进了帐篷。几个小时过去了，战团也快该上路了。你走过去进了帐篷，%ailing%躺在铺位上，手臂交叉在头上，双膝屈起。他满身是汗，不停地左右扭头，%anatomist%在他身边做笔记。%SPEECH_ON%看起来手术并没有像预期的那样顺利，但是即使是意外结果也能包含重要的信息。%SPEECH_OFF%你愤怒地问这个人能不能活下来，解剖学家点点头。%SPEECH_ON%他也许会产生一阵子妄想，但到头来，依然会是只喘着气的动物——抱歉，是个喘着气的人。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那我们上路吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Ailing.getSkills().removeByID("trait.ailing");
				this.List.push({
					id = 10,
					icon = "ui/traits/trait_icon_59.png",
					text = _event.m.Ailing.getName() + "不再虚弱。"
				});

				if (!_event.m.Ailing.getSkills().hasSkill("trait.paranoid"))
				{
					local trait = this.new("scripts/skills/traits/paranoid_trait");
					_event.m.Ailing.getSkills().add(trait);
					this.List.push({
						id = 10,
						icon = trait.getIcon(),
						text = _event.m.Ailing.getName() + "成为了偏执狂。"
					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Ailing.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你决定任由解剖学家进行操作，希望%ailing%能迅速恢复。眼看到了战团该上路的时候，%anatomist%还没有走出帐篷。你过去偷看。\n\n你发现解剖学家坐在旁边的凳子上。他一条胳膊搭在桌上，手里奋笔疾书。他的另一只手松弛在两腿之间，拇指和手指时而按在一起，做着奇怪的捏合手势，似乎在掐算时间。你的目光转向%ailing%，他正坐在床上，腿伸出床沿，脚踩在地上。他抬起头看着你。%SPEECH_ON%嗨，队长，我现在感觉好多了，非常非常好。准备好……征服世界了。%SPEECH_OFF%他一跃而起，猛击胸口，但声音并没有提高。%SPEECH_ON%我们继续上路吧？%SPEECH_OFF%他走出帐篷，帐帘刚一落下，%anatomist%就停了笔，放下鹅毛笔。他点点头。%SPEECH_ON%手术很成功。他已经不再生病了。他痊愈了，还不止如此。%SPEECH_OFF%还不止如此？这可不是你眼下想听到的话。你得留意着这人，看看他身上究竟发生了什么变化。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "解剖学家，别再做实验了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Ailing.getSkills().removeByID("trait.ailing");
				this.List.push({
					id = 10,
					icon = "ui/traits/trait_icon_59.png",
					text = _event.m.Ailing.getName() + "不再虚弱。"
				});
				local new_traits = [
					"scripts/skills/traits/bloodthirsty_trait",
					"scripts/skills/traits/brute_trait",
					"scripts/skills/traits/cocky_trait",
					"scripts/skills/traits/deathwish_trait",
					"scripts/skills/traits/dumb_trait",
					"scripts/skills/traits/gluttonous_trait",
					"scripts/skills/traits/impatient_trait",
					"scripts/skills/traits/irrational_trait",
					"scripts/skills/traits/paranoid_trait",
					"scripts/skills/traits/spartan_trait",
					"scripts/skills/traits/superstitious_trait"
				];
				local num_new_traits = 2;

				while (num_new_traits > 0 && new_traits.len() > 0)
				{
					local trait = this.new(new_traits.remove(this.Math.rand(0, new_traits.len() - 1)));

					if (!_event.m.Ailing.getSkills().hasSkill(trait.getID()))
					{
						_event.m.Ailing.getSkills().add(trait);
						this.List.push({
							id = 10,
							icon = trait.getIcon(),
							text = _event.m.Ailing.getName() + "获得了" + trait.getName()
						});
						num_new_traits = num_new_traits - 1;
					}
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Ailing.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你回绝了%anatomist%。%ailing%身子骨够硬，自己就能好起来。解剖学家叹了口气。你觉得他没打算真帮这个佣兵，只是想拿他做实验。%SPEECH_ON%伟大的进步只能伴随着巨大的风险而来，队长。%SPEECH_OFF%他丢下这句话就走了，边走边用鹅毛笔从一本大部头里划掉了一个名字。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我这拳头倒是马上就要挺进你的……",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.worsenMood(1.0, "被剥夺了研究机会");

				if (_event.m.Anatomist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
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
		local anatomistCandidates = [];
		local ailingCandidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomistCandidates.push(bro);
			}
			else if (bro.getBackground().getID() != "background.anatomist" && bro.getSkills().hasSkill("trait.ailing"))
			{
				ailingCandidates.push(bro);
			}
		}

		if (ailingCandidates.len() == 0 || anatomistCandidates.len() == 0)
		{
			return;
		}

		this.m.Ailing = ailingCandidates[this.Math.rand(0, ailingCandidates.len() - 1)];
		this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		this.m.Score = 5 * ailingCandidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"anatomist",
			this.m.Anatomist.getNameOnly()
		]);
		_vars.push([
			"ailing",
			this.m.Ailing.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Ailing = null;
	}

});
