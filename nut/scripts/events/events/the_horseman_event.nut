this.the_horseman_event <- this.inherit("scripts/events/event", {
	m = {
		Flagellant = null,
		Butcher = null,
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.the_horseman";
		this.m.Title = "在路上……";
		this.m.Cooldown = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%赶路时，你看到了一个倒吊在树枝上的男人。 一堆人坐在他周围分享着一个羊皮袋子里的饮品，看起来像是他们完成了一天的辛苦工作。 当你问发生了什么时，他们中的一个抬起头来看了看然后笑了。%SPEECH_ON%用鞭子抽这家伙直到他皮开肉绽。%SPEECH_OFF%你问为什么。另外一个人回答了。%SPEECH_ON%他和这位伙计的老婆通奸了。%SPEECH_OFF%一个男人瞬间喷出了他喝的东西，然后被呛住了。 他擦了擦嘴。%SPEECH_ON%哈、哈、哈，真他娘的好笑。 不，这个小人在操我的死马的时候被抓住了。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "我们去和那个被吊着的男人聊聊吧。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我们继续走吧。",
					function getResult( _event )
					{
						if (_event.m.Butcher != null)
						{
							return "Butcher";
						}
						else
						{
							return 0;
						}
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "%terrainImage%你走近了那个吊着的男人。鲜血从他的背上流下来，上面有十几道伤口。你把蒙着他眼睛的那块布拽了下来。眨巴着眼睛，他问你想要什么，仿佛怪你打扰他挨鞭子似的。你问了他那些人说的是不是真的。他啐了口唾沫，清了清嗓子。%SPEECH_ON%行吧，没错，可那马本来就死了，有什么打紧？一个男人就不能有点自己的乐子吗？%SPEECH_OFF%马的主人站了起来，示威似的挥舞着还在滴血的鞭子。%SPEECH_ON%喂，你想让我们接着抽吗？我们有一整天时间呢！%SPEECH_OFF%叹了口气，那个被吊着的男人问了你一个问题。%SPEECH_ON%你是个佣兵，对吧？我来你们队里为你而战，如何呀？我四肢健全，身强体壮，就是身上有点马……我是说麻，挨打挨的。撇开这点，还有，呃，那死牲口的事，我可是个正派人，讲道德的。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们会把你放下来的。",
					function getResult( _event )
					{
						if (this.Math.rand(1, 100) <= 75)
						{
							return "C";
						}
						else
						{
							return "D";
						}
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Flagellant != null)
				{
					this.Options.push({
						Text = "%flagellantfull%，看起来你有些想法。",
						function getResult( _event )
						{
							return "Flagellant";
						}

					});
				}

				this.Options.push({
					Text = "是时候离开了。",
					function getResult( _event )
					{
						if (_event.m.Butcher != null)
						{
							return "Butcher";
						}
						else
						{
							return 0;
						}
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "%terrainImage%你拔出了你的利刃，砍断了吊着那个男人的绳子。 他肩膀着地，摔得四仰八叉，满是鞭痕的后背贴上了泥土。听那惨叫声，不知道的还以为地上铺的全是盐。 其中的一个鞭打者站了起来。%SPEECH_ON%嘿，你觉得你在干什么？ 我们的事还没完呢！%SPEECH_OFF%%randombrother% 拔出了他的武器，那个鞭打者便退后了。 马的主人啐了口唾沫，摇了摇他的头。%SPEECH_ON%你真的要保护这货吗？ 这他娘的叫什么事啊！这下我可算什么都见识过了。上回逮到这混蛋在日我的死马时，我说的也是这句话！%SPEECH_OFF%男人深吸了一口气，然后指着刚刚获救的家伙。%SPEECH_ON%你这个玩马的混蛋，祝你上路头一天就送命！%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "欢迎加入，你这个马婊子。",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						return 0;
					}

				},
				{
					Text = "走吧。我们这里不需要你。",
					function getResult( _event )
					{
						this.World.getTemporaryRoster().clear();
						return 0;
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"vagabond_background"
				]);
				_event.m.Dude.setTitle("玩马佬");
				_event.m.Dude.getBackground().m.RawDescription = "你遇见 %name% 时，他正因和一匹死马“有染”而挨鞭子。但愿他已经把那段往事，呃，抛在身后了。";
				_event.m.Dude.getBackground().buildDescription(true);
				_event.m.Dude.setHitpoints(30);
				_event.m.Dude.improveMood(1.0, "用一匹死马来满足他的需要");
				_event.m.Dude.worsenMood(1.0, "被鞭打了");

				if (_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand) != null)
				{
					_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand).removeSelf();
				}

				if (_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand) != null)
				{
					_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand).removeSelf();
				}

				if (_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Head) != null)
				{
					_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Head).removeSelf();
				}

				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "%terrainImage%你拔出了你的利刃，砍断了吊着那个男人的绳子。他的头直落到地上，脖子伴随着一阵令人胆寒的咔咔声断掉了。他的身子折成一团，两腿别扭地翻到胸前。这姿势想必连这个变态都没试过。马主人一跃而起。%SPEECH_ON%我靠，先生，我们只是想好好地鞭打一下他。你为啥要把他杀了呢？%SPEECH_OFF%他顿了顿，然后不以为意地摆了摆手。%SPEECH_ON%该死。该死，老兄。好吧，好的。我们接下来会各走各的路，并且对于这里发生的事一个字也不会说。这样你们觉得可以吗，伙计们？%SPEECH_OFF%其余的人点头。%SPEECH_ON%那当然。我可不想为个玩马佬毁了一辈子。干得好啊，佣兵，你这只会挥剑的蠢狗娘养的。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "哎哟。",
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
			ID = "Flagellant",
			Text = "%terrainImage%%flagellant% 上前了一步，夺走了马主人的鞭子。 他把鞭子弯了弯，捋了捋皮鞭。 点着头，他说这是一个“不错的工具”，可以用来鞭打，但是这些人用的方法“全都是错的。” 他指了指那人背后的伤口。%SPEECH_ON%看到这些伤口了吗？鞭痕又细，又几乎没破皮。 不要让出血量骗了你，这些都是表皮伤。 来，让我给你表演一下什么叫痛打。%SPEECH_OFF%自笞者垂下鞭梢，抡了几圈，猛地一抽。 吊着的男人大叫了起来。 一个伤口出现了，它从一根肋骨的尖端裂开，横贯他的后背连到了另一根肋骨的尖端。 你可以看到伤口下翻涌的肌肉和脂肪。%flagellant% 再一次击打，再一次，再一次。 在鞭打的同时，血溅到自笞者身上，玩马佬已经昏厥了很久了。 终于，一个人站了起来，夺回了鞭子。%SPEECH_ON%那，那已经够了。你们上路走吧，行吗？我的老天爷啊…%SPEECH_OFF%另外一个人割断绳子放下玩马佬，替他处理新添的几道重伤。%flagellant% 擦了擦他的额头，同时欣赏了一下他的作品。%SPEECH_ON%嗯哼，事情就该这么办。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "是，是是。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Flagellant.getImagePath());
				local meleeSkill = 1;
				local fatigue = 1;
				_event.m.Flagellant.getBaseProperties().MeleeSkill += meleeSkill;
				_event.m.Flagellant.getBaseProperties().Stamina += fatigue;
				_event.m.Flagellant.getSkills().update();
				_event.m.Flagellant.improveMood(1.0, "充分利用他的独特技能");

				if (_event.m.Flagellant.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Flagellant.getMoodState()],
						text = _event.m.Flagellant.getName() + this.Const.MoodStateEvent[_event.m.Flagellant.getMoodState()]
					});
				}

				this.List.push({
					id = 16,
					icon = "ui/icons/melee_skill.png",
					text = _event.m.Flagellant.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + meleeSkill + "[/color] 近战技能"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/fatigue.png",
					text = _event.m.Flagellant.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + fatigue + "[/color] 点疲劳值上限"
				});
			}

		});
		this.m.Screens.push({
			ID = "Butcher",
			Text = "%terrainImage%%butcher% 问马是否还在附近。主人点了点头。%SPEECH_ON%在啊，才刚死，就让这混蛋糟蹋了。怎么？%SPEECH_OFF%屠夫问他能不能接手那匹死马。主人耸耸肩。%SPEECH_ON%如果你想要的话，它就是你的了。 不过下刀时最好小心点，避开他那玩意儿碰过的地方。%SPEECH_OFF%不等旁人再说什么，%butcher% 已经让马主人带他去找马尸，好……嗯，宰割一番。战团添了些不太让人放心的肉食。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我不确定我想让这些东西出现在我们的库存里。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Butcher.getImagePath());
				local item = this.new("scripts/items/supplies/strange_meat_item");
				this.World.Assets.getStash().add(item);
				item = this.new("scripts/items/supplies/strange_meat_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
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

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (this.Const.DLC.Desert && currentTile.SquareCoords.Y < this.World.getMapSize().Y * 0.2)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidate_flagellant = [];
		local candidate_butcher = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.flagellant")
			{
				candidate_flagellant.push(bro);
			}
			else if (bro.getBackground().getID() == "background.butcher")
			{
				candidate_butcher.push(bro);
			}
		}

		if (candidate_flagellant.len() != 0)
		{
			this.m.Flagellant = candidate_flagellant[this.Math.rand(0, candidate_flagellant.len() - 1)];
		}

		if (candidate_butcher.len() != 0)
		{
			this.m.Butcher = candidate_butcher[this.Math.rand(0, candidate_butcher.len() - 1)];
		}

		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"flagellant",
			this.m.Flagellant != null ? this.m.Flagellant.getNameOnly() : ""
		]);
		_vars.push([
			"flagellantfull",
			this.m.Flagellant != null ? this.m.Flagellant.getName() : ""
		]);
		_vars.push([
			"butcher",
			this.m.Butcher != null ? this.m.Butcher.getNameOnly() : ""
		]);
		_vars.push([
			"butcherfull",
			this.m.Butcher != null ? this.m.Butcher.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.Flagellant = null;
		this.m.Butcher = null;
		this.m.Dude = null;
	}

});
