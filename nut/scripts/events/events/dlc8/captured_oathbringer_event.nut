this.captured_oathbringer_event <- this.inherit("scripts/events/event", {
	m = {
		Torturer = null
	},
	function create()
	{
		this.m.ID = "event.captured_oathbringer";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "{[img]gfx/ui/events/event_05.png[/img]{一个弟兄冲进你的帐篷，高喊着有人偷偷潜入营地，被当场抓住了。你问他是不是盗贼。那人摇了摇头。%SPEECH_ON%不是，比盗贼更糟，他是一名渡誓者。%SPEECH_OFF%混账东西！你跳起身，冲出去，发现这个入侵者已经被捆绑起来，正挨执誓者们殴打。你将他们隔开，站在他面前。%SPEECH_ON%渡誓者，安瑟姆的下颌骨在哪里？%SPEECH_OFF%这个人朝你的靴子吐了口唾沫，说他死也不会透露半个字，还说执誓者就该滚回地狱里去，安瑟姆要是能来，肯定会亲自领他们去。他这样亵渎小安瑟姆的名讳，你和弟兄们都倒吸了一口凉气。%randombrother%凑了过来。%SPEECH_ON%队长，只要一声令下，我们就可以让这个渡誓者认清自己的错误。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "杀了他。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "拷问他。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 80 ? "C" : "D";
					}

				},
				{
					Text = "放他走。",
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
			ID = "B",
			Text = "{[img]gfx/ui/events/event_05.png[/img]{你拔出剑，刺入这个男人的心脏。%SPEECH_ON%异端，安瑟姆不会在来世等你的。%SPEECH_OFF%那人身子一软，瘫在剑刃上。他双眼猛地睁大，随即半垂眼皮，呆望着地面。你拔出剑，%companyname%欢呼雀跃。%SPEECH_ON%杀光渡誓者！%SPEECH_OFF%执誓者们拔剑指天，狂热的杀意席卷了整个战团。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "伸张了正义。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local potential_loot = [
					"armor/adorned_mail_shirt",
					"helmets/heavy_mail_coif",
					"helmets/heavy_mail_coif"
				];
				local item = this.new("scripts/items/" + potential_loot[this.Math.rand(0, potential_loot.len() - 1)]);
				item.setCondition(this.Math.max(1, item.getConditionMax() * this.Math.rand(10, 30) * 0.01));
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				this.World.Assets.getStash().add(item);
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin" || !bro.getBackground().isOffendedByViolence() && this.Math.rand(1, 100) <= 75)
					{
						bro.improveMood(0.75, "很高兴你杀死了一名渡誓者异端");

						if (bro.getMoodState() > this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
					else if (bro.getBackground().isOffendedByViolence())
					{
						bro.worsenMood(0.5, "不喜欢你冷血杀死了一个俘虏");

						if (bro.getMoodState() < this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "{[img]gfx/ui/events/event_05.png[/img]{你点点头。%SPEECH_ON%给我用刑，直到他那条舌头吐出小安瑟姆下颌骨的下落。怎么做我不管，动手就是。%SPEECH_OFF%你转身离去，俘虏尖叫着说安瑟姆不会赞同这么做的。接着他只顾胡乱惨叫，最后喊出些不知所云的话来。你回到帐篷里，听那惨叫渐渐变成颇有节奏的哀号，脚也跟着打起了拍子。终于，%randombrother%又出现了，带来几件你知道仓库里原本没有的武器和盔甲。%SPEECH_ON%他领我们找到了藏这些东西的地方，可安瑟姆的下颌骨还是不见踪影。恐怕渡誓者们把它放在了自己的营地里，但他不肯说营地在哪儿。我们，呃，割掉他的舌头以后，沟通起来有点困难。%SPEECH_OFF%你叹了口气，问俘虏现在在哪儿。那人清了清嗓子。%SPEECH_ON%哦，他脸色煞白，倒了下去。他死了，长官。%SPEECH_OFF%至少咱们对得起小安瑟姆了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们还会找到下颌骨的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local potential_loot = [
					"armor/adorned_warriors_armor",
					"helmets/adorned_closed_flat_top_with_mail",
					"helmets/adorned_closed_flat_top_with_mail"
				];
				local item = this.new("scripts/items/" + potential_loot[this.Math.rand(0, potential_loot.len() - 1)]);
				item.setCondition(this.Math.max(1, item.getConditionMax() * this.Math.rand(10, 30) * 0.01));
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				this.World.Assets.getStash().add(item);
				potential_loot = [
					"weapons/arming_sword",
					"weapons/fighting_axe",
					"weapons/military_cleaver",
					"shields/heater_shield"
				];
				item = this.new("scripts/items/" + potential_loot[this.Math.rand(0, potential_loot.len() - 1)]);
				item.setCondition(this.Math.max(1, item.getConditionMax() * this.Math.rand(10, 30) * 0.01));
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				this.World.Assets.getStash().add(item);
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin" || !bro.getBackground().isOffendedByViolence() && this.Math.rand(1, 100) <= 75)
					{
						bro.improveMood(1.25, "拷问了一名渡誓者异端");

						if (bro.getMoodState() > this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
					else if (bro.getBackground().isOffendedByViolence())
					{
						bro.worsenMood(0.75, "对您下令拷问俘虏感到震惊。");

						if (bro.getMoodState() < this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "{[img]gfx/ui/events/event_05.png[/img]{你命人严刑逼供。要说有什么事每个渡誓者都知道，那就是小安瑟姆的下颌骨在哪儿，而这恰恰是每个执誓者都想知道的事。那人惨叫着被拖走了。你回帐篷里躲个清静，尖叫声和哭喊声实在叫人扫兴。没过多久，%torturer%就走进了帐篷，衬衫上沾着血。他似乎想说点什么，随即瘫倒在地。另一名执誓者进来说，俘虏捅了行刑人一刀，逃走了。你让弟兄们赶紧救治%torturer%，别让他的血流干了。%SPEECH_ON%那帮该死的渡誓者毫无荣誉可言！我们必将找到他，取他性命！小安瑟姆如是说，我等亦如是说！%SPEECH_OFF%你咬紧牙关，颇为夸张地演了一通。可那混蛋到底还是跑了，那帮渡誓者跟耗子似的，着实难抓。你只希望%torturer%能活下来。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死的渡誓者杂种。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Torturer.addHeavyInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Torturer.getName() + "遭受重伤"
				});
				local injury = _event.m.Torturer.addInjury([
					{
						ID = "injury.cut_throat",
						Threshold = 0.0,
						Script = "injury/cut_throat_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Torturer.getName() + " 遭受 " + injury.getNameOnly()
				});
				_event.m.Torturer.worsenMood(0.5, "让一名被俘的渡誓者逃脱了");
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "{[img]gfx/ui/events/event_05.png[/img]{从这人身上榨不出什么有用的东西。你叫弟兄们割开绳子放了他。他们纷纷抗议，说渡誓者只有一条出路，归顺执誓者，踏上真正的最终之路，否则就得死。若是有人归还小安瑟姆的下颌骨，倒也可以网开一面，只是该如何处置这样的渡誓者，规矩还没定下来。可眼前这人实在派不上什么用场，你也无心见血。你刚重申一遍“割开绳子放了他”，%randombrother%便割开了那人的喉咙，惹得其余人一片欢呼。%SPEECH_ON%你说的是割开他的喉咙，对吧，队长？对吧？%SPEECH_OFF%你意识到这名执誓者是在替你打圆场。再坚持说这个渡誓者不该死，怕是要惹麻烦。你点了点头。%SPEECH_ON%是啊，当然，这只小耗子必须死，所有背离正道的渡誓者都一样！他们统统都得死！%SPEECH_OFF%众人再次欢呼起来，可你觉得，总有几个人会记得你曾经荒唐地提议放走一名渡誓者。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我说话得再小心点。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin" || this.Math.rand(1, 100) <= 75)
					{
						bro.worsenMood(0.75, "你差点放走了一名被俘的渡誓者");

						if (bro.getMoodState() < this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.paladins")
		{
			return;
		}

		if (this.World.getTime().Days < 35)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local torturer_candidates = [];
		local haveSkull = false;

		foreach( bro in brothers )
		{
			local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);

			if (item != null && item.getID() == "accessory.oathtaker_skull_02")
			{
				haveSkull = true;
			}

			if (bro.getBackground().getID() == "background.paladin")
			{
				torturer_candidates.push(bro);
			}
		}

		if (!haveSkull)
		{
			local stash = this.World.Assets.getStash().getItems();

			foreach( item in stash )
			{
				if (item != null && item.getID() == "accessory.oathtaker_skull_02")
				{
					haveSkull = true;
					break;
				}
			}
		}

		if (haveSkull)
		{
			return;
		}

		if (torturer_candidates.len() == 0)
		{
			torturer_candidates.push(brothers[this.Math.rand(0, brothers.len() - 1)]);
		}

		this.m.Torturer = torturer_candidates[this.Math.rand(0, torturer_candidates.len() - 1)];
		this.m.Score = 7;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"torturer",
			this.m.Torturer.getName()
		]);
	}

	function onClear()
	{
		this.m.Torturer = null;
	}

});
