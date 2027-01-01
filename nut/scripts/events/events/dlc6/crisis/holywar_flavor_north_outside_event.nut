this.holywar_flavor_north_outside_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.crisis.holywar_flavor_north_outside";
		this.m.Title = "在路上……";
		this.m.Cooldown = 20.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "{[img]gfx/ui/events/event_95.png[/img]农庄被烧毁，它的居民全都被斩首，除了其中一个。 这个不幸的人四肢大张地趴在地上，火势看来是从腹部开始的：他的胸口成了一个灰黑的坑，四肢焦黑，只剩一副骨架。 他的面部则没有受损，可能是故意的，而从他的表情看来即使是你的敌人也不该如此死去。 | [img]gfx/ui/events/event_02.png[/img]你找到了一些被吊在树上的南方士兵，他们的眼球早已被乌鸦啄走，双脚则被前来捡便宜的人取走了。他们在风中无力地摇晃，当地人看起来并不急着把他们放下来。 | [img]gfx/ui/events/event_60.png[/img]一个车队散落在道路的两旁，木材与零件随着它们散布在附近的草地上。 一切有价值的东西都被拿走了，而商人也全都被杀了。 伤口看着像是南方人所为，可这些致命的刀口远不如你往常见到的那样干净利落。这很可能是贼匪借着圣战打掩护干的好事。 不论如何，这里没有什么有价值的东西留下，于是你让手下们继续前进。 | [img]gfx/ui/events/event_132.png[/img]你找到了一个战场，尽管你的到来对于一个戏剧性的出场而言太迟了：死者到处都是，南方人与北方人，随军商贩、拾荒者和流氓早已把战场搜刮一空。一大堆南方人尸体集中在一处，个个瘦弱不堪，旁边还有仓皇撤退的足迹。你几乎可以肯定，金镀者把负债者推到前面送死，好保全其余部队。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "战争从未改变。",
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
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		if (!this.World.FactionManager.isHolyWar())
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.SquareCoords.Y > this.World.getMapSize().Y * 0.7)
		{
			return;
		}

		if (!currentTile.HasRoad)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type == this.Const.World.TerrainType.Desert || currentTile.Type != this.Const.World.TerrainType.Oasis || currentTile.TacticalType == this.Const.World.TerrainTacticalType.DesertHills)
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

		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});
