this.sellsword_vs_bees_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null,
		Wildman = null
	},
	function create()
	{
		this.m.ID = "event.sellsword_vs_bees";
		this.m.Title = "在途中……";
		this.m.Cooldown = 70.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%{沙漠里除了沙子几乎什么也没有，因此遇见一棵孤零零的树就已是桩稀罕事，更奇怪的是树枝上还有个肥厚的蜂巢和一片工蜂围绕着它。 哪怕隔着这段距离，你也看得见蜂蜜闪烁的金光……}",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Options.push({
					Text = "来个人把蜂蜜取回来！",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "Good" : "Fail";
					}

				});

				if (_event.m.Wildman != null)
				{
					this.Options.push({
						Text = "看起来 %wildmanfull% 想去试试。",
						function getResult( _event )
						{
							return "Wildman";
						}

					});
				}

				this.Options.push({
					Text = "走吧。掺和这事没好果子吃。",
					function getResult( _event )
					{
						return 0;
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "Good",
			Text = "%terrainImage%{%chosen% 自信地走向树，蜜蜂好似被他的存在驱赶开一样。 它们的振翅声带着愤怒的震动越来越大了，不过它们并没有发动攻击。他小心地挖了些蜂蜜装进罐子，慢慢退回战团。%SPEECH_ON%抠点蜜，没难题，伙计们。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "尽管嗡嗡叫吧，这蜂蜜归我们了！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dude.getImagePath());
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 50)
					{
						bro.improveMood(0.75, "在沙漠里享受蜂蜜");

						if (bro.getMoodState() >= this.Const.MoodState.Neutral)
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
			ID = "Fail",
			Text = "%terrainImage%{%chosen% 十指交扣，伸了个大懒腰，指关节咔咔作响。%SPEECH_ON%像从个婴儿手中偷糖果一样。%SPEECH_OFF%他走向树，站在蜂窝下。 他摆着姿势指向它，笑着，然后举起手－令所有人震惊的－去抓整个蜂窝。 蜜蜂们一瞬间就淹没了他，而他丢下蜂巢就开始跑，一团蜂云愤怒地嗡嗡作响，追着他冲下沙丘。他一路翻滚，每次从沙里弹起来都发出一声惨叫，最后他落在底端，一层沙遮住他免于更多的叮刺。 你等了一会才去救他，不然蜜蜂们会知道你也是这场未遂盗窃的一分子。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "下次可别再这么干了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dude.getImagePath());
				_event.m.Dude.addHeavyInjury();
				_event.m.Dude.worsenMood(2.0, "被蜜蜂狠狠蜇了一通");
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Dude.getName() + "遭受重伤"
				});

				if (_event.m.Dude.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Dude.getMoodState()],
						text = _event.m.Dude.getName() + this.Const.MoodStateEvent[_event.m.Dude.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "Wildman",
			Text = "%terrainImage%{你确定野人 %wildman% 在林中独居时多少见过几个蜂巢。 他嘟囔着指了指蜂窝，又指了指自己。你点头。 他再次嘟囔着走上沙丘到树那里，而你在安全距离观察着他。 在他站在蜂窝下的时候，他又一次喊了一声，手围在嘴边好让你听清楚。 他指着蜂窝。 你又点点头，用力朝蜂巢指了指。 这是这几里内唯一一个蜂窝，有什么难理解的？ \n\n 野人转向蜂窝。 他把一条手臂弯向身后。 那…那不是你想看到的。 他打量着蜂窝，吐出舌头眯着眼。 你赶快向前跑，对着他喊，可他已经瞄准了。他挥出一拳，把蜂巢砸了个粉碎。黏糊糊的蜂房碎片绕着他的手腕飞舞，仿佛那条毛茸茸的胳膊临时充当了五月节的花柱。野人若无其事地走下沙丘。 随着他靠近，你看到蜜蜂爬满了他的脸并且像群暴怒的蛮子一样拼命蜇他，他却像是压根没察觉到它们的存在。 他举着一拳砸下来的酥脆蜜脾，仿佛手中捧的是一头猛兽的心脏。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "干得好...",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Wildman.getImagePath());
				_event.m.Wildman.addLightInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Wildman.getName() + "受到了轻微伤"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 50 || bro.getID() == _event.m.Wildman.getID())
					{
						bro.improveMood(0.75, "在沙漠里享受蜂蜜");

						if (bro.getMoodState() >= this.Const.MoodState.Neutral)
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
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Desert && currentTile.TacticalType != this.Const.World.TerrainTacticalType.DesertHills)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();

		foreach( t in towns )
		{
			if (t.getTile().getDistanceTo(currentTile) <= 5)
			{
				return;
			}
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local candidates_wildman = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}

			if (bro.getBackground().getID() == "background.wildman")
			{
				candidates_wildman.push(bro);
			}
			else
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Dude = candidates[this.Math.rand(0, candidates.len() - 1)];

		if (candidates_wildman.len() != 0)
		{
			this.m.Wildman = candidates_wildman[this.Math.rand(0, candidates_wildman.len() - 1)];
		}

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
			"chosen",
			this.m.Dude.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.Dude = null;
		this.m.Wildman = null;
	}

});
