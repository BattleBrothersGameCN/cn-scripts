this.anatomist_vs_dog_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Houndmaster = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_vs_dog";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_27.png[/img]{解剖学家%anatomist%过来找你，提出了一个可怕的想法：他想取一只战团的狗来进行解剖。你问他是否是打算杀死这只狗。他把脑袋偏过来又偏过去，像在权衡两种选择。%SPEECH_ON%依我看，站在犬类的立场上，在我们动手解剖之前就断了气，对它倒是最好的。%SPEECH_OFF%解剖学家解释说，狗用于研究并不罕见，并且这种要求将有助于更好地理解恐狼，而恐狼显然和狗有着某种关系。你觉得弟兄们多半接受不了杀掉自家战犬这种事，便告诉他，外头游荡的癞皮狗成百上千，随便找一条就是。他摇摇头。%SPEECH_ON%几乎可以肯定，所有的狗都是恐狼的远亲。不过战犬品种特殊，无疑和我们关心的恐狼最为接近。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "是的，请做吧。",
					function getResult( _event )
					{
						if (_event.m.Houndmaster != null)
						{
							return "E";
						}
						else if (this.Math.rand(1, 100) <= 50)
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
					Text = "不，我不这么认为。",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_37.png[/img]{你点头告诉这个人去做他必须做的事情。依你看，你来这儿就是为了帮解剖学家们做研究，有时难免要耗费些战团的财产。这回耗费的恰好是一条战犬。%anatomist%兴高采烈地动身去了。你听见狗项圈叮当作响，紧接着是一声短促的哀号。你忽略了接下来的声音。\n\n%anatomist%最终带着沾满血迹的手出现了。他点头表示样本令人满意，并从它的战斗精神中学到了很多东西。你告诉他埋葬这条狗。他看上去很厌恶，但是你瞪了他一眼，他便退缩了，说他会好好安葬它。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "安息吧，狗。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				_event.m.Anatomist.m.XP = this.Const.LevelXP[_event.m.Anatomist.getLevel()];
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/level.png",
					text = _event.m.Anatomist.getName() + "升级了。"
				});
				local numWardogsToLose = 1;
				local stash = this.World.Assets.getStash().getItems();

				foreach( i, item in stash )
				{
					if (item != null && (item.getID() == "accessory.wardog" || item.getID() == "accessory.armored_wardog" || item.getID() == "accessory.warhound" || item.getID() == "accessory.armored_warhound"))
					{
						numWardogsToLose = --numWardogsToLose;
						stash[i] = null;
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + item.getName()
						});
						break;
					}
				}

				if (numWardogsToLose != 0)
				{
					local brothers = this.World.getPlayerRoster().getAll();

					foreach( bro in brothers )
					{
						local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);

						if (item != null && (item.getID() == "accessory.wardog" || item.getID() == "accessory.armored_wardog" || item.getID() == "accessory.warhound" || item.getID() == "accessory.armored_warhound"))
						{
							numWardogsToLose = --numWardogsToLose;
							bro.getItems().unequip(item);
							this.List.push({
								id = 10,
								icon = "ui/items/" + item.getIcon(),
								text = "你失去了" + item.getName()
							});
							break;
						}
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_19.png[/img]{你让解剖学家%anatomist%开始操作。他笑得像孩子拿到了第一份礼物。他走开后，你开始怀疑自己是否做出了正确的选择。你听到解剖学家正在和狗搏斗，听到狗项圈的撞击声和被激怒的吼叫声。你等着听到狗惨叫，但却听到了一个明显是人的声音，甚至有一点点女性化。你朝着声音飞奔而去，一条大狗从你身边飞奔而过。你发现%anatomist%倒在地上，捂着一只手。也许他并不气馁，也许只是想从中学点什么，解剖学家自言自语，用些空洞的科学说辞安慰着自己。%SPEECH_ON%啊，我想这证明了它确实有一点恐狼的血统。%SPEECH_OFF%不管%anatomist%能从那道流血的伤口里学到什么，狗已经跑得无影无踪了。它想必也明白，这场背叛并非无缘无故。就算它有恐狼的血统，终究也有普通狗的血统。哪怕是条狗，也知道主人什么时候背叛了它。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "清洗那个伤口。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				local injury = _event.m.Anatomist.addInjury([
					{
						ID = "injury.missing_finger",
						Threshold = 0.0,
						Script = "injury_permanent/missing_finger_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Anatomist.getName() + " 遭受 " + injury.getNameOnly()
				});
				local numWardogsToLose = 1;
				local stash = this.World.Assets.getStash().getItems();

				foreach( i, item in stash )
				{
					if (item != null && (item.getID() == "accessory.wardog" || item.getID() == "accessory.armored_wardog" || item.getID() == "accessory.warhound" || item.getID() == "accessory.armored_warhound"))
					{
						numWardogsToLose = --numWardogsToLose;
						stash[i] = null;
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + item.getName()
						});
						break;
					}
				}

				if (numWardogsToLose != 0)
				{
					local brothers = this.World.getPlayerRoster().getAll();

					foreach( bro in brothers )
					{
						local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);

						if (item != null && (item.getID() == "accessory.wardog" || item.getID() == "accessory.armored_wardog" || item.getID() == "accessory.warhound" || item.getID() == "accessory.armored_warhound"))
						{
							numWardogsToLose = --numWardogsToLose;
							bro.getItems().unequip(item);
							this.List.push({
								id = 10,
								icon = "ui/items/" + item.getIcon(),
								text = "你失去了" + item.getName()
							});
							break;
						}
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_27.png[/img]{%anatomist%叹了口气，没怎么争辩，终于认了，耷拉着肩膀走开了。你琢磨着，要是他也长了条尾巴，这会儿是不是正夹在两腿之间。恰在此时，他原本打算研究的那条狗摇着尾巴出现了，嘴里还叼着根木棍。它把木棍放在你的脚下，但当你去捡起来时，狗却咆哮着将它抢走了。或许这些奇怪的生物应该被研究一下……}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好吧，你这个小杂种……",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				_event.m.Anatomist.worsenMood(0.5, "没能获准研究一条战犬。");
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_06.png[/img]{你让%anatomist%按他的意愿去做。如果你的工作是帮助他们完成科学任务，那么这样的事件将成为其中的一部分。不远处传来解剖学家和狗扭打的动静，他想把狗按住，给它个痛快。接着旁边传来一声男人的怒喝，扭打声听来分明成了人与人之间的斗殴，呼喊声、咒骂声接连响起，还夹着求饶声。你意识到你完全忘记了战团的驯犬师。你赶紧走过去，发现%houndmaster%正在用狗绳鞭打解剖学家，并偶尔出手打他。%SPEECH_ON%疼吗？这样呢？告诉我，你流血时能学到什么？老子要是把你满嘴的牙都他妈打成粉，你猜尝起来是什么味儿，嗯？%SPEECH_OFF%你叹了口气，走过去把驯犬师拉开。%houndmaster%辩解说%anatomist%试图杀死其中一只狗。你摆摆手敷衍过去，说兴许是哪里没说清楚。你看着满身鲜血的解剖学家，并告诉他远离狗。没等他含着满嘴的血抗议说明明是你准他动手的，你便转身走开了。}",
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
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Houndmaster.getImagePath());
				_event.m.Anatomist.addHeavyInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Anatomist.getName() + "遭受重伤"
				});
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
		local anatomistCandidates = [];
		local houndmasterCandidates = [];
		local numWardogs = 0;

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist" && bro.getLevel() <= 6)
			{
				anatomistCandidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.houndmaster")
			{
				houndmasterCandidates.push(bro);
			}

			local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);

			if (item != null && (item.getID() == "accessory.wardog" || item.getID() == "accessory.armored_wardog" || item.getID() == "accessory.warhound" || item.getID() == "accessory.armored_warhound"))
			{
				numWardogs = ++numWardogs;
			}
		}

		if (houndmasterCandidates.len() > 0)
		{
			this.m.Houndmaster = houndmasterCandidates[this.Math.rand(0, houndmasterCandidates.len() - 1)];
		}

		if (anatomistCandidates.len() == 0)
		{
			return;
		}

		if (numWardogs < 1)
		{
			local stash = this.World.Assets.getStash().getItems();

			foreach( item in stash )
			{
				if (item != null && (item.getID() == "accessory.wardog" || item.getID() == "accessory.armored_wardog" || item.getID() == "accessory.warhound" || item.getID() == "accessory.armored_warhound"))
				{
					numWardogs = ++numWardogs;

					if (numWardogs >= 1)
					{
						break;
					}
				}
			}
		}

		if (numWardogs < 1)
		{
			return;
		}

		this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		this.m.Score = 8;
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
			"houndmaster",
			this.m.Houndmaster != null ? this.m.Houndmaster.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Houndmaster = null;
	}

});
