this.merchant_of_jugs_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.merchant_of_jugs";
		this.m.Title = "在路上……";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_171.png[/img]{一个商人独自赶着骆驼拉的货车走来。车厢里的大罐子相互碰撞，罐盖之间垂着干苔藓搓成的绳索。他在骆驼背上直起身子，把双腿摆到一侧，用短鞭敲了敲自己的靴子。%SPEECH_ON%你好，旅行者，愿你们的求财之路金光闪耀。我这一路倒是金光灿灿，可惜咱们相遇时，我那些闪亮的宝贝已所剩无几。 我只剩下了一点货物，都是些喝的。 50克朗一罐。有兴趣吗？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们出150克朗要所有罐子。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "50克朗，我们就买一个。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "不用了，谢谢。",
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
			Text = "[img]gfx/ui/events/event_171.png[/img]{你与商人交换了他所有的货物，他非常乐意地答应了。他离开时，他的骆驼卸下了驮了许久的重担，脚步都轻快了起来。这些水罐中的饮料是水和其他添加剂的混合物，这将确保持久的美味口感。在这片地狱般的荒漠中，这是一种清凉解渴的饮料。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "清爽可口！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(-150);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你花了[color=" + this.Const.UI.Color.NegativeEventValue + "]150[/color]克朗"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				for( local i = 0; i < 3; i = ++i )
				{
					foreach( bro in brothers )
					{
						if (this.Math.rand(1, 100) <= 33)
						{
							bro.improveMood(1.0, "喝到清爽的饮料");

							if (bro.getMoodState() > this.Const.MoodState.Neutral)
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
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_171.png[/img]{商人点了点头，你用克朗买下一罐饮料。 尽管只有一罐饮料，也能让大家暂时摆脱沙漠的酷热，清凉片刻。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "清爽可口！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(-50);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你花了[color=" + this.Const.UI.Color.NegativeEventValue + "]50[/color]克朗"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 33)
					{
						bro.improveMood(1.0, "喝到清爽的饮料");

						if (bro.getMoodState() > this.Const.MoodState.Neutral)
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
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Desert && currentTile.TacticalType != this.Const.World.TerrainTacticalType.DesertHills)
		{
			return;
		}

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (this.World.Assets.getMoney() < 150)
		{
			return;
		}

		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});
