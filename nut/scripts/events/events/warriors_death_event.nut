this.warriors_death_event <- this.inherit("scripts/events/event", {
	m = {
		Gravedigger = null,
		Casualty = null
	},
	function create()
	{
		this.m.ID = "event.warriors_death";
		this.m.Title = "战斗之后……";
		this.m.Cooldown = 200.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_87.png[/img]战斗结束，你环顾四周，一片狼藉。%deadbrother% 仰卧在地上，眼睛呆滞地盯着天空。 其他兄弟的尸身散落在战场各处。他们血肉模糊，筋断骨折，支离破碎，很快就要腐烂。所有人都落得这般凄惨的下场。苍蝇已经聚了过来，像一颗颗四下乱窜的黑痣，点缀着死者的躯体。它们肆无忌惮地在冰冷的皮肤上交配，又忙着把下一代埋进尚有余温的血肉里。%randombrother% 走上前问你，那些尸体怎么办。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "别管尸体了。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "让我们给这些死者最后的体面！",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Gravedigger != null)
				{
					this.Options.push({
						Text = "让掘墓人 %gravedigger% 来处理。",
						function getResult( _event )
						{
							return "E";
						}

					});
				}
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_87.png[/img]你抬头看看天空。 乌鸦和大鸦在头顶盘旋。它们呱呱尖叫，争吵不休，等着你离开。你收剑入鞘，朝战场点了点头。%SPEECH_ON%收拾战利品，然后把死人留给鸟。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "毕竟，这是一个饥饿的世界。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local r;
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					local chance = 25;

					if (bro.getBackground().getID() == "background.monk")
					{
						chance = 100;
					}
					else if (bro.getSkills().hasSkill("trait.fainthearted") || bro.getSkills().hasSkill("trait.craven") || bro.getSkills().hasSkill("trait.dastard") || bro.getSkills().hasSkill("trait.pessimist") || bro.getSkills().hasSkill("trait.superstitious") || bro.getSkills().hasSkill("trait.insecure") || bro.getSkills().hasSkill("trait.disloyal"))
					{
						chance = 75;
					}
					else if (bro.getSkills().hasSkill("trait.cocky") || bro.getSkills().hasSkill("trait.loyal") || bro.getSkills().hasSkill("trait.optimist") || bro.getSkills().hasSkill("trait.deathwish"))
					{
						chance = 10;
					}

					if (this.Math.rand(1, 100) > r)
					{
						continue;
					}

					bro.worsenMood(0.5, "因阵亡的战友被弃在战场上任其腐烂而沮丧");

					if (bro.getMoodState() < this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_28.png[/img]你向死者点头致意。%SPEECH_ON%他们都是好汉，好汉就该风光下葬。咱们得按规矩送他们一程，挖个好墓穴让他们安睡，放些克朗给他们来世花，再摆一桌酒席庆贺。 我也希望死后能得到同样的待遇！%SPEECH_OFF%活下来的人欢呼并开始准备。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "现在可以让他们安息了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local r;
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					local chance = 50;

					if (this.Math.rand(1, 100) > r)
					{
						continue;
					}

					bro.improveMood(0.5, "为阵亡的战友得到体面的送别而高兴");

					if (bro.getMoodState() >= this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}

				this.World.Assets.addMoney(-60);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你花了[color=" + this.Const.UI.Color.NegativeEventValue + "]60[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_28.png[/img]你把埋葬的任务分配给 %gravedigger%，他在这个行业里很有经验。 没多久，他就在地上挖出一个个方方正正的墓穴。 他把尸体用亚麻布包起来，然后才小心地放在挖好的墓穴里。 一切办妥，一排坟冢横在地上，像一道被撞歪的土篱笆。 每堆土都有一根木桩，木头上刻着死去的兄弟的名字。%gravedigger% 把铲子插在地上，双手搭在把手上。 他对自己的工作满意地点头。%SPEECH_ON%他们埋得很深。%SPEECH_OFF%那个人吐了口唾沫。%SPEECH_ON%如今只有虫子够得着他们了。希望你别介意，人一死，去哪儿都有张嘴等着吃新鲜的。除非把尸体烧了吧，可听说就算烧了，鬼魂也能分上一口。吸两口烟，对鬼魂来说就跟咱们尝香料似的，反正差不多是这么回事。%SPEECH_OFF%拾起铁锹，掘墓人转身离去，仿佛他的工作和言语都只是梦中的梦。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好…愿他们安息。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Gravedigger.getImagePath());
				local r;
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					local chance = 75;

					if (this.Math.rand(1, 100) > r)
					{
						continue;
					}

					bro.improveMood(0.5, "为阵亡的战友得到体面的送别而高兴");

					if (bro.getMoodState() >= this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (this.Time.getVirtualTimeF() - this.World.Events.getLastBattleTime() > 8.0)
		{
			return;
		}

		local fallen = [];
		local fallen = this.World.Statistics.getFallen();

		if (fallen.len() < 3)
		{
			return;
		}

		local f0;
		local f1;

		foreach( f in fallen )
		{
			if (f.Expendable)
			{
				continue;
			}

			if (f0 == null)
			{
				f0 = f;
			}
			else if (f1 == null)
			{
				f1 = f;
			}
			else
			{
				break;
			}
		}

		if (f0 == null || f1 == null)
		{
			return;
		}

		if (f0.Time < this.World.getTime().Days || f1.Time < this.World.getTime().Days)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates_gravedigger = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.gravedigger")
			{
				candidates_gravedigger.push(bro);
			}
		}

		this.m.Casualty = f0.Name;

		if (candidates_gravedigger.len() != 0)
		{
			this.m.Gravedigger = candidates_gravedigger[this.Math.rand(0, candidates_gravedigger.len() - 1)];
		}

		this.m.Score = 500;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"gravedigger",
			this.m.Gravedigger != null ? this.m.Gravedigger.getNameOnly() : ""
		]);
		_vars.push([
			"deadbrother",
			this.m.Casualty
		]);
	}

	function onClear()
	{
		this.m.Gravedigger = null;
		this.m.Casualty = null;
	}

});
