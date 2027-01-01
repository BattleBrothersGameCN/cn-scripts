this.black_market_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Price = 0,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.black_market";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_01.png[/img]{%townname%的水果车堆满了各种美味但贵得离谱的食物。你瞟了车主一眼，试图趁他不注意的时候悄悄地偷点东西。就在你准备偷偷拿走时，解剖学家%anatomist%匆忙赶来，吸引了所有人的注意力。你打消了顺手牵羊的念头，问他想干什么。他笑了。%SPEECH_ON%我们找到了%townname%的黑市。%SPEECH_OFF%你走到那里，找到一个瘦小的人靠在椅子上。他面前的桌上摆着各式各样的“商品”，如果可以这么说的话。对你来说，它看起来像一堆看不出名堂的破烂，但对解剖学家来说，这可能像是旧神的恩赐。瘦小的人打了个哈欠，让你随便挑。%anatomist%凑近一看，评估了这些商品，最后选出了三样，成色可疑，用途也不明。他警告说，也许战团只应该购买一个。%SPEECH_ON%要是城镇守卫发现我们带了太多这种东西，兴许会把我们这些买家当成贩子。贩卖这种货物可是重罪。%SPEECH_OFF%你看了看这些选择。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们出100克朗买那个看起来像脑子的东西。",
					function getResult( _event )
					{
						_event.m.Price = 100;
						return this.Math.rand(1, 100) <= 85 ? "Brain" : "Bunk";
					}

				},
				{
					Text = "这个大心脏我要了……550克朗，对吧？",
					function getResult( _event )
					{
						_event.m.Price = 550;
						return this.Math.rand(1, 100) <= 95 ? "Heart" : "Bunk";
					}

				},
				{
					Text = "我出200克朗买那个……是某种腺体吗？",
					function getResult( _event )
					{
						_event.m.Price = 200;
						return this.Math.rand(1, 100) <= 90 ? "Gland" : "Bunk";
					}

				},
				{
					Text = "咱们可没闲钱这么挥霍。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Brain",
			Text = "[img]gfx/ui/events/event_14.png[/img]{你买下了一块像是面条压成的东西。灰色的条索像海绵般软绵绵的，上面布满斑驳的黑点。%anatomist%把整个手掌贴上去，用力一按，看得你直犯恶心。他拿开手，掌印还留在上面，那团肉啪嗒一声脱离粘连，慢慢恢复原状。他笑了。%SPEECH_ON%我相信这东西在研究中能派上大用场。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "恶心，但可以。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "获得了一个有前途的研究样本。");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.addXP(200, false);
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+200[/color] 经验值"
				});
				this.World.Assets.addMoney(-_event.m.Price);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]" + _event.m.Price + "[/color]克朗"
				});
				local part = this.new("scripts/items/misc/ghoul_brain_item");
				this.World.Assets.getStash().add(part);
				this.List.push({
					id = 10,
					icon = "ui/items/" + part.getIcon(),
					text = "你获得了" + part.getName()
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Heart",
			Text = "[img]gfx/ui/events/event_14.png[/img]{得用独轮车才能拉动这个巨大的器官。%anatomist%声称这是巨魔的心脏，是极有研究价值的标本。车把一放下，你俩一起端详起来。你这个没教养也没学问的外行，看到的是个恶心又难看的东西。解剖学家这个没教养却有学问的外行，看到的却是个恶心又迷人的东西。让你不安的是，一头野兽的胸膛里竟能装下这么个庞然大物。人心虽小，搏动间却饱含着征服万物的热血和决心。而这颗心……\n\n令人不安的是，%anatomist%攥起拳头，猛地捅进心脏的一个腔室。你可以看到肌肉移动，看起来像曾经跳动和搏动的样子。他抽回手来，看着那里的污垢：黑色的组织和薄薄一层霉菌，又或者是血，或者是发了霉的血。%SPEECH_ON%我们的研究将从这个标本中获益匪浅。%SPEECH_OFF%他看着你，仿佛在征求确认。你看着那个沉重的手推车，告诉他如果这是他的标本，那就得由他亲自来拉这个要命的玩意儿，累断腰也得拉。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "记住，膝盖要弯曲。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "获得了一个有前途的研究样本。");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.addXP(200, false);
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+200[/color] 经验值"
				});
				this.World.Assets.addMoney(-_event.m.Price);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]" + _event.m.Price + "[/color]克朗"
				});
				local part = this.new("scripts/items/misc/unhold_heart_item");
				this.World.Assets.getStash().add(part);
				this.List.push({
					id = 10,
					icon = "ui/items/" + part.getIcon(),
					text = "你获得了" + part.getName()
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Gland",
			Text = "[img]gfx/ui/events/event_14.png[/img]{依你看，买回来的东西活像一堆缠在一起的灰白色豆荚。整个器官上灰色的肉块时而隆起，时而扁平，肌肉像水手的缆绳一样盘绕扭结。层层起伏的尽头是一大团球状组织。%anatomist%解释道。%SPEECH_ON%据说恐狼之所以精力如此充沛，靠的就是这个器官。连它的形状都透着几分凶猛，仿佛这器官有心把自己的功用都长在外表上。%SPEECH_OFF%他切开组织，往两边一扒，露出纵横交错的肉质管道，尽头连着一群结构奇特的腔室。谁也说不准这东西对人有什么用。见%anatomist%开始用手指在那些孔洞里掏摸，你赶紧走开，只警告他别当众这么干，免得百姓们恶心到要对他动私刑。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "修剪一下你的指甲。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "获得了一个有前途的研究样本。");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.addXP(200, false);
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+200[/color] 经验值"
				});
				this.World.Assets.addMoney(-_event.m.Price);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]" + _event.m.Price + "[/color]克朗"
				});
				local part = this.new("scripts/items/misc/adrenaline_gland_item");
				this.World.Assets.getStash().add(part);
				this.List.push({
					id = 10,
					icon = "ui/items/" + part.getIcon(),
					text = "你获得了" + part.getName()
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Bunk",
			Text = "[img]gfx/ui/events/event_14.png[/img]{当你回到战团时，%anatomist%似乎对买回来的东西有些失望。他试图从中分离出一些有用的东西，也许是之前没有人看到过的，但他的冒险似乎最终毫无结果。他抱怨说自己已经了解这些部分了，它们已经被写过了，其他人已经因为这些发现而成名。你边吃东西边点头听着，他可怜巴巴地望过来时，你便装出关心的样子。他说。%SPEECH_ON%这种物质是兽人吃的，有时候是兽人身上割下来的。这些事我们几年前就知道了。我曾想从中学到一些新的东西，但我的自负只导致了克朗的浪费。%SPEECH_OFF%你舀了勺鸡肉粥塞进嘴里，又抽出勺子，盯着上面自己扭曲的倒影，点了点头。%SPEECH_ON%这一切都很迷人。现在，你尝过了吗？%SPEECH_OFF%解剖学家注视着奇怪的肉。他承认他不认为有人尝试过，至少不是用于研究的。他又盯着肉看了一会儿，喃喃自语。%SPEECH_ON%这将是一个科学问题，不是吗？%SPEECH_OFF%你又吃了一口粥，点了点头。%anatomist%把手伸进那团怪肉里，掏出一根肋骨，上面还挂着湿漉漉直往下滴的肉，突然干呕起来，迅速起身跑开了。你把那根古怪的肋骨从桌上扔了下去。它刚一落地，几只野狗从一个巷子里涌出来互相争夺着。你指着狗冲着跑远的解剖学家大喊。%SPEECH_ON%嘿，我想我刚刚做了一个实验！%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "瞧它们抢得多凶。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.worsenMood(0.5, "原本看好的研究标本竟毫无用处");

				if (_event.m.Anatomist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				this.World.Assets.addMoney(-_event.m.Price);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]" + _event.m.Price + "[/color]克朗"
				});
				local food = this.new("scripts/items/supplies/strange_meat_item");
				this.World.Assets.getStash().add(food);
				this.List.push({
					id = 10,
					icon = "ui/items/" + food.getIcon(),
					text = "你获得了" + food.getName()
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins || !this.Const.DLC.Unhold)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.anatomists")
		{
			return;
		}

		if (this.World.Assets.getMoney() < 650)
		{
			return;
		}

		if (!this.World.Assets.getStash().hasEmptySlot())
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.isSouthern() || t.isMilitary())
			{
				continue;
			}

			if (t.getTile().getDistanceTo(playerTile) <= 3 && t.isAlliedWithPlayer())
			{
				nearTown = true;
				town = t;
				break;
			}
		}

		if (!nearTown)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local anatomistCandidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomistCandidates.push(bro);
			}
		}

		if (anatomistCandidates.len() == 0)
		{
			return;
		}

		this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"anatomist",
			this.m.Anatomist.getNameOnly()
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Price = 0;
		this.m.Town = null;
	}

});
