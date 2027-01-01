this.disowned_noble_welcomed_back_event <- this.inherit("scripts/events/event", {
	m = {
		Disowned = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.disowned_noble_welcomed_back";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_20.png[/img]{在%townname%期间，你收到了一封信。信使请你不要拆阅，但他刚一拐过街角，你就掰开了王室的火漆封印。信上说，废嗣贵族%disowned%已获准结束流放。他父亲病重垂危，一旦去世，就该由他继承家族的王位。\n\n你拿着这封信，不确定该怎么处理。%disowned%在%companyname%效力已久。对有些人来说，一个曾经出入王宫，如今却沦落到佣兵战团里的人，自有一种奇特的魅力。然而，血脉纵有枯竭之日，家族的传承却永远不会真正消亡……}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我会给他看这封信。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我会烧掉这封信。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Disowned.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_82.png[/img]{想到可能的后果，你叹了口气，还是决定去给他看信。他读了很长一段时间，然后抬起头来。%SPEECH_ON%我知道你已经读过它了。%SPEECH_OFF%他将这封信递回给你。%SPEECH_ON%我也知道，你大可以一把火烧了这封信。可你没这么干。这只让我更加确信了我早就知道的事，%companyname%如今就是我的家。如果你想让我留下，我就留下。如果你想让我离开，我就离开。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我觉得你应该留在我们这里。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "你该回家，回到家人身边了。",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Disowned.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_82.png[/img]{你拿回了信，然后将它靠近旁边的蜡烛。信一下就烧了起来，火舌顺着信纸往上蹿，灰烬从你指尖轻轻飘走。%disowned%点了点头。%SPEECH_ON%我很高兴你这样做了。如果我的家园需要我，我也要等到不再为%companyname%效力的那一天才回去。但在那之前，你将拥有我的剑，我的汗水和我的血。%SPEECH_OFF%他咧嘴笑了起来。%SPEECH_ON%当然，前提是有合适的价格。我仍然是个雇佣兵。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "当然。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Disowned.getImagePath());
				local background = this.new("scripts/skills/backgrounds/regent_in_absentia_background");
				_event.m.Disowned.getSkills().removeByID("background.disowned_noble");
				_event.m.Disowned.getSkills().add(background);
				_event.m.Disowned.m.Background = background;
				background.buildDescription();
				this.List = [
					{
						id = 13,
						icon = background.getIcon(),
						text = _event.m.Disowned.getName() + "现在是一名缺席的统治者"
					}
				];
				local resolve_boost = this.Math.rand(10, 15);
				local initiative_boost = this.Math.rand(6, 10);
				local melee_defense_boost = this.Math.rand(2, 4);
				local ranged_defense_boost = this.Math.rand(3, 5);
				_event.m.Disowned.getBaseProperties().Bravery += resolve_boost;
				_event.m.Disowned.getBaseProperties().Initiative += initiative_boost;
				_event.m.Disowned.getBaseProperties().MeleeDefense += melee_defense_boost;
				_event.m.Disowned.getBaseProperties().RangedDefense += ranged_defense_boost;
				_event.m.Disowned.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Disowned.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolve_boost + "[/color] 决心"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Disowned.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + initiative_boost + "[/color]主动值"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/melee_defense.png",
					text = _event.m.Disowned.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + melee_defense_boost + "[/color] 近战防御"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/ranged_defense.png",
					text = _event.m.Disowned.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + ranged_defense_boost + "[/color] 远程防御"
				});
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_74.png[/img]{你将信纸推回给他。%SPEECH_ON%依我看，一个被逐出家门的人，在家人召他回去的时候，反倒更加需要这个家。而他的家人一定也急需他回去。你在%companyname%的日子到头了。%SPEECH_OFF%废嗣贵族起初显得失魂落魄，随后便点起头来。他赞同你的看法，家人一定需要他，他不能扔下他们不管。他向你和战团里的其他人告别，但在彻底离开之前，他给你写了一封信。%SPEECH_ON%我会一直感激你，队长。你可别以为我会就这么一走了之，连你的救命之恩都不提。无论你有没有意识到，你的确救了我的命。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好样的，%disowned%。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.List.push({
					id = 13,
					icon = "ui/icons/kills.png",
					text = _event.m.Disowned.getName() + "离开了" + this.World.Assets.getName()
				});
				_event.m.Disowned.getItems().transferToStash(this.World.Assets.getStash());
				_event.m.Disowned.getSkills().onDeath(this.Const.FatalityType.None);
				this.World.getPlayerRoster().remove(_event.m.Disowned);
				this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnAmbition);
				this.List.insert(0, {
					id = 10,
					icon = "ui/icons/special.png",
					text = "战团获得了名望"
				});
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_98.png[/img]{你绝不会让%disowned%看到信件。你立刻把信和关于家族重新接纳他的一切细节都给烧了。就在这时，他从拐角处走了过来，看上去有些困惑，问有什么事。你摇头，问他想不想帮忙盘点库存。%disowned%咧嘴一笑。%SPEECH_ON%当然愿意。没把物资管好，%companyname%哪能有今天？当然，更少不了您的指挥，队长。%SPEECH_OFF%就在你转身加入他的时候，你看到了之前那位信使拖着什么东西向你走来。你让%disowned%先去清点，自己拦住那个人，问他带来的是什么。他拖来一个沉重的箱子，擦了擦额头，说这也是用来送给那位废嗣贵族的。你踢开箱子，里面装满了武器和盔甲，其中一些上面印有他家族的纹章。你感谢信使，让他离开，接着匆匆掰下那些纹章，扔进水沟，以免那位贵族亲眼看到它们。他好奇地扬声问你出了什么事。你摇头。%SPEECH_ON%没事，刚收到一批新装备而已。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这里没什么好看的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item;
				local stash = this.World.Assets.getStash();
				local armor_list = [
					"mail_hauberk",
					"reinforced_mail_hauberk"
				];

				if (this.Const.DLC.Unhold)
				{
					armor_list.extend([
						"footman_armor",
						"light_scale_armor",
						"sellsword_armor",
						"noble_mail_armor"
					]);
				}

				local weapons_list = [
					"noble_sword",
					"fighting_spear",
					"fighting_axe",
					"warhammer",
					"winged_mace",
					"arming_sword",
					"warbrand"
				];
				item = this.new("scripts/items/armor/" + armor_list[this.Math.rand(0, armor_list.len() - 1)]);
				stash.add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/weapons/" + weapons_list[this.Math.rand(0, weapons_list.len() - 1)]);
				stash.add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/weapons/" + weapons_list[this.Math.rand(0, weapons_list.len() - 1)]);
				stash.add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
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

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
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
		local disowned_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.disowned_noble" && bro.getLevel() >= 6)
			{
				disowned_candidates.push(bro);
			}
		}

		if (disowned_candidates.len() == 0)
		{
			return;
		}

		this.m.Disowned = disowned_candidates[this.Math.rand(0, disowned_candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 4 * disowned_candidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"disowned",
			this.m.Disowned.getNameOnly()
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Disowned = null;
		this.m.Town = null;
	}

});
