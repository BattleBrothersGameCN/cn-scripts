this.incense_trade_event <- this.inherit("scripts/events/event", {
	m = {
		Dancer = null
	},
	function create()
	{
		this.m.ID = "event.incense_trade";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_143.png[/img]{你们正穿过茫茫雪原开路，一个怪人走到了路上。他肩上系着好些绳子，头顶高处飞着几只黑风筝，盘旋飞舞，仿佛他亲手把自己做成了个提线木偶。看他那张脸倒真像是能干出这种事的人，神情扭曲，透着几分疯癫，咧嘴冷笑着，像是几年前想了个笑话，到现在还没笑够。他肤色黝黑，在北方很少见，一开口倒是会说你们的话。%SPEECH_ON%你们带着稀奇玩意儿，怪好闻的稀奇玩意儿。可那是什么呢，到底是什么？不是肉。不是鲜嫩的人肉。不是鸟肉，也不是那些往冰底下钻的小崽子的肉。那，呃，那到底算不算肉？哎哟，是熏香！这样吧，给我闻一闻那香甜的气味，我拿东西跟你换。就闻一小口，我还可以付钱。%SPEECH_OFF%你把手按在了剑柄上。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "嗯，好吧。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 66 ? "B" : "C";
					}

				},
				{
					Text = "我不这么认为。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Dancer != null)
				{
					this.Options.push({
						Text = "肚皮舞者（%bellydancer%），你认识这个人吗？",
						function getResult( _event )
						{
							return "D";
						}

					});
				}
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_143.png[/img]{你告诉他，想闻什么尽管闻，只要最后付钱就行。他答应了，拖着脚步走向你的货车。长长的风筝尾随在他头顶，像是永远跟着他的秃鹫，在漫天风雪中时隐时现。他探身进车厢四处嗅闻，每吸一口气，冻得通红的鼻头就发出一声响亮的鼻音。他找到了那几罐熏香，脸上浮起笑容。%SPEECH_ON%啊，对了。我已经好多好多年没闻过这么美妙的香气了。%SPEECH_OFF%他撩起外套，把一大袋硬币重重拍在车尾板上。你数了数，不管上哪儿卖这些熏香，能卖到的钱都远不及这一袋。他怀抱熏香，转头看你。%SPEECH_ON%这买卖公平吧？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "男人知道自己爱什么。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local crowns = 0;
				local stash = this.World.Assets.getStash().getItems();
				local incense_lost = 3;

				foreach( i, item in stash )
				{
					if (item != null && item.getID() == "misc.incense")
					{
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + item.getName()
						});
						crowns = crowns + item.getValue() * 2;
						stash[i] = null;
						incense_lost--;

						if (incense_lost <= 0)
						{
							break;
						}
					}
				}

				this.World.Assets.addMoney(crowns);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + crowns + "[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_143.png[/img]{你放开了剑柄，同意了这个狡猾但看似无害的请求。你说只要他先付钱，就可以去你的货车上闻一闻。那人点点头，掏出几枚克朗，绕到车后头。他把圆鼓鼓的大鼻子探进车里，像猪拱地似的哼哧哼哧到处嗅。\n\n突然，他一把抢过几罐熏香，扯掉盖子。香粉漫天飞舞，雪原上霎时色彩斑斓，那人咯咯笑着在香粉中手舞足蹈。你上前想把他打晕，他却把风筝线朝你一扔，用结实的细线把你缠了个严实，自己则咯咯怪笑着惊险脱身；熏香从他肩头飘散，活像划过天球子午线的流浪过客。你怒不可遏，割开那些该死的风筝线挣脱出来，开始清点损失。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "到底是什么鬼东西。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local stash = this.World.Assets.getStash().getItems();
				local incense_lost = 3;

				foreach( i, item in stash )
				{
					if (item != null && item.getID() == "misc.incense")
					{
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + item.getName()
						});
						stash[i] = null;
						incense_lost--;

						if (incense_lost <= 0)
						{
							break;
						}
					}
				}

				this.World.Assets.addMoney(15);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]15[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_143.png[/img]{肚皮舞者%bellydancer%走上前，眯起眼睛望向风雪中，竟脱口问那是不是他父亲。那疯子向前走来，黑风筝在身后追随，仿佛秃鹫顺风尾随将死之人。他忽然眼前一亮，两人紧紧拥抱在一起。这人竟是%bellydancer%失散多年的父亲，原是个熏香商人。当年他远赴北方，却遭当地凶蛮的野蛮人伏击，沦为奴隶，后来才逃了出来。他笑得疯疯癫癫。%SPEECH_ON%我好久没见过好熏香了，隔着好几里地就闻到了你们车上的味儿。%bellydancer%，我妻子，你娘，她还好吗？%SPEECH_OFF%肚皮舞者脸上的笑容消失了。他说母亲一直抱着希望，直到实在等不下去。系着风筝的男人神情肃穆地点点头，似乎早有预料。他说总不能让她守着一个往日的幻影过一辈子，他自己眼看回家无望，也早就另过自己的日子了。男人掏出一件装饰华丽的武器，那样的刀刃你见所未见。他说这是件传家宝，在北方这些年一直好好埋着。%SPEECH_ON%最好还是你拿去使吧，免得哪天这儿的野人吃了我，还拿它剔牙。%SPEECH_OFF%男人慈爱地笑了笑，父子俩又拥抱了好一会儿。你好奇地问他为什么带着风筝。他说这是吓唬危险野兽之类用的，连那些比较迷信的野蛮人都能吓跑。你向他道别，又告诉%bellydancer%，他若有需要，也可以跟着离开。可他摇了摇头。%SPEECH_ON%父子不必在镀金之路上同行，因为我们知道，到了路的尽头我们自会重逢，就像当初一同上路一样。%SPEECH_OFF%他用母语对父亲说了几句话，两人就此分别，事情便这么过去了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死，这香是真不错。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dancer.getImagePath());
				local item = this.new("scripts/items/weapons/named/named_qatal_dagger");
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
			Text = "[img]gfx/ui/events/event_143.png[/img]{你叫那人让路，否则有他好看。他依言让开，却还站在那儿伸着双手，手指徒劳地在空中抓挠，仿佛想攥住鼻子闻到的那股香气。你回头看了几眼，确保他没有跟踪。他站在白雪覆盖的荒野上，凝视着你的马车。渐渐地，他只剩一线黑影，接着便看不见了。风筝仍在他所在的那片地方上空飞舞，最后也消失了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "总是躲不过这些怪家伙。",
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

		local stash = this.World.Assets.getStash().getItems();
		local candidates_items = [];

		foreach( item in stash )
		{
			if (item != null && item.getID() == "misc.incense")
			{
				candidates_items.push(item);
			}
		}

		if (candidates_items.len() < 3)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Snow)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_dancer = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.belly_dancer")
			{
				candidates_dancer.push(bro);
			}
		}

		if (candidates_dancer.len() != 0)
		{
			this.m.Dancer = candidates_dancer[this.Math.rand(0, candidates_dancer.len() - 1)];
		}

		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"bellydancer",
			this.m.Dancer != null ? this.m.Dancer.getNameOnly() : ""
		]);
	}

	function onClear()
	{
		this.m.Dancer = null;
	}

});
