this.oracle_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.oracle";
		this.m.Title = "在路上……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_11.png[/img]{在路边你看到一顶山羊皮帐篷。皮油布被在紫色染料中泡过，新鲜的雏菊被缠在盘结的山羊毛结上。一位驼背老妇人站在帐篷外，双手交叉垂在身旁，她用干瘪的眼睛打量着你。%SPEECH_ON%啊，一个佣兵。不，是一队佣兵的队长。或者可能更多。你身上有异样的气味，不仅仅是男人的气味。你想算一下你的命运吗？%SPEECH_OFF%她朝帐篷里面比划。你看到一排长牌面朝下放在桌子上。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "告诉我我的命运，老太婆。",
					function getResult( _event )
					{
						local r = this.Math.rand(1, 100);

						if (r <= 20 && this.World.getTime().Days > 15)
						{
							return "D";
						}
						else if (r <= 80)
						{
							return "E";
						}
						else
						{
							return "F";
						}
					}

				},
				{
					Text = "换我来告诉你：你要把你所有的贵重物品都交给我们。",
					function getResult( _event )
					{
						local r = this.Math.rand(1, 100);

						if (r <= 50)
						{
							return "B";
						}
						else
						{
							return "C";
						}
					}

				},
				{
					Text = "不，我们很好。",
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
			ID = "B",
			Text = "[img]gfx/ui/events/event_11.png[/img]{这样的占卜师想必赚了不少，你倒不介意把那些钱据为己有。你命战团把这里翻个底朝天。你把老妇人推到一边，她一声不吭。佣兵们一拥而上，扳倒帐篷的支杆，她依然沉默。他们掀开山羊皮篷布查看战利品，活像戏法变砸了还要揭幕的戏法师。她微微一笑，等他们翻起她的家当，把没用的东西一脚脚踩碎，那点笑意就消失了。老巫婆耸了耸肩，从袖子里拿出两张牌。%SPEECH_ON%告诉我，雇佣兵，你看到了什么？%SPEECH_OFF%你看了看。一张塔罗牌描绘了一群骑士正在抢劫一座村庄，另一张牌则是一片墓地，由一个动辄施以严惩的守墓人看守。你耸耸肩，告诉她你早就看出她把这两张牌藏在袖子里就是为了应付这种场面。路边有个任人欺凌的无助老太婆？你可没傻到相信这套说辞。这把戏也许吓跑过几个劫匪，可骗不了你。她笑了。%SPEECH_ON%你既聪明又残忍。%SPEECH_OFF%你说得没错。现在让我们看看战团找到了什么。}",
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
				this.World.Assets.addMoralReputation(-1);
				local money = this.Math.rand(75, 200);
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_11.png[/img]{你仔细环顾四周。就算这老太婆设了埋伏，你也没看出什么端倪。你挥了一下手，让战团洗劫她的帐篷。几名兄弟溜进她的帐篷，开始翻找，翻桌子，拉抽屉。老妇人退到了一边，然后继续退，一边退一边...在笑？%SPEECH_ON%看看这个东西！%SPEECH_OFF%你转过身去，看到其中一名佣兵拿着一颗悬挂在帐篷天花板上的珠子。他把它拽了下来。链子绷紧，突然卡住，随即传来一声金属丝崩脱的脆响。蓝色的火花沿着链子蜿蜒而上，又飞快地蹿回珠子里。你没听到声音。帐篷在一片蓝色的火焰中炸开，帐篷的支杆冲过了天际，佣兵们的剪影笨拙地从火烟中走出。灰色而燃烧的雏菊在空中扭曲。你掏了掏耳朵，想恢复听力，然后看看老妇人在哪里，但她已经不见了。抿着嘴，你赶紧查看造成了什么样的伤害。}",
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
				this.World.Assets.addMoralReputation(-1);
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
			Text = "[img]gfx/ui/events/event_11.png[/img]{当你走进帐篷，帐篷就闭上了。一盏灯笼发出橙色的光芒。老婆子哼哼着把烛台凑过去点火，烛光照亮了一张桌子和两把椅子。她朝着桌子做了一个手势。%SPEECH_ON%坐下。%SPEECH_OFF%你坐了下来，她也坐了下来。她咂着嘴唇，嚼动着没有牙齿的牙龈，点点头，开始翻牌。%SPEECH_ON%先是这张牌...%SPEECH_OFF%你向前靠了一下，想看得更仔细，结果当你的重量落在桌子上的时候，桌子断裂了。牌飞舞着，老婆子向后倒去，蜡烛也飞了出去。你一手在半空接住烛台，另一手赶紧扶住老婆子。你让她重新坐下，把烛台还给她。她看着你，露出了一丝黑边的笑容，眯起眼睛看着你。%SPEECH_ON%咱们就当这事没发生过，算你往后心想事成，佣兵。先从这个开始。%SPEECH_OFF%她在你额头上吧唧亲了一口，留下一摊口水，又用匕首柄戳了戳你。%SPEECH_ON%成交！%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这老太婆可真有一套。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item = this.new("scripts/items/weapons/named/named_dagger");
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
			Text = "[img]gfx/ui/events/event_11.png[/img]{你迈步走进帐篷，%randombrother%担忧地朝里张望，帐帘合拢，将他和外面的世界一同隔绝。老妇人点燃蜡烛，拿到她的位置上。讽刺的是，在黑暗中，她反而更显苍老。阴影填满了你想不到人身上会有的沟壑，皮肤上仿佛刻满了一道道闪电。她立刻翻牌并开始占卜。%SPEECH_ON%失败。猜测。怀疑。%SPEECH_OFF%一张张画得粗陋的骑士牌在眼前掠过，他们的肢体扭曲成奇怪的姿势。%SPEECH_ON%更多的失败，但也有胜利。许多胜利。你忘记了脆弱，你对它的传染性感到厌倦。你变得强大。强者才能活下来。你老了。你死了。%SPEECH_OFF%你挑起眉毛看着最后一张牌并将它推到了光线下。你看到一个留着长长灰胡子的男人坐在一个椅子上。你告诉这位妇人你从未真正长出胡子，她就吹灭了蜡烛并把你撵出了帐篷。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我应该停止刮胡子。",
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
			ID = "F",
			Text = "[img]gfx/ui/events/event_11.png[/img]{你迈进帐篷，布料合拢，你站在了一片黑暗之中。你在那里站了一会儿，问那个女人去哪儿了。你撅起嘴，掀起帐帘，想要找点光亮。光线在黑暗中闪烁，你转身看见匕首朝你飞来。你用你的护手将它挡开，抽出剑，刺进那母夜叉的胸膛。她扔掉了刀子，抓住了你的肩膀。%SPEECH_ON%你真是个怪物，佣兵，杀死像我这样善良的老妇人。你会为此送命的。你和你的人都会死。%SPEECH_OFF%你拉近这个女巫，看着她突然发亮的邪恶猫眼。你吐了口唾沫并点了点头。%SPEECH_ON%在世间万物都会死去的前景下预言恶兆？这份工作可不难。你知道我的工作是什么吗，女巫？%SPEECH_OFF%她露出一抹黏糊糊的黑色笑容。黑血从她的嘴角喷溅出来。%SPEECH_ON%哦，佣兵！等达库尔拿到你的时候，我们就会看你是什么德行了！%SPEECH_OFF%女巫的身体变得松软，你的剑突然切穿她的肉体，切开的肉体扔在你的脚下。你迅速离开帐篷，将整个帐篷点燃。一些人宣称他们能在浓烟中看见了那女人的脸庞在咧着嘴。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "烧死这个女巫！",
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
		if (!this.Const.DLC.Unhold)
		{
			return;
		}

		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (currentTile.Type == this.Const.World.TerrainType.Snow || currentTile.Type == this.Const.World.TerrainType.SnowyForest)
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
	}

});
