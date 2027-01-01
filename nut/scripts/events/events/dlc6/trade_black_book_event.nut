this.trade_black_book_event <- this.inherit("scripts/events/event", {
	m = {
		Translator = null
	},
	function create()
	{
		this.m.ID = "event.trade_black_book";
		this.m.Title = "露营时……";
		this.m.Cooldown = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_174.png[/img]{一个人靠近了营地。 你离开你的帐篷发现他拿着一杆金色的长矛站在外面，枪杆像树枝一样突出些尖锐的棱角。 尽管武器看起来很具威慑性，但一对水罐和一个金色物件挂在上面使它有了其他用途。 那人自己把斗篷掀开露出一张非常奇特和苍白的脸，上面没有一根毛发。 他用完美的谈吐介绍他自己。%SPEECH_ON%你好陌生人，我的名字是尉迟绿洲。 我来这片土地找两样东西，据我所知，其中一样就在你手里。那是一本探讨死亡本质——不，是探讨死亡本身为何存在的深奥典籍。 我想你的一名手下已经解开了其中一部分奥秘。到了这一步，它对你已经没多少用处了。%SPEECH_OFF%%translator% 点头，说不管盯着书页看多久，自己也读不出更多东西了，只怕别人也办不到。 尉迟吹了个口哨然后你回头看他。 那人伸出三根手指。%SPEECH_ON%作为这本书的交换，你可以从三样东西里任选其一。一面金盾，此地的信徒称它为“镀金者之拥”。或是我的这两只水罐，喝下罐里的东西，便能获得超乎你想象的力量。再或者，既然你们是佣兵，50000克朗。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们用这本书换金盾。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我们用这本书换两个罐子。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "我们用这本书换50000克朗。",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Translator.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "A2",
			Text = "[img]gfx/ui/events/event_174.png[/img]{一个人靠近了营地。 你离开你的帐篷发现他拿着一杆金色的长矛站在外面，枪杆像树枝一样突出些尖锐的棱角。 尽管武器看起来很具威慑性，但一对水罐和几件金色玩意儿挂在上面使它有了其他用途。 那人自己把斗篷掀开露出一张非常奇特和苍白的脸，上面没有一根毛发。 他用完美的谈吐介绍他自己。%SPEECH_ON%你好陌生人，我的名字是尉迟绿洲。 我来这片土地找两样东西，据我所知，其中一样就在你手里。那是一本探讨死亡本质——不，是探讨死亡本身为何存在的深奥典籍。%SPEECH_OFF%那人伸出三根手指。%SPEECH_ON%作为这本书的交换，你可以从三样东西里任选其一。一面金盾，此地的信徒称它为“镀金者之拥”。或是我的这两只水罐，喝下罐里的东西，便能获得超乎你想象的力量。再或者，既然你们是佣兵，50000克朗。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们用这本书换金盾。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我们用这本书换两个罐子。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "我们用这本书换50000克朗。",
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
			ID = "B",
			Text = "[img]gfx/ui/events/event_174.png[/img]{尉迟略一躬身，当他起身的时候他拿着一面盾牌。 第一眼，它看起来只是面边缘饰有华丽镀金纹样的钢盾，但是突然一个黄色光球开始环绕外缘，一圈一圈地跳动着。%SPEECH_ON%人们称它为“镀金者之拥”，因为据说盾框里封存着镀金者的一部分神性。 看，如果你把这个转向你的敌人，光会变得如此耀眼以至于让你的敌人失去视野。 你看得出来，现在光还很昏暗，因为我们不是敌人，陌生人。%SPEECH_OFF%那人伸出他的手。 你给了他书，而他给了你盾。 他甚至没有看向书，只把书收好，拿起长矛。 你问他要拿这些文献做什么。他笑道。%SPEECH_ON%谁知道呢。或许我只是要把它还回去，哼？又或许不会。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你追寻的第二个东西是什么？",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				local book;

				foreach( item in this.World.Assets.getStash().getItems() )
				{
					if (item != null && item.getID() == "misc.black_book")
					{
						book = item;
						break;
					}
				}

				this.World.Assets.getStash().removeByID("misc.black_book");
				this.List.push({
					id = 10,
					icon = "ui/items/" + book.getIcon(),
					text = "你失去了" + book.getName()
				});
				local item = this.new("scripts/items/shields/legendary/gilders_embrace_shield");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_174.png[/img]{尉迟把他镀金的长矛向前倾。 它的锋利度令人震惊，像是铁匠在梦里才打得出、凡人之手绝无法铸成的神兵。 那对罐子滑下来然后他抓住了它们的带子并递了过来。 你给了他书而他也放开了罐子。 为防有毒，你要求他从两只罐子里各喝一口，他欣然照办。 抹了抹嘴，他点头道。%SPEECH_ON%我很喜欢它的滋味和功效，还请别再因为疑虑和犹豫白白浪费了。%SPEECH_OFF%那人把书放到了他斗篷里的什么地方，拿起他的装备，并开始走远。 你问他准备拿这些文献做什么。他笑道。%SPEECH_ON%谁知道呢。或许我只是要把它还回去，哼？又或许不会。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你追寻的第二个东西是什么？",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				local book;

				foreach( item in this.World.Assets.getStash().getItems() )
				{
					if (item != null && item.getID() == "misc.black_book")
					{
						book = item;
						break;
					}
				}

				this.World.Assets.getStash().removeByID("misc.black_book");
				this.List.push({
					id = 10,
					icon = "ui/items/" + book.getIcon(),
					text = "你失去了" + book.getName()
				});
				local item = this.new("scripts/items/special/trade_jug_01_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了一个 " + item.getName()
				});
				this.World.Assets.getStash().makeEmptySlots(1);
				item = this.new("scripts/items/special/trade_jug_02_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了一个 " + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_174.png[/img]{尉迟点头。%SPEECH_ON%把书给我，再把你们的钱箱抬来。%SPEECH_OFF%你把书丢给他然后把战团的钱箱抬到这个人面前。 他从斗篷中伸出双臂，缓缓向前倾斜。 克朗像溪流一样从袖子中流出，无穷无尽，随后他突然抬起双臂。%SPEECH_ON%你的 %reward% 克朗应该到齐了。%SPEECH_OFF%你让手下数了数硬币，数目分毫不差。 你抬头正想说他运气真好，但他已经在收拾东西准备离开。%SPEECH_ON%保重，陌生人。%SPEECH_OFF%他走前，你问他准备拿这些文献做什么。他笑道。%SPEECH_ON%谁知道呢。或许我只是要把它还回去，哼？又或许不会。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你追寻的第二个东西是什么？",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				local book;

				foreach( item in this.World.Assets.getStash().getItems() )
				{
					if (item != null && item.getID() == "misc.black_book")
					{
						book = item;
						break;
					}
				}

				this.World.Assets.getStash().removeByID("misc.black_book");
				this.List.push({
					id = 10,
					icon = "ui/items/" + book.getIcon(),
					text = "你失去了" + book.getName()
				});
				this.World.Assets.addMoney(50000);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]50,000[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_174.png[/img]{尉迟转过身来。%SPEECH_ON%嗯？%SPEECH_OFF%你解释道，他说他来找寻两样物品。其中一件是这本书，另一件呢？他笑道。%SPEECH_ON%有一座城镇叫达根泰尔，英雄之泪。镇子没了，但有个曾住在那里的东西还在游荡。人们称之为“精魂”。我想找到它，和它谈谈。%SPEECH_OFF%当你问起更多时，他只是优雅地鞠了个躬。%SPEECH_ON%感谢你能以礼相待，陌生人。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我希望我们把书给他是正确的…",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IsLorekeeperTradeMade", true);
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		if (!this.World.Flags.get("IsLorekeeperDefeated"))
		{
			return;
		}

		local stash = this.World.Assets.getStash().getItems();
		local hasBlackBook = false;

		foreach( item in stash )
		{
			if (item != null && item.getID() == "misc.black_book")
			{
				hasBlackBook = true;
				break;
			}
		}

		if (!hasBlackBook)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.militia")
		{
			local brothers = this.World.getPlayerRoster().getAll();
			local candidates_mad = [];

			foreach( bro in brothers )
			{
				if (bro.getSkills().hasSkill("trait.mad"))
				{
					candidates_mad.push(bro);
					break;
				}
			}

			if (candidates_mad.len() == 0)
			{
				return;
			}

			this.m.Translator = candidates_mad[this.Math.rand(0, candidates_mad.len() - 1)];
		}

		this.m.Score = 150;
	}

	function onPrepare()
	{
	}

	function onDetermineStartScreen()
	{
		if (this.World.Assets.getOrigin().getID() == "scenario.militia")
		{
			return "A2";
		}
		else
		{
			return "A";
		}
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"translator",
			this.m.Translator != null ? this.m.Translator.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.Translator = null;
	}

});
