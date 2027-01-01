this.anatomist_confronts_healer_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Monk = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_confronts_healer";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_20.png[/img]{你进入%townname%，看到一位口齿伶俐的白须长者正帮一户人家给生病的孩子看病。对你而言，这情景并不稀奇。但对解剖学家%anatomist%而言，眼前这事却让他大为光火。他迅速走到路对面的老人身边，你跳到他面前拦住他，感觉他的行为可能会给整个%companyname%带来负面影响。%anatomist%站直了身子。%SPEECH_ON%打扰一下，这个人正在提供错误的医疗建议，我需要纠正他。%SPEECH_OFF%你提醒他要注意本地的风俗习惯，插手这些事情可能会有不智之处，而老人几乎肯定是乡里人的代表。他可能也非常重要，比如监督当地的民兵组织。可解剖学家执意要插手。他一心要把自己的学识当武器使，哪怕搅得当地势力四分五裂也在所不惜。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "去纠正他吧。",
					function getResult( _event )
					{
						if (this.Math.rand(1, 100) <= 50)
						{
							return "B";
						}
						else
						{
							return "C";
						}
					}

				},
				{
					Text = "不值得惹恼当地人。",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Monk != null)
				{
					this.Options.push({
						Text = "%monk%，你能劝劝他吗？",
						function getResult( _event )
						{
							return "E";
						}

					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_17.png[/img]{你沉思了一会儿，决定任由解剖学家为所欲为。你让到一边，转身看事情如何发展，希望这事别再进一步败坏%companyname%的名声——尽管这庸医似乎早就铁了心要这么干了。%anatomist%走到老人身边，他们对视了一会儿，这时几个农民也看了过来。解剖学家蹲了下来，问老人知不知道自己给出的建议是错的。\n\n出人意料的是，老人愿意接受他的建议，两人一起坐下聊了很长时间。镇民们并没有被外来者的意见所冒犯，相反，他们对这些知识充满了好奇。虽然有些琐碎的细节存在争议，但%anatomist%被这番热情打动，随手挥挥手便敷衍过去，甚至撒谎说这些问题在医学界尚无定论。等一切结束时，解剖学家将一些笔记交给老人，村民们也送给他不少吃食和物件表示感谢。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "一切顺利。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "向愿意听取意见的人们提供了医疗建议");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.addXP(100, false);
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+100[/color] 经验值"
				});
				local food;
				local r = this.Math.rand(1, 3);

				if (r == 1)
				{
					food = this.new("scripts/items/supplies/cured_venison_item");
				}
				else if (r == 2)
				{
					food = this.new("scripts/items/supplies/pickled_mushrooms_item");
				}
				else if (r == 3)
				{
					food = this.new("scripts/items/supplies/roots_and_berries_item");
				}

				this.World.Assets.getStash().add(food);
				this.List.push({
					id = 10,
					icon = "ui/items/" + food.getIcon(),
					text = "你获得了" + food.getName()
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_141.png[/img]{你思考了一会儿，最终决定让解剖学家随心所欲。你侧步而退，转身观看着这场闹剧，希望这事别再进一步败坏%companyname%的名声——尽管这些庸医似乎早就铁了心要这么干了。%anatomist%走到老人身边，他们对视了一会儿，一些农民也盯着他们看。解剖学家蹲下来问老人是否意识到他是个江湖骗子。你捂着头。老人站起来，把解剖学家向后推了一下。%SPEECH_ON%你他娘的是谁？满肚子花哨词儿的过路人，嗯？%SPEECH_OFF%解剖学家举起手来，直言自己才智过人，受过良好教育，来自——还没说完，一个农民就上前一拳把他打翻在泥里。%companyname%的成员冲上去保护解剖学家，在混战中又挨了几拳、还了几下，所幸也就到此为止。你让%anatomist%重新加入队伍，并下令大家平静下来，免得让乡亲们见识到%companyname%这帮佣兵动真格的样子。老人点头表示他也不想把民兵叫来掺和。看来大家勉强避过了更加惨烈的斗争。%anatomist%只是看着鼻子里的血，思考是否有人在计算凝固所需的时间。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死的傻瓜。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.worsenMood(1.0, "医疗建议被拒绝了。");

				if (_event.m.Anatomist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.addLightInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Anatomist.getName() + "受到了轻微伤"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 10)
					{
						bro.addLightInjury();
						this.List.push({
							id = 10,
							icon = "ui/icons/days_wounded.png",
							text = bro.getName() + "受到了轻微伤"
						});
					}
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_64.png[/img]{%anatomist%向你走来，想从你身边穿过去，但你伸手挡住了他。你解释说，纠正当地人的习俗和信仰是危险的，而你作为一个佣兵已经不受信任，被看成是不良分子。乡亲们的传统就像一堆干柴，你可不想再往上吹几粒火星。解剖学家抗议，但你并不动摇。如果他想要一直去纠正每一个人的一切，他可以回到他来的学校或大学。最终，%anatomist%默默离开。你回头看镇上那位长者时，恰好看到他咬下一只青蛙的头并把它的血倒入一个碗中进行未来的占卜。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们上路吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.worsenMood(1.0, "没能获得纠正错误医治方法的机会");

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
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_40.png[/img]{当%anatomist%试图绕过你时，僧侣%monk%介入了。他站在解剖学家身边，平静地解释说，就算有人做错了，也不一定非得由外人插手纠正。当众让人下不来台，结果可不只是那个人受到纠正，众人反倒会把挑剔的目光投向出言批评的人。%anatomist%思索了一段时间。%SPEECH_ON%你是在告诉我，这里的错误不在于提供的劣质建议，而在于全镇的人都被谬误蒙蔽得太深，真相一出，只会火上浇油，激起他们去维护自己信奉的谬论？%SPEECH_OFF%僧侣抿起嘴唇耸了耸肩。%SPEECH_ON%是的。%SPEECH_OFF%解剖学家没有进一步反驳，走开了，也许还在琢磨这事背后的某种科学道理。他走后，僧侣摇了摇头。%SPEECH_ON%我只是不想让他犯浑，给%companyname%平添麻烦。%SPEECH_OFF%你深表同意，感谢僧侣替你把话说得这么妥帖。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "谢谢，%monk%。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(0.5, "学到了些与农民打交道的窍门");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.addXP(50, false);
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+50[/color] 经验值"
				});
				_event.m.Monk.improveMood(1.0, "阻止了" + _event.m.Anatomist.getName() + "玷污战团声誉");

				if (_event.m.Monk.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Monk.getMoodState()],
						text = _event.m.Monk.getName() + this.Const.MoodStateEvent[_event.m.Monk.getMoodState()]
					});
				}

				local resolveBoost = this.Math.rand(1, 2);
				_event.m.Monk.getBaseProperties().Bravery += resolveBoost;
				_event.m.Monk.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Monk.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolveBoost + "[/color] 决心"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Monk.getImagePath());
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

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.isSouthern() || t.isMilitary())
			{
				continue;
			}

			if (t.getTile().getDistanceTo(playerTile) <= 3 && t.isAlliedWithPlayer())
			{
				nearTown = true;
				town = t;
				break;
			}
		}

		if (!nearTown)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local anatomistCandidates = [];
		local monkCandidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomistCandidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.monk")
			{
				monkCandidates.push(bro);
			}
		}

		if (monkCandidates.len() > 0)
		{
			this.m.Monk = monkCandidates[this.Math.rand(0, monkCandidates.len() - 1)];
		}

		if (anatomistCandidates.len() > 0)
		{
			this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		}
		else
		{
			return;
		}

		this.m.Town = town;
		this.m.Score = 10;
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
			"monk",
			this.m.Monk != null ? this.m.Monk.getNameOnly() : ""
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Monk = null;
		this.m.Town = null;
	}

});
