this.greenskins_pet_goblin_event <- this.inherit("scripts/events/event", {
	m = {
		HurtBro = null
	},
	function create()
	{
		this.m.ID = "event.crisis.greenskins_pet_goblin";
		this.m.Title = "在途中……";
		this.m.Cooldown = 80.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_25.png[/img]当你穿过森林时，你来到一片空地上，那里有一间小茅屋。 墙上挂着捕熊器，屋檐上挂着松鼠皮，窗户的角落里挂满了湿漉漉的树叶。 一位老人坐在门廊上的椅子上摇来摇去。 他拿着一把弩瞄准你。%SPEECH_ON%这是我的财产。%SPEECH_OFF%有一条链子从他的椅子扶手一直延伸到木屋门底的小活门。 它随着那个人的谈话轻微地移动了一下，那个人转过身，用那把弩顶着门。%SPEECH_ON%你给我安静！现在你，拿着剑的人，和你所有的朋友，走吧。 再走错一步，也就是再往我这边走一步，我就一箭射穿你的屁股。%SPEECH_OFF%%randombrother% 悄悄来到你身边。%SPEECH_ON%我们该怎么办，先生？%SPEECH_OFF%",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "让我们走近点看看。",
					function getResult( _event )
					{
						if (this.Math.rand(1, 100) <= 50)
						{
							return "C";
						}
						else
						{
							return "D";
						}
					}

				},
				{
					Text = "我们没空理睬疯子。",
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
			Text = "[img]gfx/ui/events/event_25.png[/img]你没有理由再冒犯这位老人，所以你让大家离他和他的小屋远点。 老人用怀疑的目光看着你前进的每一步。%SPEECH_ON%嗯哼，祝你们今天过得愉快。%SPEECH_OFF%你点头回应。%SPEECH_ON%好的，你也一样。%SPEECH_OFF%链条又动了一下，随即又传来一声“嘘”。 谁知道这到底是怎么回事，但战团有它自己的任务。",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "祝你过得愉快。 ",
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
			ID = "C",
			Text = "[img]gfx/ui/events/event_25.png[/img]你向前迈了一步。老人从椅子上一跃而起，吐了一口唾沫。%SPEECH_ON%混蛋。%SPEECH_OFF%他端起弩，从腰间射了一箭。弩矢偏得老远，飞进了树林，敲打着树枝和灌木噼啪作响。%randombrother% 冲上门廊，把那男人扑倒在地。%SPEECH_ON%把你那嫖客的脏手拿开，你、你、你这嫖客！%SPEECH_OFF%当那个人又啐又踢的时候，你平静地走上门廊，打开他小屋的门。铁链刷地划过地板，骤然绷紧。一个黑暗的身影缩进角落，沿着墙壁往高处乱爬，拼命想挣出镣铐允许的范围。你拿起火把，朝黑暗中挥去。在那里，你看清了被囚禁的家伙。老人在门廊里大喊。%SPEECH_ON%你别来烦我们！现在就走，别管我们！%SPEECH_OFF%在那里，躲避着火把火光的，是个地精。",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "你为什么在这里拴着一个地精？",
					function getResult( _event )
					{
						return "F";
					}

				},
				{
					Text = "最好现在杀了它。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_25.png[/img]你向前迈了一步。老人从椅子上一跃而起，吐了一口唾沫。%SPEECH_ON%混蛋，我警告过你们！我把话说得清清楚楚！%SPEECH_OFF%他端起弩，从腰间射了一箭。弩矢飞过你的肩膀，射穿了 %hurtbro% 的手臂。佣兵往下看，一根弩矢的羽毛从伤口的一端摇摇欲坠，一根血淋淋的箭杆从另一端抖动着。他坐了下来。%SPEECH_ON%我操。%SPEECH_OFF%%randombrother% 尖叫着向前冲。当老人试图重新上弦装填时，雇佣兵把弩踢开，把射手掀翻在地。你告诉佣兵留他一命。当那个人又啐又踢的时候，你平静地走到门廊，打开他小屋的门。当门猛然敞开，铁链刷地划过地板，骤然绷紧。一个黑暗的身影缩进角落，沿着墙壁往高处乱爬，拼命想挣出镣铐允许的范围。你拿起火把，朝黑暗中挥去。在那里，你看清了被囚禁的家伙。老人在门廊里大喊。%SPEECH_ON%你别来烦我们！现在就走，别管我们！%SPEECH_OFF%在那里，躲避着火把火光的，是个地精。",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "你为什么在这里拴着一个地精？",
					function getResult( _event )
					{
						return "F";
					}

				},
				{
					Text = "最好现在杀了它。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HurtBro.getImagePath());
				local injury = _event.m.HurtBro.addInjury(this.Const.Injury.PiercedArm);
				this.List = [
					{
						id = 10,
						icon = injury.getIcon(),
						text = _event.m.HurtBro.getName() + " 遭受 " + injury.getNameOnly()
					}
				];
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_25.png[/img]你拔出剑，走进木屋。那个老人大声呼唤你。所有的威胁和傲慢都消失了。他近乎疯狂地恳求你不要伤害那个地精。但你偏要这么做，用利刃刺穿绿皮的胸膛。它顶着剑刃剧烈抽搐，用黏糊糊、令人作呕的手指死死抓住剑身。它眼里的光芒渐渐熄灭，手也随之松开。你拔出利刃，在裤子上擦去剑上的血。悲伤仿佛以一种看不见的力量使他恢复了活力，老人大哭着，挣扎着站了起来。他抽出一把匕首向你扑来，但是 %randombrother% 用自己的匕首挡下了他，把刀刃深深捅进他胸口下方。鲜血喷涌着漫过刀柄，他的心脏剧烈搏动着最后几下生命。老人双膝发软，滑倒下去，紧紧抓住凶手的手臂。%SPEECH_ON%残忍的生物…残忍…%SPEECH_OFF%他瘫倒在地板上。你命令战团搜查木屋，能拿多少就拿多少。",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "安息吧，隐士。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoralReputation(-1);
				local item = this.new("scripts/items/weapons/light_crossbow");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				item = this.new("scripts/items/weapons/dagger");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/supplies/roots_and_berries_item");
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
			Text = "[img]gfx/ui/events/event_25.png[/img]一直盯着地精，你问他为什么把一个绿皮绑在他的小屋里。 隐士对着地板哭泣。%SPEECH_ON%他是一个朋友！我惟一的朋友！%SPEECH_OFF%",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "你一定是疯了，隐士。疯了！",
					function getResult( _event )
					{
						return "G";
					}

				},
				{
					Text = "谁会拴住一个朋友呢？",
					function getResult( _event )
					{
						return "H";
					}

				},
				{
					Text = "这个地精一旦获得自由，就会向他真正的朋友报信！",
					function getResult( _event )
					{
						return "I";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_25.png[/img]你从木屋里撤退，蹲在老人面前。 他挣扎着乞求着。%SPEECH_ON%求你，不要杀了他！%SPEECH_OFF%那人疯了，你直截了当地告诉他这一点。 他对着门廊的地板抽泣着，呼出的气把木屑吹向空中。 最后，他放松呼吸，平静下来。%SPEECH_ON%你们是对的。我脑子不太清醒。 几天前我在一个陷阱里找到了那个地精，把他带回家，治好了他。 在这些地方我没有同伴。 很孤独，你懂的。%SPEECH_OFF%你捡起弩，重新装上弩矢，然后把它交给老人。%SPEECH_ON%你能做到吗？%SPEECH_OFF%老人凝视着那把弩。 他眨了几下眼睛，点了点头。 你的佣兵们放开他。 他拿着弩走进小屋。 他的瞄准并不坚定，嘴里还嘟囔着道歉的话。 地精蜷成一团，用它那病态的手保护着自己。%SPEECH_ON%我对不起你。非常抱歉。%SPEECH_OFF%老人做好发射的准备，手指搭上扳机，却突然将弩矢抵在自己下巴底下，扣动扳机。他瘫倒在地，弩矢铮的一声钉进天花板，稀稀落落的鲜血从羽毛上滴落下来。 你摇摇头，走进小屋，亲手杀死了地精。 完事后，你告诉队员们去搜查那间小屋，尽他们所能把东西拿走。",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "该死。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item = this.new("scripts/items/weapons/light_crossbow");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/supplies/roots_and_berries_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "H",
			Text = "[img]gfx/ui/events/event_25.png[/img]小心翼翼地，你回到老人身边。你提起铁链抖了抖，问那个人。%SPEECH_ON%一个被你拴着的朋友？如果他是你真正的朋友，你就不需要锁链了，不是吗？%SPEECH_OFF%隐士耸耸肩。%SPEECH_ON%你是对的。放开我，我要向你证明他是个真正的朋友。%SPEECH_OFF%你让那个人站起来，让他“证明”一下。他拍拍衣服上的灰尘，走进木屋。随着地精往后退了一步，铁链稍稍松了一点。隐士蹲在这个绿皮面前，伸出一只手。%SPEECH_ON%嘿，伙计。%SPEECH_OFF%当他伸手要解开绿皮的枷锁时，地精咆哮着猛扑上前，一口咬住了他的脸。你冲进小木屋，把地精踢了回去。它跌在墙角，嘴边还挂着血肉。%randombrother% 一剑刺穿了这个畜生的脸。老人惨叫一声，满脸是血。%SPEECH_ON%你是对的，我心里清楚，可是我的心…太痛了。%SPEECH_OFF%仔细一看，你发现他原本长着鼻子的地方，如今只剩一个渗血的猩红豁口。隐士蜷成一团，指了指木屋对面。%SPEECH_ON%就在那边地板下面，灰尘被动过的地方。我已经不再需要它了。%SPEECH_OFF%你点了点头，告诉 %randombrother% 去给隐士包扎。战团的其他人开始拆地板，查看下面的夹层空间。拿走需要的东西后，你告诉队员们是时候离开了。隐士回到他的摇椅上坐下。他掌心朝上把双手放在膝盖上，鲜血沿着手指流了下来，更多的血从一个注定会溃烂的伤口滴落。你能听到他每一次呼吸都被血呛着。%SPEECH_ON%我早该躲起来的。我一直都是这么做的。为什么这次我没有躲起来？%SPEECH_OFF%",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "别紧张。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				if (this.World.Assets.getMedicine() >= 2)
				{
					this.World.Assets.addMedicine(-2);
					this.List.push({
						id = 10,
						icon = "ui/icons/asset_medicine.png",
						text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]-2[/color]点医疗用品。"
					});
				}

				local r = this.Math.rand(1, 4);
				local item;

				if (r == 1)
				{
					item = this.new("scripts/items/weapons/named/named_axe");
				}
				else if (r == 2)
				{
					item = this.new("scripts/items/weapons/named/named_spear");
				}
				else if (r == 3)
				{
					item = this.new("scripts/items/helmets/named/wolf_helmet");
				}
				else if (r == 4)
				{
					item = this.new("scripts/items/armor/named/black_leather_armor");
				}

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
			ID = "I",
			Text = "[img]gfx/ui/events/event_25.png[/img]你从木屋里出来，对着那个人大喊。%SPEECH_ON%你到底在搞什么鬼？要是那东西挣脱了锁链，它会跑到最近的绿皮营地，把他们的愤怒带到这片土地上！%SPEECH_OFF%老人朝铁链点了点头。%SPEECH_ON%我的好朋友很安全，陌生人，你不必担心。你根本不知道他是谁，也不知道他的性格！%SPEECH_OFF%你一拳把那个人打倒在地，然后蹲下身子，让他好好地听你说话。%SPEECH_ON%那东西不是你的朋友。它是个祸害。%SPEECH_OFF%你向 %randombrother% 点头示意，他迅速进入木屋，很快用匕首杀死了地精。老人叫道，血已经在他的牙齿间凝结成暗红的血痂。%SPEECH_ON%但这是为什么？他对你做了什么？杀了像他这样的生物，你有什么荣誉可言？%SPEECH_OFF%你对那个疯子摇了摇头，然后命令战团的其他人散开去搜寻物品。当他们搜完后，你把老人留在他的木屋和他那死去的朋友身旁。",
			Banner = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "真是个疯子。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item = this.new("scripts/items/weapons/light_crossbow");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/weapons/knife");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/supplies/roots_and_berries_item");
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
		if (!this.World.FactionManager.isGreenskinInvasion())
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Forest && currentTile.Type != this.Const.World.TerrainType.LeaveForest && currentTile.Type != this.Const.World.TerrainType.AutumnForest)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			local d = playerTile.getDistanceTo(t.getTile());

			if (d <= 5)
			{
				return;
			}
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];

		foreach( bro in brothers )
		{
			if (!bro.getSkills().hasSkillOfType(this.Const.SkillType.TemporaryInjury))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.HurtBro = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hurtbro",
			this.m.HurtBro.getName()
		]);
	}

	function onClear()
	{
		this.m.HurtBro = null;
	}

});
