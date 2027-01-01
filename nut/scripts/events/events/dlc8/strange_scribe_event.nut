this.strange_scribe_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Dude = null,
		Minstrel = null,
		Killer = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.strange_scribe";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_31.png[/img]{当你在%townname%的时候，你被一个你在当地贵族周围看到的人拦住了。他穿着一件黑色的斗篷，深深地把脸藏在兜帽里。他很可疑。自然，%anatomist%解剖学家把他视为科学观察对象之一。那人鞠躬致意。%SPEECH_ON%我对你的工作非常敬重，%anatomist%。我们读了很多你的论文。%SPEECH_OFF%你把手放在剑上，等着看看会发生什么。那人继续说道。%SPEECH_ON%我们想邀请你一起用餐，把有关身体的要事讨论得再……深入些。%SPEECH_OFF%你走到那人与解剖学家之间，问这个“我们”是谁。那人说他是一群研究人体问题的抄写员和学者中的一员。他们还研究那些生来适于行禽兽之事的躯体，也就是世上的怪物。%SPEECH_ON%当然，我们对人这种野兽尤其感兴趣……尤其是人丧失人性之后。%SPEECH_OFF%由于有这么多的阴谋诡计在蔓延，你并不惊讶解剖学家想跟着这个奇怪的抄写员去了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我跟你一起走。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				},
				{
					Text = "这太可疑了。",
					function getResult( _event )
					{
						return "G";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Minstrel != null)
				{
					this.Options.push({
						Text = "吟游诗人%minstrel%是不是知道些什么？",
						function getResult( _event )
						{
							return "D";
						}

					});
				}

				if (_event.m.Killer != null)
				{
					this.Options.push({
						Text = "等等，咱们团里的杀人犯%killer%去哪儿了？",
						function getResult( _event )
						{
							return "F";
						}

					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_31.png[/img]{如果%anatomist%要去镇上任何地方，那么肯定不会孤身一人。你跟着他，手一直握着剑柄。这个陌生人邀请你来到一个美丽的石头房子，从每个窗户里都可以看到烛光。在里面，你很快就被引到了应该是用餐的桌子旁边，但却发现一个皮肉几乎要脱落的苍白男子横在桌子上。这个陌生的抄写员像一个烹饪了自己最好的菜肴的厨师一样鞠躬致意。%SPEECH_ON%我们相信这是僵尸，一个已经死去但又复活的人。%SPEECH_OFF%这个奇怪的抄写员卷起袖子，把手臂悬在腐朽的尸体上方。它的下颌突然向左右移动，嘴巴大张，白色的双眼翻动。%anatomist%只是往后靠着，表示这很“有趣”。两个人开始交谈，而你紧张不安地摸着剑柄，以防这个“僵尸”试图逃跑。当两人结束时，%anatomist%和这位抄写员取出羽毛笔，在彼此的厚书上签字，同时祝贺对方的成果。\n\n整个事件让你感到非常不安，你注意到僵尸额头上似乎有一滴汗，但是还没来得及说什么，你就被赶出了屋子。无论他们讨论了什么，解剖学家都变得充满了活力。他小心翼翼地说道。%SPEECH_ON%当然，这个生物是假的，我当然注意到了。然而，这让我对当地人的创作深度有了更多的了解。从这样的创造力中，可以获得一些东西，因为人的想象从崇高和真实中悄然创造，并根据自己的直觉推断出尚无科学描述的东西。即使在当地迷信和把戏的重重迷雾中，我也能取得很大的进步。%SPEECH_OFF%好吧，你提到你知道这是假的，因为那个据说死了的蠢货在出汗。解剖学家点了点头，说你可能没有诊断考察的眼力，但凭你的市井智慧也足以明察秋毫。你只是点了点头，希望他的话是善意的。}",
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
				_event.m.Anatomist.improveMood(0.75, "学会了如何更好地和外行人打交道");

				if (_event.m.Anatomist.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				local fatigueBoost = this.Math.rand(1, 3);
				_event.m.Anatomist.getBaseProperties().Stamina += fatigueBoost;
				_event.m.Anatomist.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/fatigue.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + fatigueBoost + "[/color] 疲劳值"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_97.png[/img]{你同意让解剖学家走，但你要一起前往。这引起了那个奇怪的抄写员的注意。他似乎不太愿意再继续，失去了最初邀请时的兴致。当你转过一个拐角时，他发出了一声尖锐的鸟叫，几个人走出来，你拔出剑，把%anatomist%推了回去。其中一个人试图袭击你，虽然你最近不太适合战斗，但你迅速格挡，把他击退了，并使他放弃了进一步袭击。抄写员和他的手下急忙离开，说你不值得。%anatomist%看起来很失望。%SPEECH_ON%啊，我懂了。这是个骗局，一个既富有创造性又犯罪的尝试。%SPEECH_OFF%环顾四周，你意识到你的钱袋不见了。你扭头正好看到一个孩子拿着钱袋往空中一抛，另一个攀在檐沟上的孩子一把接住。%anatomist%站在你身边，仰头看着，为这些小混蛋的精巧布局着迷。%SPEECH_ON%看来，一个罪犯失败后，另一个人可能会取而代之。这样轮番消耗下去，罪犯们总能得手。有趣。%SPEECH_OFF%解剖学家突然意识到腰间也轻了些，发现他的钱包也被偷了。你向他身后看去，又看到另一个孩子像老鼠偷奶酪一样跑开了。另一个孩子跑过来，当他没有东西可以偷的时候，试图扒窃你。生气的男孩双手空空地喊道。%SPEECH_ON%找份工作吧！%SPEECH_OFF%叹了口气，你说是时候回到战团了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死的淘气鬼。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(-175);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]175[/color]克朗"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_51.png[/img]{你同意让%anatomist%和那个奇怪的抄写员交谈，但是在你走下街道之前，吟游诗人%minstrel%走上前来，面带微笑指着他。%SPEECH_ON%%fakescribe%！你这些天在忙什么呢？这是你新的骗局吗？%SPEECH_OFF%奇怪的抄写员清了清嗓子，他伸出双手，又清了清嗓子，似乎准备深入地谈论某个主题，但随后叹了口气，向后甩开斗篷。一个年轻而不怎么学术的小伙子显露出来。他摇了摇头。%SPEECH_ON%在大城市里生活很艰难，%minstrel%。你过得怎么样？%SPEECH_OFF%两人聊了一会儿，你和%anatomist%困惑地望着他们。最终，两个吟游诗人转向你，%minstrel%先开了口。%SPEECH_ON%队长，这是%fakescribe%。他在%townname%处境艰难。他和我很像，是一个废柴的战士，但也是一个有活力、有勇气的人，一个只需一点时间就能找到真正内在实力的人，尤其是在有女人的情况下。你怎么说，让他来%companyname%？%SPEECH_OFF%%fakescribe%摇了摇头。%SPEECH_ON%咳，呃，在女人面前，我可从来没能，嗯，找着那股劲儿。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "可以，他可以一起来。",
					function getResult( _event )
					{
						return "E";
					}

				},
				{
					Text = "我们不需要另一个江湖骗子。",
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
					"minstrel_background"
				]);
				_event.m.Dude.getBackground().m.RawDescription = "{%name%用他的吟游诗人天赋在街头行骗。在另一位吟游诗人的担保下，他加入了%companyname%，和战团一起游历谋生。希望这名骗子佣兵能像他常说的那样，“演着演着就入戏了”。}";
				_event.m.Dude.getBackground().buildDescription(true);
				this.Characters.push(_event.m.Minstrel.getImagePath());
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_51.png[/img]{你没花一分钱招募费就收下了这位吟游诗人。%anatomist% 解剖学家似乎有些沮丧，表示他渴望得到罕见的知识，但整个世界似乎只提供了骗局和虚假。微笑着，你告诉他就当是学了点街头知识。他也微笑着回道。%SPEECH_ON%是啊，也许我应该多获取一些这样的……街头智慧。%SPEECH_OFF%不是，是街头知识。 “街头智慧”听起来很荒谬。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "%anatomist%，振作起来。",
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
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "[img]gfx/ui/events/event_12.png[/img]{你同意让这位解剖学家和奇怪的抄写员继续他们的对话，并自己跟上。他带你来到一条相当可疑的小巷的开头。他脸上露出狂野的笑容，慢慢地从袖子里拔出匕首，突然一把刀插穿了他的脸，一丝钢光在他的嘴里闪烁。他呜咽着，另一把刀快速地砍断了他的喉咙。 %killer%，据说是在逃的凶手，从小巷里走出来。%SPEECH_ON%队长，还有，呃，解剖学家？殡仪师？这个人是个杀人犯。而且还插手了我的……呃……买卖。%SPEECH_OFF%他把尸体扔在地上，开始脱开披风，揭露这个所谓的抄写员实际上装备精良。凶手砍下了一只耳朵揣进口袋，然后点头示意。%SPEECH_ON%嘿，看来我们得到了一些免费的装备，不是吗？但我们最好把尸体藏起来。这个人给人一种很了不起的形象，有人可能会对他的缺席产生怀疑。%SPEECH_OFF%无论什么情况，你都不知道该相信什么或谁，但一具尸体把血流得你满靴子都是总是不太好看。当然，在愉快地剥下它的装备之后，你把尸体藏了起来。%anatomist%似乎对%killer%感到不安。他提到听那在逃凶手的口气，像是在即兴杜撰，用外行的话说就是在“演戏”。既然事情已经发生了，你只是让他帮忙把装备搬回库存中。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "就当是他说的那么回事吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.worsenMood(0.75, "目击了一起残忍的谋杀案");

				if (_event.m.Anatomist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				local attackBoost = this.Math.rand(1, 3);
				local resolveBoost = this.Math.rand(1, 3);
				_event.m.Killer.getBaseProperties().MeleeSkill += attackBoost;
				_event.m.Killer.getBaseProperties().Bravery += resolveBoost;
				_event.m.Killer.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/melee_skill.png",
					text = _event.m.Killer.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + attackBoost + "[/color] 决心"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Killer.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolveBoost + "[/color] 决心"
				});
				local armors = [
					"armor/padded_leather",
					"armor/patched_mail_shirt",
					"armor/leather_lamellar"
				];
				local weapons = [
					"weapons/dagger",
					"weapons/dagger",
					"weapons/dagger",
					"weapons/rondel_dagger"
				];
				local armor = this.new("scripts/items/" + armors[this.Math.rand(0, armors.len() - 1)]);
				armor.setCondition(this.Math.max(1, armor.getConditionMax() * this.Math.rand(10, 40) * 0.01));
				this.World.Assets.getStash().add(armor);
				this.List.push({
					id = 10,
					icon = "ui/items/" + armor.getIcon(),
					text = "你获得了" + armor.getName()
				});
				local weapon = this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]);
				weapon.setCondition(this.Math.max(1, weapon.getConditionMax() * this.Math.rand(10, 40) * 0.01));
				this.World.Assets.getStash().add(weapon);
				this.List.push({
					id = 10,
					icon = "ui/items/" + weapon.getIcon(),
					text = "你获得了" + weapon.getName()
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Killer.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_31.png[/img]{你说这种情况太过可疑，不值得冒险。%anatomist%说对外行人来说，所有知识都是可疑的。你告诉他，这个“外行人”已经足够聪明地嗅到了麻烦的味道，就是这样。解剖学家很不高兴，但你宁愿他生闷气，也不愿意他死去。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "长点心吧，自作聪明的家伙。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.worsenMood(1.0, "被剥夺了研究机会");

				if (_event.m.Anatomist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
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

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.isSouthern() || t.isMilitary() || t.getSize() < 2)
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
		local minstrelCandidates = [];
		local killerCandidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomistCandidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.minstrel")
			{
				minstrelCandidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.killer_on_the_run")
			{
				killerCandidates.push(bro);
			}
		}

		if (minstrelCandidates.len() > 0 && this.World.getPlayerRoster().getSize() < this.World.Assets.getBrothersMax())
		{
			this.m.Minstrel = minstrelCandidates[this.Math.rand(0, minstrelCandidates.len() - 1)];
		}

		if (killerCandidates.len() > 0)
		{
			this.m.Killer = killerCandidates[this.Math.rand(0, killerCandidates.len() - 1)];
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
			"minstrel",
			this.m.Minstrel != null ? this.m.Minstrel.getNameOnly() : ""
		]);
		_vars.push([
			"killer",
			this.m.Killer != null ? this.m.Killer.getName() : ""
		]);
		_vars.push([
			"fakescribe",
			this.m.Dude != null ? this.m.Dude.getNameOnly() : ""
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Dude = null;
		this.m.Minstrel = null;
		this.m.Killer = null;
		this.m.Town = null;
	}

});
