this.militia_scenario <- this.inherit("scripts/scenarios/world/starting_scenario", {
	m = {},
	function create()
	{
		this.m.ID = "scenario.militia";
		this.m.Name = "农民民兵";
		this.m.Description = "[p=c][img]gfx/ui/events/event_141.png[/img][/p][p]起初，这不过是一群临时凑起来的民兵。有人是胆子够大，有人是走投无路，都自愿站出来保卫家园。如今他们已成了一支小小的军队，天天有这么多张嘴等着吃饭。也许，可以让人出钱雇这支民兵打仗？\n\n[color=#bcad8c]农民军：[/color] 开局有12名装备简陋的乡民。\n[color=#bcad8c]人海战术[/color]： 一次最多可带16人参加战斗，花名册中最多可有25人。\n[color=#bcad8c]脏兮兮的农民[/color]：只能雇佣出身低微的平民。[/p]";
		this.m.Difficulty = 1;
		this.m.Order = 20;
	}

	function isValid()
	{
		return this.Const.DLC.Wildmen;
	}

	function onSpawnAssets()
	{
		local roster = this.World.getPlayerRoster();
		local names = [];

		for( local i = 0; i < 12; i = ++i )
		{
			local bro;
			bro = roster.create("scripts/entity/tactical/player");
			bro.worsenMood(1.5, "在战斗中失去了许多朋友");
			bro.improveMood(0.5, "民兵中的一员");
			bro.m.HireTime = this.Time.getVirtualTimeF();

			while (names.find(bro.getNameOnly()) != null)
			{
				bro.setName(this.Const.Strings.CharacterNames[this.Math.rand(0, this.Const.Strings.CharacterNames.len() - 1)]);
			}

			names.push(bro.getNameOnly());
		}

		local bros = roster.getAll();
		bros[0].setStartValuesEx([
			"farmhand_background"
		]);
		bros[0].getBackground().m.RawDescription = "%name%是一个农夫的儿子，大概希望在某个时候成为自己儿子的父亲。现在，他和你在一起，这是梦想和现实之间令人遗憾的冲突。";
		bros[0].improveMood(3.0, "最近坠入爱河");
		local items = bros[0].getItems();
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.equip(this.new("scripts/items/weapons/pitchfork"));
		bros[1].setStartValuesEx([
			"farmhand_background"
		]);
		bros[1].getBackground().m.RawDescription = "%name%拥有过一个农场，而那农场早已被无数路过的军队所践踏，包括他曾经为之战斗过的军队。他对你的“忠诚”可以说是空肚子的结果。";
		bros[1].worsenMood(0.5, "卷入了一场斗殴");
		bros[1].addLightInjury();
		local items = bros[1].getItems();
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.equip(this.new("scripts/items/weapons/warfork"));
		bros[2].setStartValuesEx([
			"poacher_background"
		]);
		bros[2].getBackground().m.RawDescription = "说%name%实际上是一个避世的贵族是一个老笑话，但据你所知，他只是一个简单的偷猎者。世界的压力使他走到了今天这个地步，除了你希望他重新振作起来之外，别无他言。";
		bros[2].worsenMood(0.5, "卷入了一场斗殴");
		bros[2].addLightInjury();
		local items = bros[2].getItems();
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.equip(this.new("scripts/items/weapons/staff_sling"));
		bros[3].setStartValuesEx([
			"vagabond_background",
			"thief_background",
			"gambler_background"
		]);
		bros[3].getBackground().m.RawDescription = "你发现%name%总躲着某几位贵族。他多半是犯了点小事、还在逃的普通罪犯。不过只要他能打，那就不关你的事。";
		bros[3].improveMood(1.5, "偷了别人的撒克逊短刀");
		items = bros[3].getItems();
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.equip(this.new("scripts/items/weapons/scramasax"));
		bros[4].setStartValuesEx([
			"daytaler_background"
		]);
		bros[4].getBackground().m.RawDescription = "作为一个日结工和普通工人，%name%宁愿加入你的队伍也不愿回去耗费他的身体去建造某个贵族的新豪华门厅。";
		bros[4].worsenMood(0.5, "卷入了一场斗殴");
		bros[4].addLightInjury();
		bros[5].setStartValuesEx([
			"miller_background"
		]);
		bros[5].getBackground().m.RawDescription = "%name%一心想发财，来你新组建的佣兵战团倒是来对了地方。可惜他以前干的都是种田、磨面、砌石头的活儿，还没一样拿手的。";
		bros[5].improveMood(1.0, "期待成为一个富有的佣兵");
		local items = bros[5].getItems();
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.equip(this.new("scripts/items/weapons/pitchfork"));
		bros[6].setStartValuesEx([
			"fisherman_background"
		]);
		bros[6].getBackground().m.RawDescription = "%name%说他来到内陆前是个水手，后来加入民兵，如今又成了你手下的佣兵。他盼着有朝一日能有条自己的船，扬帆出海。你也真心希望他能如愿。";
		bros[6].worsenMood(0.25, "最近觉得有点不舒服");
		bros[7].setStartValuesEx([
			"militia_background"
		]);
		bros[7].getBackground().m.RawDescription = "%name%似乎参加过不少民兵队，最终都因这样那样的缘故解散了。在哪支队伍里他都没挣到过一个子儿。这回改行当佣兵，他盼着总算能开张了。";
		bros[7].improveMood(3.0, "最近成了父亲");
		bros[7].m.PerkPoints = 0;
		bros[7].m.LevelUps = 0;
		bros[7].m.Level = 1;
		bros[8].setStartValuesEx([
			"minstrel_background"
		]);
		bros[8].getBackground().m.RawDescription = "%name%可真是个“正经”小伙子。他爱在酒馆里和姑娘们喝酒作乐，进了教堂还要拈花惹草。你觉得他跟着你，纯粹是想把这套“乐子”带到世界各地。";
		local items = bros[8].getItems();
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.equip(this.new("scripts/items/weapons/lute"));
		bros[9].setStartValuesEx([
			"daytaler_background"
		]);
		bros[9].getBackground().m.RawDescription = "日结工、工人、商队队员、水手、民兵，%name%都做过一段时间。希望这次对雇佣兵工作的新尝试能让他坚持下去。";
		bros[9].worsenMood(1.0, "他可靠的撒克逊短刀被偷走了");
		bros[10].setStartValuesEx([
			"militia_background"
		]);
		bros[10].getBackground().m.RawDescription = "跟你一样，%name%也受够了那帮贵族。他们自己毫无准备，一出事就拿民兵去救急。说到改行当佣兵，数他最热心。";
		bros[10].worsenMood(0.5, "不喜欢民兵中的一些人卷入了一场斗殴");
		bros[10].m.PerkPoints = 0;
		bros[10].m.LevelUps = 0;
		bros[10].m.Level = 1;
		bros[11].setStartValuesEx([
			"butcher_background",
			"tailor_background",
			"shepherd_background"
		]);
		bros[11].getBackground().m.RawDescription = "%name%似乎是为了躲老婆才跑出来的。你见过她一回，举双手赞成他的出逃计划。倒也不光是因为这样前排就能多个人。那婆娘是真的疯。";
		bros[11].improveMood(1.0, "设法摆脱了他的妻子");
		this.World.Assets.m.BusinessReputation = -100;
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/ground_grains_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/ground_grains_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/ground_grains_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/ground_grains_item"));
		this.World.Assets.getStash().resize(this.World.Assets.getStash().getCapacity() + 9);
		this.World.Assets.m.Money = this.World.Assets.m.Money / 2;
		this.World.Assets.m.ArmorParts = this.World.Assets.m.ArmorParts / 2;
		this.World.Assets.m.Medicine = this.World.Assets.m.Medicine / 2;
		this.World.Assets.m.Ammo = this.World.Assets.m.Ammo / 2;
	}

	function onSpawnPlayer()
	{
		local randomVillage;

		for( local i = 0; i != this.World.EntityManager.getSettlements().len(); i = ++i )
		{
			randomVillage = this.World.EntityManager.getSettlements()[i];

			if (!randomVillage.isMilitary() && !randomVillage.isIsolatedFromRoads() && randomVillage.getSize() == 1)
			{
				break;
			}
		}

		local randomVillageTile = randomVillage.getTile();
		this.World.Flags.set("HomeVillage", randomVillage.getName());
		local navSettings = this.World.getNavigator().createSettings();
		navSettings.ActionPointCosts = this.Const.World.TerrainTypeNavCost_Flat;

		do
		{
			local x = this.Math.rand(this.Math.max(2, randomVillageTile.SquareCoords.X - 4), this.Math.min(this.Const.World.Settings.SizeX - 2, randomVillageTile.SquareCoords.X + 4));
			local y = this.Math.rand(this.Math.max(2, randomVillageTile.SquareCoords.Y - 4), this.Math.min(this.Const.World.Settings.SizeY - 2, randomVillageTile.SquareCoords.Y + 4));

			if (!this.World.isValidTileSquare(x, y))
			{
			}
			else
			{
				local tile = this.World.getTileSquare(x, y);

				if (tile.Type == this.Const.World.TerrainType.Ocean || tile.Type == this.Const.World.TerrainType.Shore)
				{
				}
				else if (tile.getDistanceTo(randomVillageTile) <= 1)
				{
				}
				else if (tile.Type != this.Const.World.TerrainType.Plains && tile.Type != this.Const.World.TerrainType.Steppe && tile.Type != this.Const.World.TerrainType.Tundra && tile.Type != this.Const.World.TerrainType.Snow)
				{
				}
				else
				{
					local path = this.World.getNavigator().findPath(tile, randomVillageTile, navSettings, 0);

					if (!path.isEmpty())
					{
						randomVillageTile = tile;
						break;
					}
				}
			}
		}
		while (1);

		this.World.State.m.Player = this.World.spawnEntity("scripts/entity/world/player_party", randomVillageTile.Coords.X, randomVillageTile.Coords.Y);
		this.World.Assets.updateLook(8);
		this.World.getCamera().setPos(this.World.State.m.Player.getPos());
		randomVillage.getFactionOfType(this.Const.FactionType.Settlement).addPlayerRelation(40.0, "被认为是保护村庄安全的当地英雄");
		this.Time.scheduleEvent(this.TimeUnit.Real, 1000, function ( _tag )
		{
			this.Music.setTrackList([
				"music/retirement_01.ogg"
			], this.Const.Music.CrossFadeTime);
			this.World.Events.fire("event.militia_scenario_intro");
		}, null);
	}

	function onInit()
	{
		this.World.Assets.m.BrothersMax = 25;
		this.World.Assets.m.BrothersMaxInCombat = 16;
		this.World.Assets.m.BrothersScaleMax = 14;
	}

	function onUpdateHiringRoster( _roster )
	{
		local garbage = [];
		local bros = _roster.getAll();

		foreach( i, bro in bros )
		{
			if (!bro.getBackground().isLowborn())
			{
				garbage.push(bro);
			}
		}

		foreach( g in garbage )
		{
			_roster.remove(g);
		}
	}

});
