this.kings_guard_1_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.kings_guard_1";
		this.m.Title = "在路上……";
		this.m.Cooldown = 9999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%{在这片白雪皑皑的荒原上什么东西也没有，所以在这片严寒的土地上发现一个半裸的人是很不寻常的。 他甚至还活着。 你蹲在他旁边。 他的眼睛是空洞的，寒霜使他眨眼睛变成一种挣扎。 他的嘴唇褶皱着，冻成了紫色。 他的鼻子是深红色的，近乎黑色。 你问他是否会说话。他点头。%SPEECH_ON%野蛮人。抓了。我。%SPEECH_OFF%你询问绑架他的人在哪里。 他耸耸肩，继续冻得一字一顿地说。%SPEECH_ON%他们。觉得。烦了。然后。走了。%SPEECH_OFF%把一个俘虏留在冰天雪地里，倒真像那些野蛮人干得出来的事。 他解释说他曾经是一个强壮的剑士。 他在痛苦中挤出一丝微笑。%SPEECH_ON%国王的。护卫。身在。无王。之地。还能。更惨。吗？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们给你一个容身之处，朋友。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "在这个世界上，你只能自食其力。",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"cripple_background"
				], false);
				_event.m.Dude.setTitle("");
				_event.m.Dude.getBackground().m.RawDescription = "你在北方发现了冻得半死的%name%。 他声称他曾是国王的护卫，但现在看来，他只是个瘸子。";
				_event.m.Dude.getBackground().buildDescription(true);
				_event.m.Dude.getFlags().set("IsSpecial", true);
				_event.m.Dude.getBaseProperties().Bravery += 15;
				_event.m.Dude.getSkills().update();
				_event.m.Dude.m.PerkPoints = 2;
				_event.m.Dude.m.LevelUps = 2;
				_event.m.Dude.m.Level = 3;
				_event.m.Dude.m.XP = this.Const.LevelXP[_event.m.Dude.m.Level - 1];
				_event.m.Dude.m.Talents = [];
				local talents = _event.m.Dude.getTalents();
				talents.resize(this.Const.Attributes.COUNT, 0);
				talents[this.Const.Attributes.MeleeSkill] = 2;
				talents[this.Const.Attributes.MeleeDefense] = 3;
				talents[this.Const.Attributes.RangedDefense] = 3;
				_event.m.Dude.m.Attributes = [];
				_event.m.Dude.fillAttributeLevelUpValues(this.Const.XP.MaxLevelWithPerkpoints - 1);
				_event.m.Dude.getItems().unequip(_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand));
				_event.m.Dude.getItems().unequip(_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand));
				_event.m.Dude.worsenMood(1.5, "被野蛮人掳走，丢在严寒中等死");
				_event.m.Dude.getFlags().set("IsKingsGuard", true);
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "%terrainImage%{你拍了拍他的头，但告诉他一切都结束了。他点头。%SPEECH_ON%这话。留给。你自己。佣兵。%SPEECH_OFF%他又笑了，这一回像是终于解脱了。笑容凝住了。真的冻住了。他身子前倾，双眼圆睁，一眨也不眨，就这样死了。 你让士兵们回到道路上，或者说这片雪原上勉强算得上路的地方。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你已经没救了。",
					function getResult( _event )
					{
						this.World.getTemporaryRoster().clear();
						_event.m.Dude = null;
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "%terrainImage%{那个几乎冻僵的人加入了战团。 他如今衣衫褴褛，虚弱不堪。但如果他说的是真的，或许有朝一日，他还能恢复成刚才好不容易才说出口的那个骁勇战士。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们拭目以待。",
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
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Wildmen)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (currentTile.Type != this.Const.World.TerrainType.Snow)
		{
			return;
		}

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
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
		this.m.Dude = null;
	}

});
