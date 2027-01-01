this.holywar_outro_south_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.crisis.holywar_outro_south";
		this.m.Title = "露营时……";
		this.m.Cooldown = 1.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_84.png[/img]{你记得镀金者的信徒曾万众一心，誓要打倒旧神。 有些人误认为，如果他们让他们的神足够满意，他就会将他强大的眼睛用来把他忠实的信徒们的敌人摧毁。 与之相对，金镀者发现自己的意志面临着极大的考验：他们在这场圣战中输了。 城市，城镇都被烧毁了，神圣的图腾被亵渎，圣地亦被洗劫一空。\n\n 人群无精打采地在街上游荡，时不时号啕大哭，没有什么明确的目的，只是如同他们失去了能够表述他们现在承受的痛苦的所有言语。 时不时的，一个尸体就会从上面掉下来，你看到卫兵们从井中捞出尸体时旁观者中的一个女人自己投身进去。 数个人伏在金制的圣物前，任自己受其上纹章在阳光下反射出的光线灼烧，饱受悲伤煎熬的悲怆者趴在炙热的反射下直到他们的皮肤结成硬壳，喉咙被自己的血肉堵住。日升日落，太阳目光所及，只留下一具具尸体。 至于 %companyname%，你选了一方效力，不论谁输谁赢，你都发了一笔小财。 对于未来，你也无需期盼这样的机会再次出现：如果关于信教者有什么是你可以确信的，那便是失败不过是愈加硬化的钢铁上的一击而已。 以你的成就，或许现在是时候放下剑享受你挣到的克朗？\n\n%OOC%你已经胜利了！《战场兄弟》适合反复游玩。按设计，每次战役都可以在你战胜一两场后期危机后结束。开启新战役，你就能在不同的世界里尝试不同的玩法。\n\n你也可以选择继续当前战役，想玩多久都行。只需留意，战役并非为无限游玩而设计，你最终可能会遇到无事可挑战的局面。%OOC_OFF%}",
			Image = "",
			Characters = [],
			Options = [
				{
					Text = "%companyname% 需要他们的指挥官！",
					function getResult( _event )
					{
						return 0;
					}

				},
				{
					Text = "是时候从雇佣兵生活中退休了。 （结束战役）",
					function getResult( _event )
					{
						this.World.State.getMenuStack().pop(true);
						this.World.State.showGameFinishScreen(true);
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Combat.abortAll();
				this.World.FactionManager.makeEveryoneFriendlyToPlayer();
				this.World.FactionManager.createAlliances();
				this.updateAchievement("CulturalMisunderstanding", 1, 1);

				if (this.World.Assets.isIronman())
				{
					this.updateAchievement("ManOfIron", 1, 1);
				}

				if (this.World.Assets.isIronman())
				{
					local defeated = this.getPersistentStat("CrisesDefeatedOnIronman");
					defeated = defeated | this.Const.World.GreaterEvilTypeBit.HolyWar;
					this.setPersistentStat("CrisesDefeatedOnIronman", defeated);

					if (defeated == this.Const.World.GreaterEvilTypeBit.All)
					{
						this.updateAchievement("Savior", 1, 1);
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_84.png[/img]{对镀金者虔诚的信仰得到了回报：圣战结束了，南方人获得了胜利。 维齐尔、议员和神职人员都出现在街头，各乘一辆大车。车下没有轮子，全靠奴隶用脊背扛着。扛车的正是那些因罪亏欠了镀金者的北方负债者。 你几乎看不到那些人，只是他们的腿在阴影下的黑影，就好像甲虫成队列在前进一般。 富有而奢侈的人们举起巨大的酒杯向欢呼的忠实信徒们抛出看起来像是金色的水的东西。 你也探身去接了一口，只发现这原来不过是染过色的水。\n\n 这份假财富只够给你解渴，旧神信徒与金镀者之间真刀真枪的战争却填满了%companyname%的金库。 你只是个逐币者，永远不会有人向你脱帽躬身致敬，不会有农民向你跪拜，你也无缘享有多到一个人都搬不动的耀眼黄金。 这就是你的现实，但是那不会阻止你的战团在下一次虔诚者们想要争论什么是正义时做好准备。 又或许现在是放下剑享受你挣到的克朗的好时候？\n\n%OOC%你已经胜利了！《战场兄弟》适合反复游玩。按设计，每次战役都可以在你战胜一两场后期危机后结束。开启新战役，你就能在不同的世界里尝试不同的玩法。\n\n你也可以选择继续当前战役，想玩多久都行。只需留意，战役并非为无限游玩而设计，你最终可能会遇到无事可挑战的局面。%OOC_OFF%}",
			Image = "",
			Characters = [],
			Options = [
				{
					Text = "%companyname% 需要他们的指挥官！",
					function getResult( _event )
					{
						return 0;
					}

				},
				{
					Text = "是时候从雇佣兵生活中退休了。 （结束战役）",
					function getResult( _event )
					{
						this.World.State.getMenuStack().pop(true);
						this.World.State.showGameFinishScreen(true);
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Combat.abortAll();
				this.World.FactionManager.makeEveryoneFriendlyToPlayer();
				this.World.FactionManager.createAlliances();
				this.updateAchievement("CulturalMisunderstanding", 1, 1);

				if (this.World.Assets.isIronman())
				{
					this.updateAchievement("ManOfIron", 1, 1);
				}

				if (this.World.Assets.isIronman())
				{
					local defeated = this.getPersistentStat("CrisesDefeatedOnIronman");
					defeated = defeated | this.Const.World.GreaterEvilTypeBit.HolyWar;
					this.setPersistentStat("CrisesDefeatedOnIronman", defeated);

					if (defeated == this.Const.World.GreaterEvilTypeBit.All)
					{
						this.updateAchievement("Savior", 1, 1);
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

		if (currentTile.SquareCoords.Y > this.World.getMapSize().Y * 0.18)
		{
			return;
		}

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (this.World.Contracts.getActiveContract() != null)
		{
			return;
		}

		if (this.World.Statistics.hasNews("crisis_holywar_end"))
		{
			this.m.Score = 6000;
		}
	}

	function onPrepare()
	{
		this.World.Statistics.popNews("crisis_holywar_end");
	}

	function onPrepareVariables( _vars )
	{
	}

	function onDetermineStartScreen()
	{
		local north = 0;
		local south = 0;
		local sites = [
			"location.holy_site.oracle",
			"location.holy_site.meteorite",
			"location.holy_site.vulcano"
		];
		local locations = this.World.EntityManager.getLocations();

		foreach( v in locations )
		{
			foreach( i, s in sites )
			{
				if (v.getTypeID() == s && v.getFaction() != 0)
				{
					if (this.World.FactionManager.getFaction(v.getFaction()).getType() == this.Const.FactionType.NobleHouse)
					{
						north = ++north;
					}
					else
					{
						south = ++south;
					}
				}
			}
		}

		if (north >= south)
		{
			return "A";
		}
		else
		{
			return "B";
		}
	}

	function onClear()
	{
	}

});
