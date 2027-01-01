this.kids_and_dead_merchant_event <- this.inherit("scripts/events/event", {
	m = {
		HedgeKnight = null
	},
	function create()
	{
		this.m.ID = "event.kids_and_dead_merchant";
		this.m.Title = "在路上……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_97.png[/img]你发现有个孩子脖子上戴着一个相当华丽的项链。 这个项链压得他头都抬不起来，但是这小小的不适并没有影响到他脸上的笑容。%randombrother% 将这个孩子推倒在地并且拿走了这个项链。%SPEECH_ON%小鬼，这项链你从哪儿弄来的？%SPEECH_OFF%小孩开始嚎啕大哭，并且不断尝试去拿回那条项链，但是他就算使劲跳起来也还差三英尺。%SPEECH_ON%嘿，那是我的！还给我！%SPEECH_OFF%另一个孩子走来，炫耀着大到能同时套住两根手指的戒指。 好的。已经足够了。战团分头搜寻，终于在林边的高草丛里发现了一名死去的商人。 他的脸因为骨折已经变得酱紫并且坑坑洼洼。 看样子他是被石头砸死的。\n\n 四五十个孩子从林边冒了出来，人人手里都掂着一块石头。领头的是个红头发、两臂刺满纹身的小矮子，他站出来问你们想干什么。 你告诉他你想要这个商人的货物。这个领头开始大笑。%SPEECH_ON%哦是这样吗？ 我给你十秒钟的时间重新考虑这个选择，说十秒就十秒，先生！%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "我们要拿回那些货物。",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.HedgeKnight != null)
				{
					this.Options.push({
						Text = "你有什么要说的，%hedgeknight%？",
						function getResult( _event )
						{
							return "HedgeKnight";
						}

					});
				}

				this.Options.push({
					Text = "撤退，伙计们。",
					function getResult( _event )
					{
						return 0;
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_97.png[/img]尽管眼前这支小小的军队已摆好阵势，你还是下令拿走货物。领头的小鬼发出一声战吼，听着更像垂死的猫叫，少了几分雄鹰俯冲的气势。%SPEECH_ON%拿下他们！扔！扔！扔啊——！%SPEECH_OFF%他的命令一被下达，林子边的孩子们开始向你们投掷石头。 佣兵们聚集在一起，举起盾牌像一只乌龟一样，缓慢但坚定地朝前挪动。 现场的状况变得相当滑稽，就像玩贝壳游戏的人把他的杯子往球上面罩过去一样，但最后战团还是成功拿到了商人的货物并撤离了这块是非之地，一路上挨着从四面八方砸来的石子。 那个领头的小矮子向你挥舞着拳头。 你冲他竖了根中指，然后回到那条来时的路上仔细地看了看商人的货物。%randombrother% 一边打量着战利品，一边揉着额头上鼓起的包。%SPEECH_ON%天哪，伙计。我见过的军队都没有这么凶猛。 我为将来不得不与这些少男少女们交锋的人默哀。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那帮小混蛋可把我们打惨了。",
					function getResult( _event )
					{
						this.World.Assets.addMoralReputation(-1);
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item = this.new("scripts/items/loot/signet_ring_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.Math.rand(50, 200);
				this.World.Assets.addMoney(item);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + item + "[/color]克朗"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 25)
					{
						if (this.Math.rand(1, 100) <= 66)
						{
							local injury = bro.addInjury(this.Const.Injury.Brawl);
							this.List.push({
								id = 10,
								icon = injury.getIcon(),
								text = bro.getName() + " 遭受 " + injury.getNameOnly()
							});
						}
						else
						{
							bro.addLightInjury();
							this.List.push({
								id = 10,
								icon = "ui/icons/days_wounded.png",
								text = bro.getName() + "受到了轻微伤"
							});
						}
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "HedgeKnight",
			Text = "[img]gfx/ui/events/event_35.png[/img]%hedgeknight% 走上前去并且举起他的武器。 他朝那群孩子挥舞了几下武器。%SPEECH_ON%唉，这么说你们想当小土匪、小英雄之类的狗屁玩意儿？ 好吧，这很好。没有问题。 但是我想看看谁会丢出第一块石头。 他，还是她，这样做的人会知道惹我生气是什么下场。 在你们其他人都看过之后，我会把你们杀个精光。 然后我会顺着你们的小脚印一路找到你们家，找到你们的亲人，砸烂他们的狗头。%SPEECH_OFF%这个流浪骑士怒目而视。%SPEECH_ON%所以，你们谁想投出第一块石头呢？%SPEECH_OFF%负责这群人的小家伙举起手然后说道。%SPEECH_ON%让这些人走。 我们有比和这些路人争吵更有意义的事情做。%SPEECH_OFF%嘿，那是明智之举。 凭这份能屈能伸的聪明劲儿，这红头发的小鬼没准有一天能带着一支战团发大财。 但今天还是你赢了。 你带上商人的货物转身离开。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "小刺头。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight.getImagePath());
				local item = this.new("scripts/items/loot/signet_ring_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.Math.rand(50, 200);
				this.World.Assets.addMoney(item);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + item + "[/color]克朗"
				});
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
		{
			return;
		}

		local candidates_hedgeknight = [];

		foreach( b in brothers )
		{
			if (b.getBackground().getID() == "background.hedge_knight")
			{
				candidates_hedgeknight.push(b);
			}
		}

		if (candidates_hedgeknight.len() != 0)
		{
			this.m.HedgeKnight = candidates_hedgeknight[this.Math.rand(0, candidates_hedgeknight.len() - 1)];
		}

		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hedgeknight",
			this.m.HedgeKnight != null ? this.m.HedgeKnight.getNameOnly() : ""
		]);
		_vars.push([
			"hedgeknighfull",
			this.m.HedgeKnight != null ? this.m.HedgeKnight.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.HedgeKnight = null;
	}

});
