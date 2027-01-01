this.corpses_in_forest_event <- this.inherit("scripts/events/event", {
	m = {
		BeastSlayer = null,
		Killer = null
	},
	function create()
	{
		this.m.ID = "event.corpses_in_forest";
		this.m.Title = "在途中……";
		this.m.Cooldown = 100.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_132.png[/img]{在穿越森林时，你碰到了一堆烧焦的尸体，他们在烈火中最后一次紧紧相拥。焦黑的四肢扭缠成团，偶尔露出一张仰天张嘴的脸，隐约有烤猪的味道，但周围没有猪。%randombrother%看着这一幕点头。 %SPEECH_ON% 这可真是一堆糟糕的东西。%SPEECH_OFF% 你点点头，的确是这样。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "也许里面有些有用的东西。",
					function getResult( _event )
					{
						if (_event.m.BeastSlayer != null && this.Math.rand(1, 100) <= 75)
						{
							return "D";
						}
						else if (_event.m.Killer != null && this.Math.rand(1, 100) <= 75)
						{
							return "E";
						}
						else
						{
							return this.Math.rand(1, 100) <= 50 ? "B" : "C";
						}
					}

				},
				{
					Text = "此地不宜久留。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_132.png[/img]{雇佣兵们开始搜查尸体。大多数尸体都三四具粘成一团，得像敲蛋壳一样，用靴子踹开或用钢楔撬开。当士兵们忙碌时，烤焦的肉块飘散着。烤焦的孩子们被剥下来，胸膛塌陷，手臂像辐条一样伸出来。在尸体下面没有什么发现。顶多就是一些金子碎片。%randombrother%发现了一件可怕的面具。你不太确定它是什么，但认为带上它也不会有坏处。或许会有一些商人会对它感兴趣。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们回到路上.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item = this.new("scripts/items/misc/petrified_scream_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				local money = this.Math.rand(10, 100);
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_132.png[/img]{%randombrother%蹲在这堆焦黑的尸体旁，摇了摇头。%SPEECH_ON%我想这里没有什么值得我们留意的东西，长官。%SPEECH_OFF%在你来得及回应之前，一只黑手突然从中伸出，抓住了这个士兵的脚踝。尸堆隆起错动，一个幸存者挣扎着爬了出来。焦尸如一窝小蜘蛛伏在他背上，仿佛给他披了件斗篷。他的嘴大张着，嘴唇已经烧毁，脸颊凹陷，眼球瘪在眼窝里。他的手像石像鬼的利爪一样有力，雇佣兵往后爬，也只把这烧焦的人一并拖了过去。整个尸体堆颤抖着翻滚，有的滚下尸堆，四肢僵直地张开，宛如茶几；有的摇晃着翻倒过去，仰面朝天；还有一具向前扑倒，一头砸在地上，砸成一片黑灰印记。\n\n生还者呻吟着喊着要水。你拔出剑，刺穿了他的脖子，结束了他的痛苦。%randombrother%掰断那人的手指，把靴子从那只可怕的手里抽出来。几个雇佣兵被这个事件震惊了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们回到路上.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (!bro.getBackground().isOffendedByViolence() || bro.getLevel() >= 7)
					{
						continue;
					}

					bro.worsenMood(0.75, "被可怕的场景惊到");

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
			Text = "[img]gfx/ui/events/event_132.png[/img]{%beastslayer%举起他的手。%SPEECH_ON%他们不是被谋杀的，他们被清除了。%SPEECH_OFF%他蹲在尸堆边上，提起一条烧焦的手臂，在肘部硬生生掰了下来。他把手臂翻过来用力一挤，绿色的脓液便从原本是静脉的地方渗了出来，滴滴答答地落向地面。这位野兽杀手拿出一个小瓶，尽可能多地收集了一些。%SPEECH_ON%这些人被蛛魔的毒素感染了。这种毒素通常会溶解器官并致死，但有时候却会有其他效果。会在手臂生长出厚实的毛发，指甲变长，肩胛骨开始疼痛并凸出背部。不好看。而中毒者则会发疯。%SPEECH_OFF%你问这些人是否都中毒了。野兽杀手摇了摇头。%SPEECH_ON%看肩膀我就知道这人中了毒，其余的，我不知道。当一种疾病笼罩着一个村庄时，整个村庄都会被笼罩在其中，很快，真正四处传染的就成了混乱和恐慌，而疾病本身只是在自己引发的篝火中漂泊的一道被遗忘的火花。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们回到路上.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.BeastSlayer.getImagePath());
				local item = this.new("scripts/items/accessory/spider_poison_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_132.png[/img]{在逃的杀人犯%killer%冷笑一声，点点头，啐了口唾沫，又点点头，指向堆积如山的尸体。%SPEECH_ON%那种残忍，做这件事的人也许本身就没有活下来。%SPEECH_OFF%你问他什么意思，但他只竖起一根手指，在林间一棵树一棵树地查看树后，终于停下脚步。%SPEECH_ON%就像我想的一样。%SPEECH_OFF%你转身看到一个男人吊在那里，指尖发黑，脸上沾着灰，颈上套着绞索，手中抓着一张道歉的字条。字条上没有描述罪行的性质或者究竟算不算犯罪。他脚下是他的盔甲和武器，这人或许是个贵族。无论如何，你让人割断绳子把尸体放下来，将所有东西搜刮一空。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们回到路上.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Killer.getImagePath());
				local item = this.new("scripts/items/weapons/morning_star");
				item.setCondition(this.Math.rand(5, 30) * 1.0);
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/armor/basic_mail_shirt");
				item.setCondition(this.Math.rand(25, 60) * 1.0);
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Unhold)
		{
			return;
		}

		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Forest && currentTile.Type != this.Const.World.TerrainType.LeaveForest && currentTile.Type != this.Const.World.TerrainType.AutumnForest)
		{
			return;
		}

		if (!currentTile.HasRoad)
		{
			return;
		}

		local myTile = this.World.State.getPlayer().getTile();

		foreach( s in this.World.EntityManager.getSettlements() )
		{
			local d = s.getTile().getDistanceTo(myTile);

			if (d <= 6)
			{
				return;
			}
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates_beastslayer = [];
		local candidates_killer = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.beast_slayer")
			{
				candidates_beastslayer.push(bro);
			}
			else if (bro.getBackground().getID() == "background.killer_on_the_run")
			{
				candidates_killer.push(bro);
			}
		}

		if (candidates_beastslayer.len() != 0)
		{
			this.m.BeastSlayer = candidates_beastslayer[this.Math.rand(0, candidates_beastslayer.len() - 1)];
		}

		if (candidates_killer.len() != 0)
		{
			this.m.Killer = candidates_killer[this.Math.rand(0, candidates_killer.len() - 1)];
		}

		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"beastslayer",
			this.m.BeastSlayer != null ? this.m.BeastSlayer.getNameOnly() : ""
		]);
		_vars.push([
			"killer",
			this.m.Killer != null ? this.m.Killer.getNameOnly() : ""
		]);
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
		this.m.BeastSlayer = null;
		this.m.Killer = null;
	}

});
