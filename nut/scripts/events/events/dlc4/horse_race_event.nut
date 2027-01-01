this.horse_race_event <- this.inherit("scripts/events/event", {
	m = {
		Other = null,
		Fat = null,
		Athletic = null,
		Dumb = null,
		Reward = 0
	},
	function create()
	{
		this.m.ID = "event.horse_race";
		this.m.Title = "在路上……";
		this.m.Cooldown = 100.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%{你遇到了一个牵着一匹高瘦的马的缰绳的男人，那匹马的鬃毛污秽不堪，已经光彩不再。 那马有着灰白色的胡子，它干裂，布满了白色钙质层的嘴唇使劲抽动着想要喝点水。 看见了你，它的主人招了招手。%SPEECH_ON%来，来！我想找人打个赌，有胆量、跑得快、觉得自己能赢的就来！%SPEECH_OFF%对此感到好奇，你问了他那个赌是什么。 男人轻轻拍了拍那匹马，一片尘土因为这一拍飞了起来，并且你能够看到，他留下了一个掌印在马的肩膀上。%SPEECH_ON%和我的马赛跑！记住，不能骑另一匹马，得靠你自己的两条腿！ 如果你输了，你就给我 %reward% 克朗。 如果你赢了，我给你三倍。 你准备好了吗？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "非常好。来个人过去和那匹马赛跑！",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Athletic != null)
				{
					this.Options.push({
						Text = "我们最健壮的小伙子，%athlete%，要和那匹马赛跑。",
						function getResult( _event )
						{
							return "C";
						}

					});
				}

				if (_event.m.Fat != null)
				{
					this.Options.push({
						Text = "我们最胖的人，%fat%，会为了给我们带来欢乐去赛跑。",
						function getResult( _event )
						{
							return "D";
						}

					});
				}

				if (_event.m.Dumb != null)
				{
					this.Options.push({
						Text = "我觉得，只有 %dumb% 足够头脑不清楚，才会去和一匹马赛跑。",
						function getResult( _event )
						{
							return "E";
						}

					});
				}

				this.Options.push({
					Text = "不了，谢谢。",
					function getResult( _event )
					{
						return 0;
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "%terrainImage%{你选了 %randombrother% 去试试，看看他能不能胜过那牲口。 比赛看谁先跑到一棵苹果树下，但在你能为你的佣兵开始喝彩之前，马就完全打败了他。 它到了终点线，并且开始为了吃苹果而摆弄树枝。 战团都沉默地坐着，但当 %randombrother% 以隔得很远的最后一名的身份冲过终点线的时候，他们都高兴地放声大笑，就好像他赢下了王国最好的妓院的钥匙。 马的主人笑了。%SPEECH_ON%别为难自己，好心的先生。 赌一把才有乐子嘛。%SPEECH_OFF%看起来的确是那个人在精彩比赛中的努力使你的团队感到快乐。} ",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这确实是很有意思的娱乐。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Other.getImagePath());
				this.World.Assets.addMoney(-_event.m.Reward);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]" + _event.m.Reward + "[/color]克朗"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getID() == _event.m.Other.getID())
					{
						continue;
					}

					if (this.Math.rand(1, 100) <= 40)
					{
						bro.improveMood(1.0, "看" + _event.m.Other.getName() + "骑马比赛，觉得很有趣");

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
			Text = "%terrainImage%{%athlete% 走上前去。他的小腿将他的袜子撑得鼓了起来，他将肩膀转了转来放松。%SPEECH_ON%好啊，我将会和那匹不咋样的马赛跑。%SPEECH_OFF%赌注已经下好了，马的主人把你领向了一条路。 赛道已经准备好了，他举起一把用绳子反向撑开的木钳。绳子一割断，木钳啪地合拢，比赛就开始了。 尽管那匹马没精神得看起来就像个落汤鸡一样，但是它却立即领先了敏捷的佣兵一步。 直到赛程过半，佣兵才靠耐力追了上来，可惜最终还是在终点线前败下阵来。 马主人拍起手来。%SPEECH_ON%嚯，只差一点！我还没见过这么难分高下的比赛呢！%SPEECH_OFF%你点点头，如数付清了赌金。%athlete%虽然输了，却似乎也从中得到了些锻炼。战团里的弟兄们更是看了场好戏。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "不错的尝试。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Athletic.getImagePath());
				this.World.Assets.addMoney(-_event.m.Reward);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]" + _event.m.Reward + "[/color]克朗"
				});
				_event.m.Athletic.getBaseProperties().Stamina += 1;
				_event.m.Athletic.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/fatigue.png",
					text = _event.m.Athletic.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 点疲劳值上限"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getID() == _event.m.Athletic.getID())
					{
						continue;
					}

					if (this.Math.rand(1, 100) <= 33)
					{
						bro.improveMood(1.0, "看" + _event.m.Athletic.getName() + "骑马比赛，觉得很有趣");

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
			Text = "%terrainImage%{感到相当的勇敢，你指派战团里最胖的人来解决这场比赛。%fat% 向前走了一步，挑了挑眉毛，问你是否真的确定把他选作你的赛马勇士。 你把你的手放在他的肩上，并且说，他是你所见过的成为佣兵的人里最胖的，但是你相信他。 你还相信，那匹马是虚弱的只剩下一口气的动物，它的生命即将到头了，但是这句话你只在心里说了。\n\n 人和马站到了一起。 远处立着一棵苹果树，第一个到达那里的将成为获胜者。 规则敲定了以后，比赛开始了。 双方实力差得远。%fat% 几乎是立即被落在了后面，他缓慢而沉重地沿着赛道移动着，他的脸红得像甜菜根一样，气喘吁吁，大家几乎要因眼前的景象笑死。 胖胖的佣兵和虚弱的马匹在苹果树下碰面了，在那儿他们分享了他们劳动的果实。 你付给了马匹主人他应得的。 他一边数硬币一边微笑。%SPEECH_ON%先生，平常赛跑可没这么精彩的好戏看。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "减上几斤，行吗？",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Fat.getImagePath());
				this.World.Assets.addMoney(-_event.m.Reward);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]" + _event.m.Reward + "[/color]克朗"
				});
				_event.m.Fat.getBaseProperties().Bravery += 1;
				_event.m.Fat.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Fat.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 决心"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getID() == _event.m.Fat.getID())
					{
						continue;
					}

					if (this.Math.rand(1, 100) <= 33)
					{
						bro.improveMood(1.0, "看" + _event.m.Fat.getName() + "骑马比赛，觉得很有趣");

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
			Text = "%terrainImage%{你选择了 %dumb%，战团里最大的白痴来当你的赛马勇士。 马的主人看了一眼那个人，随后便挑了挑眉毛。%SPEECH_ON%好吧。好的。%SPEECH_OFF%比赛的规则很清楚：第一个到达远处的一棵苹果树的，就是胜利者。 人和马在赛道上站成了一线。 %dumb%煞有介事地摆出三点式起跑姿势。 马的主人喊了一声，在他的牲口的臀部猛地拍了拍。%dumb% 以一个漂亮的大跨步起跑，并且令人惊讶地跑在了马的前面，可他速度太快，收不住脚，一歪就冲进第二条跑道，撞上了马。马前膝一软，栽了个大跟头，%dumb%不知怎么落在马腰凹处，随着马身翻转被弹上了天。这可真是千载难逢的奇观，你确定以后再也不会见到了。 马匹重新站了起来，在 %dumb% 无意识的身体飞过终点线的时候疑惑地四处看了看。 你把你的手掌伸向正在用手紧紧抱住自己头的马匹主人。%SPEECH_ON%旧神啊，老兄，你就不担心自己的佣兵吗？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "他会没事的，付钱吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dumb.getImagePath());
				this.World.Assets.addMoney(_event.m.Reward * 3);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + _event.m.Reward * 3 + "[/color]克朗"
				});
				local injury = _event.m.Dumb.addInjury(this.Const.Injury.Concussion);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Dumb.getName() + " 遭受 " + injury.getNameOnly()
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

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (this.World.Assets.getMoney() < 1000)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_fat = [];
		local candidates_athletic = [];
		local candidates_dumb = [];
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
			else if (bro.getSkills().hasSkill("trait.athletic"))
			{
				candidates_athletic.push(bro);
			}
			else if (bro.getSkills().hasSkill("trait.dumb") && !bro.getSkills().hasSkill("injury.severe_concussion"))
			{
				candidates_dumb.push(bro);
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

		this.m.Other = candidates_other[this.Math.rand(0, candidates_other.len() - 1)];

		if (candidates_fat.len() != 0)
		{
			this.m.Fat = candidates_fat[this.Math.rand(0, candidates_fat.len() - 1)];
		}

		if (candidates_athletic.len() != 0)
		{
			this.m.Athletic = candidates_athletic[this.Math.rand(0, candidates_athletic.len() - 1)];
		}

		if (candidates_dumb.len() != 0)
		{
			this.m.Dumb = candidates_dumb[this.Math.rand(0, candidates_dumb.len() - 1)];
		}

		this.m.Reward = this.Math.rand(3, 6) * 100;
		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"randombrother",
			this.m.Other.getNameOnly()
		]);
		_vars.push([
			"fat",
			this.m.Fat ? this.m.Fat.getNameOnly() : ""
		]);
		_vars.push([
			"athlete",
			this.m.Athletic ? this.m.Athletic.getNameOnly() : ""
		]);
		_vars.push([
			"dumb",
			this.m.Dumb ? this.m.Dumb.getNameOnly() : ""
		]);
		_vars.push([
			"reward",
			this.m.Reward
		]);
	}

	function onClear()
	{
		this.m.Other = null;
		this.m.Fat = null;
		this.m.Athletic = null;
		this.m.Dumb = null;
		this.m.Reward = 0;
	}

});
