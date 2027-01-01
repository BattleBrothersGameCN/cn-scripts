this.gunpowder_wagon_event <- this.inherit("scripts/events/event", {
	m = {
		Bought = 0
	},
	function create()
	{
		this.m.ID = "event.gunpowder_wagon";
		this.m.Title = "在路上……";
		this.m.Cooldown = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_171.png[/img]{一列骆驼出现在视野中。它们的两侧摇晃着数十个挎包和背囊，上面还撑着几把大伞。骆驼由一个马夫掌控，他骑在最前面的骆驼上，一个老人侧坐在马鞍上，一只脚在马镫里，另一只脚平衡着一盘食物。他正在吃坚果和浆果，享受着冷饮。看到你们，他毫不慌张。%SPEECH_ON%逐币者，是吧？瞧你们那趾高气扬的步子就知道了，一群爱吹牛的炼金术士，在同胞鲜血的铜腥气里炼出真金。我不轻视你们，逐币者，你们也别把我当成打劫的目标。我知道你们心里那点盗匪念头正蠢蠢欲动。%SPEECH_OFF%他拿起一根有着黑痕的棍子，他的拇指压在上面。%SPEECH_ON%我给维齐尔的各式战争机器运送硝石。你知道的，没有了这种重要成分，大铸铁炮弹飞不远也飞不高。我的骆驼的每个袋子里都装满了这种粉末。如果你敢认为自己是有勇气的强盗，我会点燃我的货物，让咱们一道大放光芒，亮得连镀金者本人也得遮住双眼。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你的意思我明白了。有东西卖吗？",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我们不会打扰你的旅行的。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_171.png[/img]{商人咧嘴一笑。%SPEECH_ON%我很高兴你问这个问题，因为我有时也厌烦了跟维齐尔手下那帮满身插着羽毛的家伙打交道。那群无赖、混账。%SPEECH_OFF%他打了个响指用父亲般的诚意指向你。%SPEECH_ON%对话会很快变成闲谈。 像我父亲过去说的，做生意就像唱民谣。 而我们所有人都在这无聊的生活中需要点诗词。%SPEECH_OFF%他点点头，换上了一听就知道是跟同行谈生意的口吻。%SPEECH_ON%我跟维齐尔有约在先，不过遭劫或是丢点货也在意料之中。照这么说，我手上确实有些货，只要谈妥价钱，你就能花钱把它们从我这儿“偷走”。不过只能二选一：一杆只要2500克朗的火铳，或一根只要500克朗的火矛。 你只能从两个中选一个。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "2500克朗，我们买下这把火铳。",
					function getResult( _event )
					{
						_event.m.Bought = 1;
						return "C";
					}

				},
				{
					Text = "当然是500克朗的火矛。",
					function getResult( _event )
					{
						_event.m.Bought = 2;
						return "C";
					}

				},
				{
					Text = "这个价格我没有兴趣。",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_171.png[/img]{你和商人就商品达成一致意见。 在你们交换完硬币和货物后，他回到他的骆驼上并把拇指抵在鼻尖冲你做了个鬼脸。%SPEECH_ON%唉，我的货竟然被偷了，真叫人伤心。今天可真倒霉啊！可怜的维齐尔，想必会和我一样悲伤。%SPEECH_OFF%商人再次侧坐在马鞍上开始吃他的浆果和坚果。 他没有拿起他的缰绳，而骆驼们却像接到了命令似的动了起来。%SPEECH_ON%愿你的道路金光闪耀，逐币者，也愿我被偷走的货物提供给你所追寻的光辉。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "也愿你找到你的光辉。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				switch(_event.m.Bought)
				{
				case 1:
					local item = this.new("scripts/items/weapons/oriental/handgonne");
					this.World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
					});
					item = this.new("scripts/items/ammo/powder_bag");
					this.World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
					});
					this.World.Assets.addMoney(-2500);
					this.List.push({
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你花了[color=" + this.Const.UI.Color.NegativeEventValue + "]2500[/color] 克朗"
					});
					break;

				case 2:
					local item = this.new("scripts/items/weapons/oriental/firelance");
					this.World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
					});
					this.World.Assets.addMoney(-500);
					this.List.push({
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你花了[color=" + this.Const.UI.Color.NegativeEventValue + "]500[/color]克朗"
					});
					break;
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_171.png[/img]{商人将他的手张开好似你在打劫他。%SPEECH_ON%你不想要我的货物并不重要，真的。%SPEECH_OFF%他将腿盘起再次侧坐在马鞍上然后骆驼们马上开始了移动好似这就是他们的指令一般。 商人一边吃坚果和浆果一边说。%SPEECH_ON%愿你的道路金光闪耀，逐币者，也愿这片沙漠的维齐尔让你派上好用场。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我也这么希望。",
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
			ID = "E",
			Text = "[img]gfx/ui/events/event_171.png[/img]{你点头并祝他旅途顺利。他鞠躬回应道。%SPEECH_ON%愿你的道路金光闪耀，逐币者。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你也是。",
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
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		if (this.World.FactionManager.isHolyWar())
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Desert && currentTile.TacticalType != this.Const.World.TerrainTacticalType.DesertHills && currentTile.Type != this.Const.World.TerrainType.Oasis)
		{
			return;
		}

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (this.World.Assets.getMoney() < 2500)
		{
			return;
		}

		if (this.World.Assets.getStash().getNumberOfEmptySlots() < 1)
		{
			return;
		}

		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
		this.m.Bought = 0;
	}

});
