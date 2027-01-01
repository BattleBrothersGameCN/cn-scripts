this.runaway_harem_event <- this.inherit("scripts/events/event", {
	m = {
		Citystate = null
	},
	function create()
	{
		this.m.ID = "event.runaway_harem";
		this.m.Title = "在途中……";
		this.m.Cooldown = 200.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_170.png[/img]{你遇见几个游牧民正和维齐尔的一队士兵争论。两边中间站着一群女人，看模样像是维齐尔后宫的侍妾。你一走近，双方就都停下来看着你。维齐尔手下的一名军官挥手示意你离开。%SPEECH_ON%这跟你无关，逐币者。%SPEECH_OFF%但是，或许是想把你卷入这个事件，游牧民们解释道：这些女人都是“负债者”，因过失或罪行而欠下劳役。她们欠的是维齐尔。 但是，她们逃跑了，并且把负债者这个概念视为异端的游牧民们接纳了她们。%SPEECH_ON%嘿，逐币者！别听那游牧民的蛊惑，一句都别听！ 还有游牧民，这些女人得跟我们走，或者你们全得死在这里。%SPEECH_OFF%}",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我不太想掺和进去。",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "这些女人属于维齐尔。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "这些女人有选择去哪的自由。",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
				this.Banner = _event.m.Citystate.getUIBannerSmall();
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_170.png[/img]{你拔出剑并告诉维齐尔的人滚开，希望这能奏效，因为真跟他们动起手来少不了一场血战。幸运的是，他们撤退了。军官嘲弄地鞠了一躬。%SPEECH_ON%这些女人自由了，但她们欠镀金者的债尚未偿还，她们将会在烈火灼烧的沙坑中受焚，一个她们永远无法逃离的地狱！%SPEECH_OFF%笑着，你谢他描绘出如此生动的画面。 游牧民也向你道谢。获释的侍妾们同样表达了谢意，只是大多靠眼神。 其中一个游牧民交给你一份珍宝作为礼物。%SPEECH_ON%我们拿着这些不是为了我们自己，而是为了在偶遇像你这样的旅人时赠予对方。 我们不追寻物质上的舒适，至少不是这个世界中的。 而且不要相信那个维齐尔的人。他在撒谎。 等我们大限到了，镀金者自会在万丈荣光中接见我们每一个人。%SPEECH_OFF%}",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "享受你们的自由吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Banner = _event.m.Citystate.getUIBannerSmall();
				this.World.Assets.addMoralReputation(1);
				this.World.Assets.addMoney(100);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]100[/color]克朗"
					}
				];
				_event.m.Citystate.addPlayerRelation(this.Const.World.Assets.RelationNobleContractFail, "你帮助维齐尔的后宫逃跑");
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_170.png[/img]{你一眼就认出了眼前发财的好机会。所谓好机会，指的就是维齐尔的使者。 拔出剑，你跳到游牧民和女人们中间，告诉前者后退回到沙漠里去。 游牧民们掏出弓箭和短矛，但是他们的头领制止了他们。%SPEECH_ON%不，外乡人已经按他认为最合适的方式介入了。镀金者选他裁决此事，自有道理。 带走女人吧，争端就此了结。%SPEECH_OFF%维齐尔的人把女人带回队伍里。 军官丢给你一个厚重的包。%SPEECH_ON%报酬，逐币者。这不是你的工作，但也不意味着没有报酬。 你从镀金者的狱火中拯救了这些女负债者。 记住我们的慷慨，嗯哼？%SPEECH_OFF%}",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们很期待与你主人的进一步合作。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Banner = _event.m.Citystate.getUIBannerSmall();
				this.World.Assets.addMoney(150);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]150[/color]克朗"
					}
				];
				_event.m.Citystate.addPlayerRelation(this.Const.World.Assets.RelationNobleContractSuccess, "你帮助带回了维齐尔的后宫");
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_170.png[/img]{你摇摇头，祝女人们好运。可还没等你离开，此事就已了结：游牧民们后退，维齐尔的人把她们带走了。 当你问游牧民为什么他们这么快就放弃了，他们的头领说因为你肯定是镀金者派来的裁决者，既然你这样选择，那就依你的意思办。 看起来游牧民们面对职业士兵毫无机会，而你是他们最后的希望。}",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "事情就是这样。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Banner = _event.m.Citystate.getUIBannerSmall();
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

		local towns = this.World.EntityManager.getSettlements();
		local bestTown;
		local bestDistance = 9000;

		foreach( t in towns )
		{
			local d = currentTile.getDistanceTo(t.getTile());

			if (d <= bestDistance)
			{
				bestDistance = d;
				bestTown = t;
			}
		}

		if (bestTown == null || bestDistance < 7)
		{
			return;
		}

		this.m.Citystate = bestTown.getOwner();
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
		this.m.Citystate = null;
	}

});
