this.player_plays_dice_event <- this.inherit("scripts/events/event", {
	m = {
		Gambler = null,
		PlayerDice = 0,
		GamblerDice = 0
	},
	function create()
	{
		this.m.ID = "event.player_plays_dice";
		this.m.Title = "露营时……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_62.png[/img]走了一天的路之后，在休息的时候，%gambler% 手里拿着一副骰子和一个杯子走到了你的身边。 他问你想不想来玩一个小游戏。 规则非常简单：每个人摇一次骰子，点数高的人获胜。 全凭运气！每次的赌注是二十五克朗。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那就来玩玩吧！",
					function getResult( _event )
					{
						_event.m.Gambler.improveMood(1.0, "和你玩了一场骰子游戏");
						_event.m.PlayerDice = this.Math.rand(3, 18);
						_event.m.GamblerDice = this.Math.rand(3, 18);

						if (_event.m.PlayerDice == _event.m.GamblerDice)
						{
							return "D";
						}
						else if (_event.m.PlayerDice > _event.m.GamblerDice)
						{
							return "C";
						}
						else
						{
							return "B";
						}
					}

				},
				{
					Text = "我没有时间干这个。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Gambler.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_62.png[/img]你掷出骰子，点数合计为%playerdice%。\n\n接着轮到%gambler%，掷出的点数合计为%gamblerdice%。\n\n{好吧，你输了。赌徒一把收走骰子，顺手也收走了你的二十五克朗，问你还想不想再来一局。 | 骰运不济，赌徒收下了赢来的钱，抬头冲你咧嘴一笑。%SPEECH_ON%还来一局吗？%SPEECH_OFF% | 点数一加，唉，你输了。赌徒问你还要不要再来一局。 | 输了！不过，要是再掷一次…… | 你输了！骰子一滚，输得干脆利落。可跟你在战场上见过的败仗比起来，这回可没那么疼。赌徒问你还想不想再来一局。 | 诸神抛弃了你和你那愚蠢的骰子。输一局倒是小事，可你的面子多少也比二十五克朗值钱吧。要不要再掷一次？ | 区区二十五克朗，运气就把你给卖了。也许再掷一回就能赢回来？ | 你盯着翻滚的骰子。有那么一瞬间，朝上的明明是能赢的点数，可骰子一歪，又翻了一面。这下你输了。赌徒笑着问你还掷不掷。 | 你明明掷得无可挑剔！怎么会输呢？他非得掷出那几个点数才能赢，偏偏就让他掷出来了！你摇了摇头，琢磨着要不要再来一局。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "再掷一次！",
					function getResult( _event )
					{
						_event.m.PlayerDice = this.Math.rand(3, 18);
						_event.m.GamblerDice = this.Math.rand(3, 18);

						if (_event.m.PlayerDice == _event.m.GamblerDice)
						{
							return "D";
						}
						else if (_event.m.PlayerDice > _event.m.GamblerDice)
						{
							return "C";
						}
						else
						{
							return "B";
						}
					}

				},
				{
					Text = "今天就到这吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Gambler.getImagePath());
				this.World.Assets.addMoney(-25);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]25[/color]克朗"
					}
				];
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_62.png[/img]你掷骰子，一共得到 %playerdice%。\n\n%gambler% 接着，掷得了 %gamblerdice%。\n\n{你赢了！赌徒鼓了鼓掌。%SPEECH_ON%新手运气好！%SPEECH_OFF%你把双手抱在胸前。%SPEECH_ON%不是说全凭运气吗？%SPEECH_OFF%赌徒笑了笑，问你要不要来测试一下那个理论。 | 赌徒向后一靠。%SPEECH_ON%真见鬼。再来一盘！%SPEECH_OFF% | 赌徒向后一靠。%SPEECH_ON%{真他妈见鬼了 | 要是众神没抛弃我，那我才见鬼了 | 现在，这是幸运女神一场糟糕的演出 | 我还睡过一个叫“幸运”的姑娘呢，可这又顶什么用 | 好吧，真不幸，至少对于我而言是这样的 | 唔，这是一个胜利的一掷 | 我这是要破产了啊 | 踏马的阉马之子 | 一泡猪屎 | 跟躺下接客的修女一样该下地狱 | 我得说这是一次大师级的投掷 | 你这样掷骰就跟抢劫一样 | 愿 %randomtown% 归了兽人 | 谁说瞎松鼠找不着坚果 | 拿玫瑰丛挠我屁眼，再叫我萨莉·齐格弗里德}，你赢了！让我们再来一盘！%SPEECH_OFF% | 你赢了！微笑着，你拿走了你挣的钱，赌徒问道你还想不想再来一盘。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "再掷一次！",
					function getResult( _event )
					{
						_event.m.PlayerDice = this.Math.rand(3, 18);
						_event.m.GamblerDice = this.Math.rand(3, 18);

						if (_event.m.PlayerDice == _event.m.GamblerDice)
						{
							return "D";
						}
						else if (_event.m.PlayerDice > _event.m.GamblerDice)
						{
							return "C";
						}
						else
						{
							return "B";
						}
					}

				},
				{
					Text = "今天就到这吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Gambler.getImagePath());
				this.World.Assets.addMoney(25);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你赢了 [color=" + this.Const.UI.Color.PositiveEventValue + "]25[/color]克朗"
					}
				];
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_62.png[/img]你掷骰子，一共得到 %playerdice%。\n\n%gambler% 接着，掷得了 %gamblerdice%。\n\n点数一样。 平局！再来？",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "再掷一次！",
					function getResult( _event )
					{
						_event.m.PlayerDice = this.Math.rand(3, 18);
						_event.m.GamblerDice = this.Math.rand(3, 18);

						if (_event.m.PlayerDice == _event.m.GamblerDice)
						{
							return "D";
						}
						else if (_event.m.PlayerDice > _event.m.GamblerDice)
						{
							return "C";
						}
						else
						{
							return "B";
						}
					}

				},
				{
					Text = "今天就到这吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Gambler.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		if (this.World.Assets.getMoney() <= 100)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.gambler" || bro.getBackground().getID() == "background.vagabond" || bro.getBackground().getID() == "background.thief" || bro.getBackground().getID() == "background.raider")
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Gambler = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"gambler",
			this.m.Gambler.getName()
		]);
		_vars.push([
			"playerdice",
			this.m.PlayerDice
		]);
		_vars.push([
			"gamblerdice",
			this.m.GamblerDice
		]);
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
		this.m.Gambler = null;
		this.m.PlayerDice = 0;
		this.m.GamblerDice = 0;
	}

});
