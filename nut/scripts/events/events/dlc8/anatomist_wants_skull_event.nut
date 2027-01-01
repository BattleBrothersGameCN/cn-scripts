this.anatomist_wants_skull_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Thief = null,
		Wildman = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_wants_skull";
		this.m.Title = "在路上...";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_16.png[/img]{你来到一个偏远的村庄，发现几个村民正俯身跪在一颗硕大的惨白头骨前。头骨供在讲台上，装饰得颇为讲究。路过的农民也会驻足向它祷告。走近些你才发现，这头骨确实非同寻常。又长又厚的额骨向前突出，眉骨高耸，棱角分明。下颌仍然完好，长着巨大而锋利的牙齿，大半都歪七扭八，这张嘴若长在普通人头上，只怕一合嘴就会咬伤自己。它很可能是颗食尸鬼的头骨。眼前摆着这么一件稀奇的骨头，你自然想趁早带战团绕开，免得——%SPEECH_ON%我们该把它拿去研究研究。%SPEECH_OFF%你叹了口气，一回头，%anatomist%正站在那儿，两眼直勾勾地盯着头骨。你纠正他，说他其实是想把它偷走。解剖学家盯着你。%SPEECH_ON%用什么词无关紧要。等我们研究过它，自会证明这东西在我们手里比在他们手里有用得多，这是明摆着的。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好的，拿去吧。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				},
				{
					Text = "我不这么认为。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Thief != null)
				{
					this.Options.push({
						Text = "咱们的盗贼%thief%怎么说？",
						function getResult( _event )
						{
							return "D";
						}

					});
				}

				if (_event.m.Wildman != null)
				{
					this.Options.push({
						Text = "那颗头骨看起来像我们的野人，%wildman%。",
						function getResult( _event )
						{
							return "E";
						}

					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_46.png[/img]{你叹了口气，同意了解剖学家的异想天开，但告诉他谁想研究谁就得自己去偷。他毫不犹豫地动身了，眯眼盯紧那件勾起他研究兴致的骨头。他要是被抓，引发的骚乱你可不打算负责。于是你由着他去，自己回去清点物资，同时竖起耳朵听着，看亵渎信仰会闹出什么乱子。没过多久，%anatomist%回来了，胳膊底下夹着一颗硕大的头骨，额头微微冒汗。%SPEECH_ON%这是颗食尸鬼的头骨，应该对我们的研究大有价值。%SPEECH_OFF%你好奇地问他是如何得到这个头骨的。%anatomist%扬了扬眉毛。%SPEECH_ON%你没有看吗？我自认这一手相当精彩。可惜实在太过精彩，要是光听我转述，你多半会以为我在吹牛。或者说，在讲寓言。你只要知道我们大概得尽快离开这儿。兴许还得比尽快更快，比立刻还早。明白了吗？%SPEECH_OFF%远处传来喊叫声。解剖学家擦了擦汗，转身离开。他的衬衫背后被抓得稀烂，背上还插着几枚小飞镖，又或者是箭——远处的喊叫声越来越响。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "嗯。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "获得了一颗不寻常的颅骨进行研究。");
				_event.m.Anatomist.addLightInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Anatomist.getName() + "受到了轻微伤"
				});
				local resolveBoost = this.Math.rand(1, 3);
				local initiativeBoost = this.Math.rand(1, 3);
				_event.m.Anatomist.getBaseProperties().Bravery += resolveBoost;
				_event.m.Anatomist.getBaseProperties().Initiative += initiativeBoost;
				_event.m.Anatomist.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolveBoost + "[/color] 决心"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + initiativeBoost + "[/color]主动值"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_04.png[/img]{你告诉解剖学家%anatomist%他可以拿走那个头骨。他盯着你看了一会儿，然后说他以为你会去做这件事。你告诉他，你不会从当地崇拜那个头骨的农民那里拿走头骨。如果他想研究这个头骨，那就该他自己去偷。%anatomist%把一只手按在胸口。%SPEECH_ON%我是一位科学家，而不是一名普通的抄写员，我不能做如此肮脏低劣的事情。要偷这颗头骨，得找个有门道的人，得找个熟悉日常生活里那些脏活累活的人。%SPEECH_OFF%解剖学家攥紧拳头，丝毫不觉得这番话是在侮辱你。他目光坚定，凶狠地望向远方，可这股狠劲儿充其量也就是替你发发狠罢了。%SPEECH_ON%你们两个外乡人他妈的在嘀咕什么？%SPEECH_OFF%你们一齐转头，看见一个农民拿着把草叉。又有几个人围过来，他朝你们一指。%SPEECH_ON%这些家伙打算偷头骨！%SPEECH_OFF%你摊开双手，正要解释——话还没说完，%anatomist%转身就跑。你急中生智，大骂他是小偷，扬言要砍了他的脑袋，还煞有介事地拔出剑来朝农民们挥舞。你假装不小心掉了一袋克朗，把农民的怒火转化成了贪婪，给你足够的时间逃脱。}",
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
				this.World.Assets.addMoney(-100);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]100[/color]克朗"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_65.png[/img]{叹息着，你同意盗取这个头骨。在你能说出更多话之前，盗贼%thief%出现了。他嘴里嚼着草，神态嚣张地走过来。%SPEECH_ON%所以，你想偷点什么啊？只要指出你需要的东西，我就去拿回来给你。是黄金吗？武器？%SPEECH_OFF%%anatomist%指向头骨。盗贼盯着它看了一会儿，才转过头来。%SPEECH_ON%哦，呃，好吧。%SPEECH_OFF%这位即将偷头骨的盗贼晃悠着走了。你去清点物资，给他留点动手的时间。后来，他带着头骨回来，还带着一大堆武器和盔甲，你知道他并没有买。当你盯着显然是偷来的物品时，他耸耸肩。%SPEECH_ON%怎么？我总不能白跑一趟吧。%SPEECH_OFF%解剖学家一言不发地接过头骨，抱着它走开了。他像凝视情人一样凝视着那双空洞的眼窝，嘴里嘀咕着，能从这空洞的凝望中学到许多。盗贼也是一样，但他拿着装满克朗和其他好东西的包，自言自语，他终于有钱一次叫两个妓女了，这显然是他长久以来的梦想。你把武器和盔甲收进仓库，远处传来农民们寻找圣物的哀号声。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "胜利就是胜利。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "获得了一颗不寻常的颅骨进行研究。");
				_event.m.Thief.improveMood(1.0, "成功从农民那里盗取了物品。");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				if (_event.m.Thief.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Thief.getMoodState()],
						text = _event.m.Thief.getName() + this.Const.MoodStateEvent[_event.m.Thief.getMoodState()]
					});
				}

				_event.m.Anatomist.addXP(100, false);
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+100[/color] 经验值"
				});
				local initiativeBoost = this.Math.rand(2, 4);
				_event.m.Thief.getBaseProperties().Initiative += initiativeBoost;
				_event.m.Thief.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Thief.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + initiativeBoost + "[/color]主动值"
				});
				local item;
				local weaponList = [
					"militia_spear",
					"militia_spear",
					"militia_spear",
					"shortsword",
					"falchion",
					"light_crossbow"
				];
				local itemAmount = this.Math.rand(1, 2);

				for( local i = 0; i < itemAmount; i = ++i )
				{
					item = this.new("scripts/items/weapons/" + weaponList[this.Math.rand(0, weaponList.len() - 1)]);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + item.getName()
					});
					this.World.Assets.getStash().add(item);
				}

				local armorList = [
					"leather_tunic",
					"leather_tunic",
					"thick_tunic",
					"thick_tunic",
					"padded_surcoat",
					"padded_leather"
				];
				itemAmount = this.Math.rand(1, 2);

				for( local i = 0; i < itemAmount; i = ++i )
				{
					item = this.new("scripts/items/armor/" + armorList[this.Math.rand(0, armorList.len() - 1)]);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + item.getName()
					});
					this.World.Assets.getStash().add(item);
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Thief.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_43.png[/img]{你决定，解剖学家们要是真能让这颗头骨派上大用场，那就给他们个研究的机会。问题是，怎么从一群疯到会供奉这颗丑陋头骨的人手里把它偷走呢？像是得了暗号一般，野人%wildman%出现了，正抓着一把虫子大嚼。他那张饱经风霜的脸和那颗形状狰狞的脑袋，跟村子中央讲台上的怪物倒像是一家子。%anatomist%打了个响指，说他有主意了。他一把拉过野人，两人直奔村民们心爱的头骨而去。\n\n解剖学家把野人推到祈祷的村民跟前，声称他们杀了野人的一个亲戚，还偷走了亲戚的头骨，害得野人注定一辈子背负诅咒。村民们吓坏了，没想到自己竟犯下如此大错。野人又吃了条虫子。你接着看下去。解剖学家拿起头骨，高举过顶，说有了这颗头骨，终于能治好%wildman%的病，再经由他解除村子遭受的一切诅咒。此时村民们纷纷起身，把解剖学家奉若传道的祭司。他高举头骨离去时，他们还鼓掌欢送，简直是在为这场盗窃喝彩。两人回到你身边。%anatomist%咧嘴一笑。%SPEECH_ON%研究身体，别忘了研究人心。研究人心，也别忘了研究人心的复数形式——一群人的心！许多人的心聚在一起，本身就是个值得研究的活物。%SPEECH_OFF%解剖学家走开了。一群农民带着各式各样的东西走来，把东西扔在%wildman%脚下，向他赔罪。野人又吃了条虫子。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "获得了一颗不寻常的颅骨进行研究。");
				_event.m.Wildman.improveMood(1.0, "帮助" + _event.m.Anatomist.getName() + "获得了一颗不寻常的头骨");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				if (_event.m.Wildman.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Wildman.getMoodState()],
						text = _event.m.Wildman.getName() + this.Const.MoodStateEvent[_event.m.Wildman.getMoodState()]
					});
				}

				local initiativeBoost = this.Math.rand(1, 3);
				_event.m.Anatomist.getBaseProperties().Initiative += initiativeBoost;
				_event.m.Anatomist.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + initiativeBoost + "[/color]主动值"
				});
				_event.m.Wildman.addXP(75, false);
				_event.m.Wildman.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Wildman.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+75[/color] 经验值"
				});
				local food;
				local r = this.Math.rand(1, 3);

				if (r == 1)
				{
					food = this.new("scripts/items/supplies/cured_venison_item");
				}
				else if (r == 2)
				{
					food = this.new("scripts/items/supplies/pickled_mushrooms_item");
				}
				else if (r == 3)
				{
					food = this.new("scripts/items/supplies/roots_and_berries_item");
				}

				this.World.Assets.getStash().add(food);
				this.List.push({
					id = 10,
					icon = "ui/items/" + food.getIcon(),
					text = "你获得了" + food.getName()
				});
				local goods;
				r = this.Math.rand(1, 2);

				if (r == 1)
				{
					goods = this.new("scripts/items/trade/cloth_rolls_item");
				}
				else if (r == 2)
				{
					goods = this.new("scripts/items/trade/peat_bricks_item");
				}

				this.World.Assets.getStash().add(goods);
				this.List.push({
					id = 10,
					icon = "ui/items/" + goods.getIcon(),
					text = "你获得了" + goods.getName()
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Wildman.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.anatomists")
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local anatomist_candidates = [];
		local thief_candidates = [];
		local wildman_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomist_candidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.thief")
			{
				thief_candidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.wildman")
			{
				wildman_candidates.push(bro);
			}
		}

		if (thief_candidates.len() > 0)
		{
			this.m.Thief = thief_candidates[this.Math.rand(0, thief_candidates.len() - 1)];
		}

		if (wildman_candidates.len() > 0)
		{
			this.m.Wildman = wildman_candidates[this.Math.rand(0, wildman_candidates.len() - 1)];
		}

		if (anatomist_candidates.len() > 0)
		{
			this.m.Anatomist = anatomist_candidates[this.Math.rand(0, anatomist_candidates.len() - 1)];
		}
		else
		{
			return;
		}

		this.m.Score = 5 + anatomist_candidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"anatomist",
			this.m.Anatomist.getName()
		]);
		_vars.push([
			"thief",
			this.m.Thief != null ? this.m.Thief.getNameOnly() : ""
		]);
		_vars.push([
			"wildman",
			this.m.Wildman != null ? this.m.Wildman.getNameOnly() : ""
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Thief = null;
		this.m.Wildman = null;
	}

});
