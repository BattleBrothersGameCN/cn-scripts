this.imprisoned_wildman_event <- this.inherit("scripts/events/event", {
	m = {
		Other = null,
		Wildman = null,
		Monk = null,
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.imprisoned_wildman";
		this.m.Title = "在路上……";
		this.m.Cooldown = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_41.png[/img]在行军途中，你遇到一排停着的货车。 你意识到这些货车是笼子，每辆车都囚禁着一只野兽。 沿着这排车走过去，你遇到各种各样的野兽。 一只弓着身子、喵喵叫的黑猫透过栅栏猛挥出致命的利爪。 你跳开，却退着撞上了另一个笼子，里面的熊咆哮着，震得铁笼剧烈作响。 值得庆幸的是，它那强有力的熊掌太粗大了，塞不进栅栏里。 另一个笼子发出蛇的嘶嘶声。\n\n 一个男人从一辆货车后面探出身来，往后一仰。 他神色慌张，仿佛正手淫时被你撞个正着。%SPEECH_ON%嘿！你是谁？ 你在这儿干什么？%SPEECH_OFF%你告诉那个陌生人你是 %companyname% 的队长。男人直起身子。%SPEECH_ON%噢，佣兵！我还以为我的好运早跑光了呢！ 听着，我遇上个麻烦，雇工们死活不肯帮忙。 他们不知道车上装的是什么时倒是不在乎，可那该死的篷布一掉下来，他们就没完没了地抱怨，说运这种货我给的钱根本不够！%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "你需要什么帮助？",
					function getResult( _event )
					{
						return this.World.Assets.getOrigin().getID() != "scenario.manhunters" ? "B" : "B2";
					}

				},
				{
					Text = "这不是我们自己的问题。",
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
			Text = "[img]gfx/ui/events/event_100.png[/img]驯兽师把你带到一辆马车前。 你马上就能看出他的雇工们辞工不干的原因：一个疯狂而反复无常的野人正坐在笼子里。 他的手腕磨破了皮，血沾在镣铐上，这是他企图逃跑的迹象。 饿得半死的野人啃着从那团风滚草般的胡子里支出来的树枝。 看到这种凄惨的景象，你抓住陌生人的衬衫，把他往货车上撞。%SPEECH_ON%你觉得那像动物吗？%SPEECH_OFF%驯兽师咧着嘴笑，露出象牙般洁白的牙齿。他为自己辩解。%SPEECH_ON%市民们听到了“未开化”野人的风声，希望能近距离看到他们。 我只是像任何商人一样满足这个新需求。 现在，我只需要有人把那具尸体从笼子里弄出来。%SPEECH_OFF%他指着笼子角落里的一具尸体。 野人向后一仰，咆哮着，走过去警惕地护着尸体坐下。 驯兽师摇了摇头。%SPEECH_ON%我的一个助手靠得太近了，嗯，是的。 我不能带着这些脏东西进城，所以我想你可以帮我把它弄出来。 当然，我会付很多钱。 一袋250克朗听起来不错吧？ 只要把手伸进去，把那个垃圾拉出来。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [],
			function start( _event )
			{
				this.Options.push({
					Text = "好吧，我会派个人进去。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 80 ? "C" : "D";
					}

				});

				if (_event.m.Wildman != null)
				{
					this.Options.push({
						Text = "我们队伍中的野人也许能帮上忙。",
						function getResult( _event )
						{
							return "Wildman";
						}

					});
				}

				if (_event.m.Monk != null)
				{
					this.Options.push({
						Text = "我们的僧侣似乎对此有些不安。",
						function getResult( _event )
						{
							return "Monk";
						}

					});
				}

				this.Options.push({
					Text = "我不会拿手下的生命来冒险。",
					function getResult( _event )
					{
						return "E";
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "B2",
			Text = "[img]gfx/ui/events/event_100.png[/img]驯兽师把你带到一辆马车前。 你马上就能看出他的雇工们辞工不干的原因：一个疯狂而反复无常的野人正坐在笼子里。 他的手腕磨破了皮，血沾在镣铐上，这是他企图逃跑的迹象。 饿得半死的野人啃着从那团风滚草般的胡子里支出来的树枝。 驯兽师咧嘴一笑，露出象牙般洁白的牙齿。%SPEECH_ON%市民们听到了“未开化”野人的风声，希望能近距离看到他们。 我只是像任何商人一样满足这个新需求。 现在，我只需要有人把那具尸体从笼子里弄出来。%SPEECH_OFF%他指着笼子角落里的一具尸体。 野人向后一仰，咆哮着，走过去警惕地护着尸体坐下。 驯兽师摇了摇头。%SPEECH_ON%我的一个助手靠得太近了，嗯，是的。 我不能带着这些脏东西进城，所以我想你可以帮我把它弄出来。 当然，我会付很多钱。 一袋250克朗听起来不错吧？ 只要把手伸进去，把那个垃圾拉出来。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [],
			function start( _event )
			{
				this.Options.push({
					Text = "好吧，我会派个人进去。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 80 ? "C" : "D";
					}

				});

				if (_event.m.Wildman != null)
				{
					this.Options.push({
						Text = "我们队伍中的野人也许能帮上忙。",
						function getResult( _event )
						{
							return "Wildman";
						}

					});
				}

				if (_event.m.Monk != null)
				{
					this.Options.push({
						Text = "我们的僧侣似乎对此有些不安。",
						function getResult( _event )
						{
							return "Monk";
						}

					});
				}

				this.Options.push({
					Text = "我不会拿手下的生命来冒险。",
					function getResult( _event )
					{
						return "E";
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_100.png[/img]%taskedbro% 受命把尸体从关着野人的笼子里清理出来。 他卷起袖子，双手伸向笼子。%SPEECH_ON%嘿，别紧张。慢点！%SPEECH_OFF%野人从尸体上爬起来，走到笼子的另一边。 佣兵很容易抓住尸体的靴子，把它拖向栅栏。 尸体像一堆丢弃的湿衣服那样瘫成一团，轻易就从栏杆间滑了出来，令人作呕。 尸体的内脏和四肢从货车的平台边缘垂落下来。 驯兽师高兴地欢呼。%SPEECH_ON%非常感谢你！ 而且你干起来看着好轻松！%SPEECH_OFF%%taskedbro% 盯着那具尸体，意识到自己差点就这个下场了。%SPEECH_ON%嗯，不客气。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好吧，至少我们没白干。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Other.getImagePath());
				this.World.Assets.addMoney(250);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]250[/color]克朗"
				});
				_event.m.Other.getBaseProperties().Initiative += 2;
				_event.m.Other.getBaseProperties().Bravery += 1;
				_event.m.Other.getSkills().update();
				this.List.push({
					id = 17,
					icon = "ui/icons/initiative.png",
					text = _event.m.Other.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+2[/color]主动值"
				});
				this.List.push({
					id = 17,
					icon = "ui/icons/bravery.png",
					text = _event.m.Other.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 决心"
				});
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_100.png[/img]%taskedbro% 的任务是把尸体弄出笼子。 他走近笼子，就像一个妓女在一个虔诚的小镇上站街拉客。 当他接近栅栏时，他笑得像野人的老朋友。%SPEECH_ON%嘿，老兄。你这具尸体不错。 真是具好尸体，绝对是我见过最好的尸体之一。 不如我把…它拿…出来…%SPEECH_OFF%佣兵刚把手伸进去，野人便猛地挥了出来。 他的动作太快了，几乎看不到。%taskedbro% 慢慢转身。 他的一只眼睛不见了，只剩一个黑洞洞的眼窝。 野人把眼球压在牙缝里，一团白色的浓浆像挤破的脓包一样迸出来，在他咀嚼时变成了黏糊糊的浆糊。 驯兽师扔给你一袋克朗，然后跑掉了。%SPEECH_ON%不是我的错！不关我的事！%SPEECH_OFF%%taskedbro% 晕了过去，几个复仇的兄弟刺死了被囚禁的野人。 所有关在笼子里的野兽都咆哮起来，好像你们刚刚杀了它们的首领。 你赶紧命令队员们离开商队，以免其中一只野兽逃脱并造成更大的伤害。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "真见鬼！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Other.getImagePath());
				local injury = _event.m.Other.addInjury([
					{
						ID = "injury.missing_eye",
						Threshold = 0.0,
						Script = "injury_permanent/missing_eye_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Other.getName() + " 遭受 " + injury.getNameOnly()
				});
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_100.png[/img]你告诉这个驯兽者，这是他个人的问题。他耸耸肩。%SPEECH_ON%是的，我没有怪你。 你比你看起来更聪明，佣兵。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "呃，谢谢。",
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
			ID = "Wildman",
			Text = "[img]gfx/ui/events/event_100.png[/img]如果队伍中有人能帮忙安抚这个被关在笼子里的野人，那大概是 %wildman%。他走向笼子，盯着里面。 两人互相嚎叫了几声。 你的野人用指关节敲打着铁栅栏，关在里面的那个也回敲了几下，发出低沉的叫声。 突然，%wildman% 抓住驯兽师的头，把他的脑袋狠狠撞在铁栏杆上。 你去救驯兽师，但被囚禁的野人眼中带着返祖般的凶怖，飞扑穿过笼子。 你向后退却确保自身安全，只能看着这个野人扑向驯兽师。 两个野人在他的脸上又拉又拽。 这个被打成脑震荡的家伙昏沉沉地大叫。%SPEECH_ON%我以为咱们说好——啊啊啊！%SPEECH_OFF%%wildman% 把拇指摁进那人的眼窝里，而被囚禁的野人则抓住驯兽师的嘴巴往下拉。 他的头顺着骨缝和筋腱被硬生生撕裂了。 当驯兽师的大脑从他舌头原来的位置掉出来时，有几个人呕吐了，这可真是可怕的“吐露心声”。 这个“看守”被解决了，%wildman% 看看你，又看看笼里的野人，做出了“我们能收留他么？”的手势。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "真恶心。他很完美。",
					function getResult( _event )
					{
						return "Wildman1";
					}

				},
				{
					Text = "不，他实在是太危险了。",
					function getResult( _event )
					{
						return "Wildman2";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Wildman.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Wildman1",
			Text = "[img]gfx/ui/events/event_100.png[/img]对于一个雇佣兵团来说，在暴力方面的杰出才能是很必要的。 你同意带走被囚禁的野人。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "欢迎加入战团。",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						_event.m.Dude = null;
						return "Animals";
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"wildman_background"
				]);
				_event.m.Dude.setTitle("展览动物");
				_event.m.Dude.getBackground().m.RawDescription = "在你和驯兽师，或者说奴隶主的斗争中，%name%被你“救”了出来。知恩图报之情突破了语言的障碍：曾经被奴役的野人现在为战团服务，忠于解救了他的人。";
				_event.m.Dude.getBackground().buildDescription(true);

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
			ID = "Wildman2",
			Text = "[img]gfx/ui/events/event_100.png[/img]你不认为那个被囚禁的野人会适应战团，但你还是释放了他。 他像女妖一样冲出笼子，向树林深处奔去。 他站在远处，不断嚎叫，直到再次跑掉。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我猜这是他表达感谢的方式。",
					function getResult( _event )
					{
						return "Animals";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "Monk",
			Text = "[img]gfx/ui/events/event_100.png[/img]僧侣 %monk% 双手合十，低头上前。 一副布道的做派，贤者的仪态，也可以说误入歧途的姿态。 他把驯兽师拉到一边。%SPEECH_ON%汝之所为，旧神不齿。%SPEECH_OFF%驯兽师笑着靠在笼子上，得意洋洋地交叉双臂。 他指出，在南方，他们认为奴隶制是自然秩序的一部分。 僧侣继续说。%SPEECH_ON%是的，但是你和这个野人都不奉行南方人的生活方式。你想趁他是个外来者就奴役他。他甚至不懂这层主奴关系，所以此举尤为恶劣，尤其不妥。 我的建议是让他为你工作，向你学习。 和他做朋友，你就会有一个终生的朋友——%SPEECH_OFF%被囚禁的野人把手穿过铁栅栏，手指插进了驯兽师的眼球。 他的脸被撕开了，像一块旧面包，颚骨裂成两截，像两只衣架似的吊着，舌头耷拉着，像一条被连根拔起的蛇。%monk% 满脸是血，吐了一地。%otherbrother% 摇了摇头。%SPEECH_ON%我想说他很适合 %companyname% …%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "真恶心。他很完美。",
					function getResult( _event )
					{
						return "Wildman1";
					}

				},
				{
					Text = "不，他实在是太危险了。",
					function getResult( _event )
					{
						return "Wildman2";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Monk.getImagePath());
				_event.m.Monk.worsenMood(1.0, "被他目睹的暴力所震惊");

				if (_event.m.Monk.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Monk.getMoodState()],
						text = _event.m.Monk.getName() + this.Const.MoodStateEvent[_event.m.Monk.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "Animals",
			Text = "[img]gfx/ui/events/event_47.png[/img]好吧，驯兽师走了，这些野兽也没人照料了。%randombrother% 上前询问应该如何处理它们。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "放它们出来。",
					function getResult( _event )
					{
						return "AnimalsFreed";
					}

				},
				{
					Text = "把它们全宰了。",
					function getResult( _event )
					{
						return "AnimalsSlaughtered";
					}

				},
				{
					Text = "别管它们。",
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
			ID = "AnimalsFreed",
			Text = "[img]gfx/ui/events/event_27.png[/img]你觉得把它们扔在这里饿死是不对的，可要是宰了吃肉，关在笼子里的野兽肉肯定腥膻得很。 你决定让它们离开笼子。 这些奇怪的动物大多径直朝树林走去，但有两只留在了后面：一条壮实的狗和一只戴着兜帽的猎鹰，它们似乎都在寻找主人。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你们俩都很适合我们。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item = this.new("scripts/items/accessory/wardog_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				item = this.new("scripts/items/accessory/falcon_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了一个 " + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "AnimalsSlaughtered",
			Text = "[img]gfx/ui/events/event_14.png[/img]让这些动物在这里饿死腐烂掉是一种罪过。 也是对肉食美味的一种可怕的浪费。 你下令宰了那些动物。 把这群无助的大小野兽一一刺死砍死，简单却残酷。 熊是最后一个死的，它不肯认命。 它设法将 %hurtbro% 拽近，狠狠挠了一爪，随后就被你的手下慢慢折磨致死。 其余的载重货车都被翻了个底朝天，被洗劫一空。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "不错的收获。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item;
				_event.m.Other.addLightInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Other.getName() + "受到了轻微伤"
				});
				local money = this.Math.rand(200, 500);
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color]克朗"
				});
				item = this.new("scripts/items/supplies/cured_venison_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				item = this.new("scripts/items/supplies/smoked_ham_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				item = this.new("scripts/items/supplies/strange_meat_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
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

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
		{
			return;
		}

		local candidate_wildman = [];
		local candidate_monk = [];
		local candidate_other = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.wildman")
			{
				candidate_wildman.push(bro);
			}
			else if (bro.getBackground().getID() == "background.monk")
			{
				candidate_monk.push(bro);
			}
			else if (!bro.getSkills().hasSkill("injury.missing_eye"))
			{
				candidate_other.push(bro);
			}
		}

		if (candidate_other.len() == 0)
		{
			return;
		}

		if (candidate_wildman.len() != 0)
		{
			this.m.Wildman = candidate_wildman[this.Math.rand(0, candidate_wildman.len() - 1)];
		}

		if (candidate_monk.len() != 0)
		{
			this.m.Monk = candidate_monk[this.Math.rand(0, candidate_monk.len() - 1)];
		}

		this.m.Other = candidate_other[this.Math.rand(0, candidate_other.len() - 1)];
		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"wildman",
			this.m.Wildman != null ? this.m.Wildman.getNameOnly() : ""
		]);
		_vars.push([
			"wildmanfull",
			this.m.Wildman != null ? this.m.Wildman.getName() : ""
		]);
		_vars.push([
			"monk",
			this.m.Monk != null ? this.m.Monk.getNameOnly() : ""
		]);
		_vars.push([
			"monkfull",
			this.m.Monk != null ? this.m.Monk.getName() : ""
		]);
		_vars.push([
			"hurtbro",
			this.m.Other != null ? this.m.Other.getName() : ""
		]);
		_vars.push([
			"taskedbro",
			this.m.Other != null ? this.m.Other.getName() : ""
		]);
		_vars.push([
			"otherbrother",
			this.m.Other != null ? this.m.Other.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.Wildman = null;
		this.m.Monk = null;
		this.m.Other = null;
		this.m.Dude = null;
	}

});
