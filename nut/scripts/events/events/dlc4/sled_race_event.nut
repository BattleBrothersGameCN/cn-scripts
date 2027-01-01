this.sled_race_event <- this.inherit("scripts/events/event", {
	m = {
		Sledder = null,
		Fat = null,
		Blind = null
	},
	function create()
	{
		this.m.ID = "event.sled_race";
		this.m.Title = "在途中……";
		this.m.Cooldown = 90.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_143.png[/img]{当凛冽的寒风夹裹着雪花拍打在你脸上时，似乎有人在山上向你招手示意，这简直难以置信。 可那儿还真站着个大胡子，手里拖着两架雪橇。 他大声问你是否对比赛感兴趣。%SPEECH_ON%谁先从那两块长得像鸡巴的石头中间穿过去，谁就赢！%SPEECH_OFF%你问有什么彩头。他看你的模样就像条听不懂外语的狗，你只好再问，赌什么。他笑着说。%SPEECH_ON%不赌什么！只是为了好玩！%SPEECH_OFF%也行。也许%companyname%里有人想试试？}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "来个人站出来比一场！",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Fat != null)
				{
					this.Options.push({
						Text = "看起来 %fat% 想来试试。",
						function getResult( _event )
						{
							return "D";
						}

					});
				}

				if (_event.m.Blind != null)
				{
					this.Options.push({
						Text = "看起来 %shortsighted% 想来试试。",
						function getResult( _event )
						{
							return "E";
						}

					});
				}

				this.Options.push({
					Text = "我们有更重要的事要做。",
					function getResult( _event )
					{
						return 0;
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_143.png[/img]{%sledder% 从山地人那拿过雪橇。%SPEECH_ON%我准比你先滑到那两根石头鸡巴那儿。%SPEECH_OFF%当他固定好雪橇时，大家都纷纷挑了挑眉毛。 他双脚抵住雪橇前端，让它朝山坡边缘倾斜。%SPEECH_ON%准备好了。%SPEECH_OFF%山地人发出信号，两人霎时顺着雪坡疾驰而下。你不确定你的人是否做了手脚，但是山地人突然一歪，翻了雪橇，胡须和四肢乱舞，一路滚过浮雪。与此同时 %sledder% 轻松取得了胜利。队员们高声欢呼，把他扛在肩上抬回山去。 但如果你的人真作弊了，那在山地人的脸上是看不出来的，他只是很高兴他参加了比赛。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "很不错！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Sledder.getImagePath());
				_event.m.Sledder.getBaseProperties().Initiative += 1;
				_event.m.Sledder.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Sledder.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color]主动值"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 25)
					{
						bro.improveMood(1.0, "感到愉快");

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
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_143.png[/img]{%sledder% 从山地人那拿过雪橇。%SPEECH_ON%我准比你先滑到那两根石头鸡巴那儿。%SPEECH_OFF%当他固定好雪橇时，大家都纷纷挑了挑眉毛。 他双脚抵住雪橇前端，让它朝山坡边缘倾斜。%SPEECH_ON%准备好了。%SPEECH_OFF%山地人发出信号，两人霎时顺着雪坡疾驰而下。 两人身后扬起两道鸡尾般的雪雾，眼看 %sledder% 就要获胜的时候，因滑行角度失误直接撞上了其中一根石头鸡巴。 雪橇撞成了碎片，这家伙从石头上飞了过去，幸好落在了松软的雪堆里。 你的人大笑着跑过去帮他重新站起来。 他身上蹭破了几块皮，还有什么地方咔嗒作响，不过死不了。 山地人欢呼雀跃。%SPEECH_ON%你差点就干翻我了，可你该从两根鸡巴中间穿过去，不是骑上去！%SPEECH_OFF%队员们笑得跪倒在地，眼泪都流出来了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "嗷。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Sledder.getImagePath());
				local injury = _event.m.Sledder.addInjury(this.Const.Injury.Mountains);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Sledder.getName() + " 遭受 " + injury.getNameOnly()
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getID() == _event.m.Sledder.getID())
					{
						continue;
					}

					if (this.Math.rand(1, 100) <= 25)
					{
						bro.improveMood(1.0, "感到愉快");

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
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_08.png[/img]{战团里最胖的%fat%决定试试。 你觉得不错－考虑到他的体重他可能会直接冲到终点。 山地人欣然接受比赛，制定好规则后比赛正式开始。 两人轻松地在雪地穿梭，正如你想的一样，胖子在溅起的雪花中咆哮，就像闪电穿云一样壮观。 可他丝毫没有减速的迹象。胖子径直从那两根石头鸡巴中间冲过，赢了比赛，却抓不住缰绳，也停不下来。他冲下陡崖，转眼就不见了。山地人脸一抽，跑向崖边。%SPEECH_ON%他还活着！摔伤了点儿，但还活着！%SPEECH_OFF%虽然你非常担心，但当你回头的时候，你发现队员们全都笑得喘不过气来，要么弯着腰，要么跪倒在地。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "哦，上帝呀！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Fat.getImagePath());
				local injury = _event.m.Fat.addInjury(this.Const.Injury.Mountains);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Fat.getName() + " 遭受 " + injury.getNameOnly()
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getID() == _event.m.Fat.getID())
					{
						continue;
					}

					if (this.Math.rand(1, 100) <= 25)
					{
						bro.improveMood(1.0, "感到愉快");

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
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_143.png[/img]{%shortsighted% 愿意跟山地人比比。 考虑到他是个近视眼，你不太愿意让他参加，但他在这事儿上表现得挺积极的。 他蹲上雪橇，抓起缰绳。你注意到他已经眯着眼往山下看，那模样怕是连山坡和红谷仓都分不清。%SPEECH_ON%准备！%SPEECH_OFF%山地人定完规则比赛就开始了。 近视眼几乎一开始就偏离了赛道。 他的头一下子就撞上了一块石头，但谢天谢地，他还没起速。 雪橇就像砸在颈手枷上的西红柿一样摔碎了，近视眼就像馅饼一样撞在石头上。 你跑过去帮他站起来，但脚底却踩到个金属物件。 一个宝箱！你叫你的人来照顾他然后自己则尽量把宝贝挖出来。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "倒是瞎子给明眼人带了路。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Blind.getImagePath());
				local injury = _event.m.Blind.addInjury(this.Const.Injury.Mountains);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Blind.getName() + " 遭受 " + injury.getNameOnly()
				});
				local item = this.new("scripts/items/loot/ancient_gold_coins_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Wildmen)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Mountains)
		{
			return;
		}

		if (!this.World.Assets.getStash().hasEmptySlot())
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_fat = [];
		local candidates_blind = [];
		local candidates_other = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}

			if (bro.getSkills().hasSkill("trait.fat"))
			{
				candidates_fat.push(bro);
			}
			else if (bro.getSkills().hasSkill("trait.short_sighted"))
			{
				candidates_blind.push(bro);
			}
			else
			{
				candidates_other.push(bro);
			}
		}

		if (candidates_other.len() == 0)
		{
			return;
		}

		this.m.Sledder = candidates_other[this.Math.rand(0, candidates_other.len() - 1)];

		if (candidates_fat.len() != 0)
		{
			this.m.Fat = candidates_fat[this.Math.rand(0, candidates_fat.len() - 1)];
		}

		if (candidates_blind.len() != 0)
		{
			this.m.Blind = candidates_blind[this.Math.rand(0, candidates_blind.len() - 1)];
		}

		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"sledder",
			this.m.Sledder.getNameOnly()
		]);
		_vars.push([
			"fat",
			this.m.Fat ? this.m.Fat.getNameOnly() : ""
		]);
		_vars.push([
			"shortsighted",
			this.m.Blind ? this.m.Blind.getNameOnly() : ""
		]);
	}

	function onClear()
	{
		this.m.Sledder = null;
		this.m.Fat = null;
		this.m.Blind = null;
	}

});
