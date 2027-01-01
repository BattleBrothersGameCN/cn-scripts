this.desert_well_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null,
		Monk = null
	},
	function create()
	{
		this.m.ID = "event.desert_well";
		this.m.Title = "在路上……";
		this.m.Cooldown = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%{你遇到一口水井。 井的外墙布置着动物头骨还有同样挂上去的动物肋骨。 随着你靠近，深处传来微弱的嘶嘶声。 向里面望去，你看到一个细小的橘色光点从左到右蜿蜒而过。%SPEECH_ON%你最好不要多往下看。%SPEECH_OFF%你转身看到一个穿着破布的人。 他黑色的头发呈人字形向后支棱着，脸上黑斑点点，十个指甲上都带着淤青，咧嘴一笑也是一片漆黑。%SPEECH_ON%要炸了。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "什么东西要炸了？",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "%terrainImage%{这个人点头。%SPEECH_ON%那不是什么水井，那是门大炮。 我在底下堆了许多火药。 井筒里装着水桶和钓鱼竿还有各种各样的餐具，某个士兵的铁靴子，一把断剑，几个剑鞘，我想有几只动物掉了进去，不过现在肯定都死了，要是没死，那它们可要上天兜一圈了。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "噢不，不，别这样！",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Monk != null)
				{
					this.Options.push({
						Text = "神跟你对过话，%monk%，你快去跟他说说！",
						function getResult( _event )
						{
							return "D";
						}

					});
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "%terrainImage%{那人咧嘴一笑。%SPEECH_ON%你根本不了解我，陌生人。 也许我的目的是自杀，因为我犯了一个可怕的罪行。 我的意思是，我没有，但是你为什么要说“不要做”呢？ 你已经看到了我的准备，我要是想收手，早先哪一刻不能停下来？ 现在，你退下看好了。%SPEECH_OFF%他转身跃入了洞。 他坠落的响声传出来，还有些咕哝说他不记得有这么多碎片在下面。 当你往下看他叫你闪开然后橘黄色的光点进入了一个洞。那个人鞠躬。%SPEECH_ON%好心的陌生人，让我用这奇怪的方式向你道——%SPEECH_OFF% 爆炸令你耳鸣并把你震到地上。 身下的大地翻滚震颤，哪怕双耳失聪，你也能清楚地感受到。火柱咆哮着直冲云霄，夹杂着金属的叮当声和皮革等物的沉闷撞击声。杂物如雨点般砸落，仿佛某位神明降下了一场地狱风暴，你翻身趴下，双手护住脑袋。\n\n 这些残骸没一样能用。 至于那个人，好吧，他得到了他想要的。 毫无疑问，他在眨眼间就死了，剩下的只有四散的焦黑肉块，烤过的肺和烧焦的肌腱等等。 你检查了一下来确认你的眉毛是否还在，有些欣慰，你准备继续赶路。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "有时候你希望这些只是幻象。",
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
			ID = "D",
			Text = "%terrainImage%{%monk% 这个僧侣走上前去。%SPEECH_ON%为了了结自己可花了不少功夫啊，朋友。%SPEECH_OFF%那人耸耸肩。%SPEECH_ON%我并不真的是你的朋友。%SPEECH_OFF%僧侣点了点头。%SPEECH_ON%语言习惯，仅此而已。 说实话我不知道你的任何事情。 说实话你很可能有一个很好的理由来做这些事。 你花了多长时间把这些东西堆起来？%SPEECH_OFF%奇怪的男人思考了一会，之后说他想可能用了几个月。%monk% 笑道。%SPEECH_ON%做得很好，这是很艰苦的工作。%SPEECH_OFF%那人说。%SPEECH_ON%你在试图哄我？%SPEECH_OFF%僧侣摇了摇头。%SPEECH_ON%不，先生。%SPEECH_OFF%男人眯起眼睛，难以置信地盯着他。%SPEECH_ON%在我听来，你好像在把我当小孩子哄。 想说服我不要杀了自己。 我可不吃这套！%SPEECH_OFF%%monk% 耸了耸肩。%SPEECH_ON%还是那句话，先生，我没有。如果你想，继续了结自己吧。 今天或者以后，旧神们都会等着你的。%SPEECH_OFF%那人转过身吐了一口唾沫。%SPEECH_ON%我们南方可没有旧神。 只有镀金者的闪耀与光辉。%SPEECH_OFF%%monk% 点头然后转身面向你。%SPEECH_ON%老实说，队长，我真的只剩一句话可以说了。 我能说吗？ 我想跟这个陌生人说出来，直截了当地说出来。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那就继续。",
					function getResult( _event )
					{
						return "E";
					}

				},
				{
					Text = "如果那是他想要的，就让他结束自己吧。",
					function getResult( _event )
					{
						return "F";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Monk.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "%terrainImage%{得到你的同意后，僧侣点点头，然后突然给了陌生人一拳。 他从井壁上摔下来，倒在泥土里，双眼发直地往上望。%SPEECH_ON%你干啥子？%SPEECH_OFF%他问道，摸着他的嘴唇。%monk% 蹲下。%SPEECH_ON%感觉怎么样？%SPEECH_OFF%陌生人讥笑着吐了一口血沫。 他说很疼。僧人点了点头。%SPEECH_ON%感觉活着吗？%SPEECH_OFF%陌生人站起来拍了拍灰。他点头。%SPEECH_ON%有点，确实。%SPEECH_OFF%两个人聊了一会，谈完后，那人愿意免费加入战团。 他还说井里有不少东西你可以用上，不过千万别把火星掉进去，不然整口井都会炸上天。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "欢迎加入，我想是吧。",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						_event.m.Dude = null;
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Monk.getImagePath());
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"peddler_southern_background"
				]);
				_event.m.Dude.getBackground().m.RawDescription = "倒霉事接二连三，前军火贩子%name%试图炸死自己，一了百了，幸亏" + _event.m.Monk.getName() + "出面劝阻，说服他加入你的战团，重新开始生活。";
				_event.m.Dude.getBackground().buildDescription(true);
				local trait = this.new("scripts/skills/traits/deathwish_trait");

				foreach( id in trait.m.Excluded )
				{
					_event.m.Dude.getSkills().removeByID(id);
				}

				_event.m.Dude.getSkills().add(trait);
				_event.m.Dude.getItems().unequip(_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand));
				_event.m.Dude.getItems().unequip(_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand));
				_event.m.Dude.worsenMood(2.5, "有一连串的不幸，失去了一切");
				this.Characters.push(_event.m.Dude.getImagePath());
				local item = this.new("scripts/items/loot/silverware_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "%terrainImage%{你告诉僧侣退下。 他耸耸肩便回到你身边。 你回头一看，那个男人已点起火来，正纵身跳进井里。\n\n 爆炸令你耳鸣并把你震到地上。 身下的大地翻滚震颤，哪怕双耳失聪，你也能清楚地感受到。火柱咆哮着直冲云霄，夹杂着金属的叮当声和皮革等物的沉闷撞击声。杂物如雨点般砸落，仿佛某位神明降下了一场地狱风暴，你翻身趴下，双手护住脑袋。\n\n 这些残骸没一样能用。 至于那个人，好吧，他得到了他想要的。 毫无疑问，他在眨眼间就死了，剩下的只有四散的焦黑肉块，烤过的肺和烧焦的肌腱等等。 你检查了一下来确认你的眉毛是否还在，有些欣慰，你准备继续赶路。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "有时候你希望这些只是幻象。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Monk.getImagePath());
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

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}

		if (!this.World.Assets.getStash().hasEmptySlot())
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();

		foreach( t in towns )
		{
			if (t.getTile().getDistanceTo(currentTile) <= 6)
			{
				return;
			}
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_monk = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.monk")
			{
				candidates_monk.push(bro);
			}
		}

		if (candidates_monk.len() != 0)
		{
			this.m.Monk = candidates_monk[this.Math.rand(0, candidates_monk.len() - 1)];
		}

		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"monk",
			this.m.Monk != null ? this.m.Monk.getNameOnly() : ""
		]);
	}

	function onClear()
	{
		this.m.Dude = null;
		this.m.Monk = null;
	}

});
