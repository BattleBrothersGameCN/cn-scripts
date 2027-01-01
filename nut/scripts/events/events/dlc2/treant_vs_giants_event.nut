this.treant_vs_giants_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.treant_vs_giants";
		this.m.Title = "在途中……";
		this.m.Cooldown = 150.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_107.png[/img]{%randombrother%一脚踩进林间的坑里，扭了小腿，愤怒地诅咒着。%SPEECH_ON%他娘的，嫌老子的脚还不够疼是吧！%SPEECH_OFF%你转过身去告诉他安静点，突然你看到一头巨魔正沿着战团刚刚爬过的林坡往上蹿。你们费尽力气才爬上来的陡坡，它几下就蹿了上来，身后土石纷纷滑落。你还没来得及大声喊出来，一棵巨树突然从静立的树群中探身横扫，正中巨魔的脖子。一团口水呼啸着穿过森林，砸断了树枝和灌木，巨魔仰面砸在林地上，即使在这个距离下，也能感觉到地面在颤抖。你看到更多的巨魔赶来，更多的树人卸下伪装，从林中现身迎战。这下树人和巨魔可要放开手脚，打他个树皮横飞了！}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "准备攻击。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "让我们离开这个鬼地方吧。",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_107.png[/img]{你蹲下身子，下令士兵快步前行。他们像蚂蚁一样快速通过，头上的树叶和毛发碎片四散而下，巨人战斗的力量像闪电般砸在你耳边。但你设法离开那里，远离了怪物的战争。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "死里逃生。",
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
			ID = "C",
			Text = "[img]gfx/ui/events/event_107.png[/img]{你抽出了剑，但%randombrother%却把他的手搭在你的肩膀上。%SPEECH_ON%队长，您真打算动手？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "是的，真的。",
					function getResult( _event )
					{
						local properties = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						properties.CombatID = "Event";
						properties.Music = this.Const.Music.BeastsTracks;
						properties.IsAutoAssigningBases = false;
						properties.Entities = [];
						properties.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Edge;
						properties.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Random;
						this.Const.World.Common.addUnitsToCombat(properties.Entities, this.Const.World.Spawn.UnholdBog, 100, this.World.FactionManager.getFactionOfType(this.Const.FactionType.Beasts).getID());
						this.Const.World.Common.addUnitsToCombat(properties.Entities, this.Const.World.Spawn.Schrats, 100, this.World.FactionManager.getFactionOfType(this.Const.FactionType.Bandits).getID());
						this.World.State.startScriptedCombat(properties, false, false, true);
						return 0;
					}

				},
				{
					Text = "再想想，还是算了。",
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
		if (!this.Const.DLC.Unhold)
		{
			return;
		}

		if (this.World.getTime().Days < 20)
		{
			return;
		}

		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Forest && currentTile.Type != this.Const.World.TerrainType.LeaveForest && currentTile.Type != this.Const.World.TerrainType.AutumnForest)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.getTile().getDistanceTo(playerTile) <= 25)
			{
				return false;
			}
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
	}

});
