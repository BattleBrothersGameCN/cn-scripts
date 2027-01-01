this.anatomist_vs_asthmatic_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Asthmatic = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_vs_asthmatic";
		this.m.Title = "露营时……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你走近时，解剖学家%anatomist%正在和%asthmatic%说话。后者连喘气这样简单的事都做不好，是出了名的。像是得了暗号似的，他恰在此时走过来求你一件事。他说解剖学家有可能治愈他的肺部。%anatomist%点点头。%SPEECH_ON%这只是一个小手术，虽然会痛，但这个勇敢的实验对象——抱歉，这个勇敢的动物——天哪，对不起，这个勇敢的病人已经准备好充分接受挑战了。只要你说好，我就可以开始，并在短时间内完成。%SPEECH_OFF%你不确定这件事情是否可行，但要是%asthmatic%半夜能别再喘得像只快被活活掐死的兔子，那就太好了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "去做吧，但要小心。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				},
				{
					Text = "去做吧，有必要的话，什么手段都可以用。",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "不，我不会拿他的命冒这个险。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Asthmatic.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你同意了这个手术，之后那两个人就消失了一段时间。不久后，从前喘起气来活像被踩了一脚的死狗的%asthmatic%走过来，露出了灿烂的笑容。他站得笔直，挺胸抬头，深深地吸了一口气，身体像蟾蜍一样膨胀，脸颊鼓起，然后他慢慢地呼出气来，没发出一丝喘鸣，喉咙也没半点不适，脸也没有变红，手臂放松了，但他并没有头晕。%SPEECH_ON%那个解剖学家真的把我修补得好极了，他简直就是个奇迹。%SPEECH_OFF%那个人转过身来，露出身上一排孔洞，随着他的呼吸一张一合。%anatomist%一边擦拭一件古怪的金属器具，一边走了过来。他摇了摇头。%SPEECH_ON%就目前的结果而言，至少咱俩有一个人是满意的。%SPEECH_OFF%你不知道解剖学家为何不高兴，不过你瞥见他的一本书上记载着用手术刀和勺子摘除肺脏的手术。他肯定没对%asthmatic%这么干吧。肯定没有。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "肯定没有吧……",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Asthmatic.getSkills().removeByID("trait.asthmatic");
				this.List.push({
					id = 10,
					icon = "ui/traits/trait_icon_22.png",
					text = _event.m.Asthmatic.getName() + "不再有哮喘。"
				});
				_event.m.Asthmatic.addHeavyInjury();
				this.List.push({
					id = 11,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Asthmatic.getName() + "遭受重伤"
				});
				_event.m.Asthmatic.improveMood(1.0, "不再有哮喘。");

				if (_event.m.Anatomist.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 11,
						icon = this.Const.MoodStateIcon[_event.m.Asthmatic.getMoodState()],
						text = _event.m.Asthmatic.getName() + this.Const.MoodStateEvent[_event.m.Asthmatic.getMoodState()]
					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Asthmatic.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你同意动手术。%asthmatic%转身刚把话告诉解剖学家，对方立刻把一根金属尖刺深深扎进他胸口。他疼得龇牙咧嘴，惨叫一声，手指蜷起，仿佛要把疼痛本身攥在手里。他踉跄着后退，%anatomist%却像攥着匕首一样握着那件器具。解剖学家上前一步正要再扎，你赶紧跳过去拦住他。他困惑地看着你。%SPEECH_ON%这是手术的一部分，你不明白吗？我还得继续穿刺。我们还要在他身上再开八个孔。%SPEECH_OFF%%asthmatic%扯着嗓子惨叫，抗议起这套疗法来可顾不上什么体面了。你告诉解剖学家到此为止。他叹了口气，放下器具。%SPEECH_ON%凡是要紧的事都离不开痛苦，佣兵。你砍下人头去换克朗也好，我寻求治病的良方也罢，都是如此。倘若痛苦无关紧要，我们又怎会各凭手段去打破自然的秩序呢？%SPEECH_OFF%你叫他闭嘴，说已经结束了。他叹着气走了，一边走一边用破布擦拭器具。%asthmatic%喘着粗气，感谢你出手相救。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "先歇一阵子吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local injury = _event.m.Asthmatic.addInjury([
					{
						ID = "injury.pierced_lung",
						Threshold = 0.0,
						Script = "injury/pierced_lung_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Asthmatic.getName() + " 遭受 " + injury.getNameOnly()
				});
				_event.m.Asthmatic.worsenMood(0.5, "被疯子弄伤了");

				if (_event.m.Asthmatic.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 11,
						icon = this.Const.MoodStateIcon[_event.m.Asthmatic.getMoodState()],
						text = _event.m.Asthmatic.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.worsenMood(1.0, "被剥夺了研究机会");

				if (_event.m.Anatomist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 11,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Asthmatic.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你想，不如干脆豁出去，试试实验性的疗法吧。%asthmatic%同意了。%SPEECH_ON%既然要挨疼，那就让这疼挨得值些。%SPEECH_OFF%两个人走进帐篷后，你考虑着要不要看一看。转念一想，不管他们要干什么，你多半都看不下去，也不想光是站在那儿就扰了解剖学家的工作。虽然如此，两个人很快就重新出现了。%asthmatic%站直了身子，深吸一口气，又一口气顺畅地吐尽。%SPEECH_ON%我从没感觉过这么舒服。%SPEECH_OFF%他说，然后握了握%anatomist%的手。病好了的佣兵转身离去。%anatomist%擦净双手。%SPEECH_ON%不幸的是，出现了一些并发症。让我看看，都出了些什么事……%SPEECH_OFF%解剖学家展开一卷匆忙写下的笔记，其中一些笔记上沾满了血。你读到了……}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "噢。噢，不。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Asthmatic.getSkills().removeByID("trait.asthmatic");
				this.List.push({
					id = 10,
					icon = "ui/traits/trait_icon_22.png",
					text = _event.m.Asthmatic.getName() + "不再有哮喘。"
				});
				local trait = this.new("scripts/skills/traits/iron_lungs_trait");
				_event.m.Asthmatic.getSkills().add(trait);
				this.List.push({
					id = 11,
					icon = trait.getIcon(),
					text = _event.m.Asthmatic.getName() + "获得铁肺。"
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

					if (!_event.m.Asthmatic.getSkills().hasSkill(trait.getID()))
					{
						_event.m.Asthmatic.getSkills().add(trait);
						this.List.push({
							id = 12,
							icon = trait.getIcon(),
							text = _event.m.Asthmatic.getName() + "获得了" + trait.getName()
						});
						num_new_traits = num_new_traits - 1;
					}
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Asthmatic.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你回绝了%anatomist%。解剖学家抿起嘴，拿出一套学究的说辞，大谈医学和科学的价值。你也给他讲了讲一个佣兵的价值，前提是这佣兵的肺还没让哪个蠢货瞎摆弄过。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "行了行了，抱着你的课本哭去吧。",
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
		local asthmaticCandidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomistCandidates.push(bro);
			}
			else if (bro.getBackground().getID() != "background.anatomist" && bro.getSkills().hasSkill("trait.asthmatic"))
			{
				asthmaticCandidates.push(bro);
			}
		}

		if (asthmaticCandidates.len() == 0 || anatomistCandidates.len() == 0)
		{
			return;
		}

		this.m.Asthmatic = asthmaticCandidates[this.Math.rand(0, asthmaticCandidates.len() - 1)];
		this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		this.m.Score = 5 * asthmaticCandidates.len();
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
			"asthmatic",
			this.m.Asthmatic.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Asthmatic = null;
	}

});
