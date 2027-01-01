this.fake_witchhunter_event <- this.inherit("scripts/events/event", {
	m = {
		Witchhunter = null
	},
	function create()
	{
		this.m.ID = "event.fake_witchhunter";
		this.m.Title = "在途中……";
		this.m.Cooldown = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_43.png[/img]{一群醉醺醺的农民正怒气冲冲地围着一个男人。那人头戴黑帽，身侧架着一把弩，一根手指搭在扳机上。附近立着一座火刑堆，中央竖着根柱子，绳索齐备，唯独缺个绑在上面的人。众人吼叫不休，你从那一张张唾沫横飞的嘴里总算拼凑出了事情的经过。镇上雇了个女巫猎人，据一个气势汹汹的农民说，猎人找到了那个女巫，却断定她根本不是什么女巫，把她放了。那农民东倒西歪，几乎要哭出来。%SPEECH_ON%这不对啊，这真不对啊。咱们搭了火刑堆，什么都备齐了，就为了看她给活活烧死。这可不对，咱们得把事儿掰正了。今儿个怎么着也得烧点什么，大伙儿说对不对！%SPEECH_OFF%人群一阵怒吼。看来这位自称女巫猎人的家伙犯下了天底下最不可饶恕的罪行之一，竟然叫老百姓看了场没劲的戏。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们必须干预。",
					function getResult( _event )
					{
						if (this.Math.rand(1, 100) <= 50)
						{
							return "B";
						}
						else
						{
							return "C";
						}
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Witchhunter != null)
				{
					this.Options.push({
						Text = "女巫猎人%witchhunter%，你认识这个人吗？",
						function getResult( _event )
						{
							return "D";
						}

					});
				}

				this.Options.push({
					Text = "这与我们无关。",
					function getResult( _event )
					{
						return "E";
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_43.png[/img]{你走上前去给众人讲订立契约的规矩。村里雇这个人是为了杀女巫，村民指给他的人如果不是女巫，他就不能杀她。假如他照杀不误，那他就是为了钱才动手的。要是他决定不杀，村里却因此毁约，为免重蹈覆辙，他以后岂不只好对每个村子都言听计从？你耐心地循循善诱，告诉村民这样下去，恐怕全天下都会知道这村子不守信用。一旦开了这个先例，往后找上门来的只会是骗子和恶棍，一心惦记着他们的金子，压根儿没打算按要求办事。更何况，女巫猎人不肯烧死无辜的人，恰恰证明他品行正直。\n\n你讲完后，大多数人都表示赞同。可有人喊了一句“管他的，烧了他！”，人群顿时又群情激愤，吼成一片。然而他们一回头，却发现女巫猎人趁你长篇大论的工夫溜了。农民们开始相互指责对方没看住他，吵着吵着就动起手来，你趁机离去。到了镇子边上，你撞见了这场风波的主角。他数出一些克朗向你道谢。明明能一走了之，居然还肯掏钱，你觉得这人实在稀奇。他抬了抬黑帽子致意，说他干猎巫这行并不是为了钱。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "多奇怪的人。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(75);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]75[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_141.png[/img]{你跨前一步喊着挥舞双手。群众慢慢安静下来并开始关注你。你斟酌着用词，解释道，做生意就得讲信用。要是花钱雇了人，又因为情况有变就翻脸不认人，那只会让村子落个不守信用的名声，往后谁也不想跟他们打交道。你还没说完，就有人扔来一块石头，擦着你的头顶飞过。另一个人大叫着冲上来，把草叉扎进了女巫猎人的胸口。混乱中，你和%companyname%奋力与愤怒的农民拼斗，尽快撤离出了那里。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死的农民。",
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
					if (this.Math.rand(1, 100) <= 33)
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

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_141.png[/img]{%witchhunter%走上前来，说戴黑帽子的男人是女巫猎人圈里出了名的骗子。%SPEECH_ON%这家伙满口谎言，败坏我们这行的名声，我们找他已经有一阵了。我早就想找个机会剥了他的头皮。%SPEECH_OFF%不等你开口，%witchhunter%就穿过人群，走到另一头时手里已经多了把农民的草叉。他一叉刺穿了冒牌猎人的腿。那人惨叫着弯下腰，转身举起弩，%witchhunter%却一把扣住弩身往上一抬，弩箭射向天空，谁也没伤着。他一把夺下弩，大喊这东西不是冒牌货的，又向人群揭穿了这人的骗局。他把骗子摔在地上，告诉村民想怎么处置都行。众人一拥而上，隔着层层兴奋的村民，很难看清骗子受了多少折磨。%witchhunter%提着弩回来，翻来覆去地打量。这是你近来见过最了不得的武器。女巫猎人解释道。%SPEECH_ON%这把弩原是本地一位行会会长的。我们怀疑这蠢货杀了他，偷了他的衣服，从此冒充他四处行骗。队长，要是他的惨叫让你心里不好受，就想想他烧死了多少无辜的人，又从那些绝望无助、茫然失措的人手里骗走了多少克朗。去他妈的。%SPEECH_OFF%你越过他的肩头望向人群，隐约看见骗子被举上火刑堆，火刚点起来，冒出缕缕青烟。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们回到路上。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Witchhunter.getImagePath());
				local item = this.new("scripts/items/weapons/named/named_crossbow");
				this.World.Assets.getStash().makeEmptySlots(1);
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_43.png[/img]{虽说喝醉了酒聚众动私刑是农民最爱的消遣，但你能嗅到空气中的危险气息，于是带着%companyname%移到镇子边上。你永远不知道这些事情何时会失控，凡夫俗子开始对周围每个人动手。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们离开这里。",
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
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local currentTile = this.World.State.getPlayer().getTile();
		local foundTown = false;

		foreach( t in towns )
		{
			if (t.isMilitary() || t.isSouthern() || t.getSize() > 2)
			{
				continue;
			}

			if (t.getTile().getDistanceTo(currentTile) <= 3)
			{
				foundTown = true;
				break;
			}
		}

		if (!foundTown)
		{
			return;
		}

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (this.World.getTime().Days <= 25)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_witchhunter = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.witchhunter" && bro.getLevel() >= 4)
			{
				candidates_witchhunter.push(bro);
			}
		}

		if (candidates_witchhunter.len() != 0)
		{
			this.m.Witchhunter = candidates_witchhunter[this.Math.rand(0, candidates_witchhunter.len() - 1)];
		}

		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"witchhunter",
			this.m.Witchhunter != null ? this.m.Witchhunter.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.Witchhunter = null;
	}

});
