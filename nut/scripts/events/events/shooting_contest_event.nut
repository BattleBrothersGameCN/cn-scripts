this.shooting_contest_event <- this.inherit("scripts/events/event", {
	m = {
		Archer1 = null,
		Archer2 = null
	},
	function create()
	{
		this.m.ID = "event.shooting_contest";
		this.m.Title = "露营时……";
		this.m.Cooldown = 45.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img] 一阵低语声越来越嘈杂，直到你无法集中注意力。 你把羽毛笔重重往墨水瓶里一插，力道刚好没把瓶子戳破，随后走出帐篷。%archer1% 和 %archer2% 站在那里争吵谁射得更准。一见到你，他们就迫不及待地询问是否可以举办一场射击比赛来决定谁是正确的。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好吧，随你们。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				},
				{
					Text = "我们可浪费不起箭。",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Archer1.getImagePath());
				this.Characters.push(_event.m.Archer2.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_10.png[/img] 你无奈地一摊手，告诉两人随他们去，自己回了帐篷。外头弓弦嘣地一响，紧接着就是箭矢中靶的啪嗒声。一遍又一遍。队员们的喧闹声越来越大，你猜是围观的人越来越多了。终于，外头清静了，听着真舒坦。看来比赛总算有了结果，你也能接着干活了。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "终于平静下来了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Archer1.getImagePath());
				this.Characters.push(_event.m.Archer2.getImagePath());
				_event.m.Archer1.getFlags().increment("ParticipatedInShootingContests", 1);
				_event.m.Archer2.getFlags().increment("ParticipatedInShootingContests", 1);
				this.World.Assets.addAmmo(-30);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_ammo.png",
						text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]-30[/color] 弹药"
					}
				];
				_event.m.Archer1.getBaseProperties().RangedSkill += 1;
				_event.m.Archer1.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/ranged_skill.png",
					text = _event.m.Archer1.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 远程技能"
				});
				_event.m.Archer2.getBaseProperties().RangedSkill += 1;
				_event.m.Archer2.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/ranged_skill.png",
					text = _event.m.Archer2.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 远程技能"
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_10.png[/img]眼看他们要争个没完，你只好准许两人比试一场，自己回了帐篷。没多久，你就听见搭箭、放箭、命中箭靶的声音。弓弦“嘣”地一响，紧接着就是“啪”的一声，四下里渐渐响起围观者的喧闹声。你正想集中精力，却发觉这两人已经热火朝天地射了好一阵了。你又走出帐篷，发现两名弓箭手还在吵个不停，先是指着对方，接着又各自拿起一支箭，气冲冲地朝靶子射去。箭靶早就没了靶子的样子，倒像是两丛箭杆长成的小灌木，新射上去的箭每两支就得折一支。\n\n你摇了摇头，命令这两个人立刻停下来，免得他们把战团的箭都用完了。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "不能让你们两个人单独呆两秒钟！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Archer1.getImagePath());
				this.Characters.push(_event.m.Archer2.getImagePath());
				_event.m.Archer1.getFlags().increment("ParticipatedInShootingContests", 1);
				_event.m.Archer2.getFlags().increment("ParticipatedInShootingContests", 1);
				this.World.Assets.addAmmo(-60);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_ammo.png",
						text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]-60[/color] 弹药"
					}
				];
				_event.m.Archer1.getBaseProperties().Bravery += 1;
				_event.m.Archer1.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Archer1.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 决心"
				});
				_event.m.Archer2.getBaseProperties().Bravery += 1;
				_event.m.Archer2.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Archer2.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 决心"
				});
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "你摇头说不，因为补给太少了以至于不能支持这样的行为。 这两个人叹着气走开了，继续在远处大声争吵。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "还有更重要的事情去做。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Archer1.getImagePath());
				this.Characters.push(_event.m.Archer2.getImagePath());
				_event.m.Archer1.worsenMood(1.0, "请求被拒绝");

				if (_event.m.Archer1.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Archer1.getMoodState()],
						text = _event.m.Archer1.getName() + this.Const.MoodStateEvent[_event.m.Archer1.getMoodState()]
					});
				}

				_event.m.Archer2.worsenMood(1.0, "请求被拒绝");

				if (_event.m.Archer2.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Archer2.getMoodState()],
						text = _event.m.Archer2.getName() + this.Const.MoodStateEvent[_event.m.Archer2.getMoodState()]
					});
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		if (this.World.Assets.getAmmo() <= 80)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.hunter" || bro.getBackground().getID() == "background.poacher" || bro.getBackground().getID() == "background.sellsword" || bro.getBackground().getID() == "background.bowyer")
			{
				if (!bro.getFlags().has("ParticipatedInShootingContests") || bro.getFlags().get("ParticipatedInShootingContests") < 3)
				{
					candidates.push(bro);
				}
			}
		}

		if (candidates.len() < 2)
		{
			return;
		}

		this.m.Archer1 = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Archer2 = null;
		this.m.Score = candidates.len() * 5;

		do
		{
			this.m.Archer2 = candidates[this.Math.rand(0, candidates.len() - 1)];
		}
		while (this.m.Archer2 == null || this.m.Archer2.getID() == this.m.Archer1.getID());
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"archer1",
			this.m.Archer1.getName()
		]);
		_vars.push([
			"archer2",
			this.m.Archer2.getName()
		]);
	}

	function onClear()
	{
		this.m.Archer1 = null;
		this.m.Archer2 = null;
	}

});
