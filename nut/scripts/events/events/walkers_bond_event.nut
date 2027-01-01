this.walkers_bond_event <- this.inherit("scripts/events/event", {
	m = {
		Walker1 = null,
		Walker2 = null
	},
	function create()
	{
		this.m.ID = "event.walkers_bond";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_16.png[/img]{%walker1% 和 %walker2% 都是常年在路上奔波的人，两人说起了各自的旅途见闻。你实在不懂走来走去有什么好聊的，不过两人因此交上了朋友，对你来说这就够了。 | %walker1% 和 %walker2% 见过大千世界。 他们花了好几年的时间四处漂流，现在他们相遇，互相讲述那些年的奇遇。\n\n他们越来越欣赏彼此，你也越来越庆幸自己不用听那些无聊的旅行故事。 | 多数人觉得走路这事简单得很，可成天除了走路没别的事可干的人，倒是能从中品出更多乐趣。 不出所料，%walker1% 和 %walker2% 因他们关于……四处走动的故事而结下了不解之缘。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们继续前进。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Walker1.getImagePath());
				this.Characters.push(_event.m.Walker2.getImagePath());
				_event.m.Walker1.improveMood(1.0, "结交了" + _event.m.Walker2.getName());
				_event.m.Walker2.improveMood(1.0, "结交了" + _event.m.Walker1.getName());

				if (_event.m.Walker1.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Walker1.getMoodState()],
						text = _event.m.Walker1.getName() + this.Const.MoodStateEvent[_event.m.Walker1.getMoodState()]
					});
				}

				if (_event.m.Walker2.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Walker2.getMoodState()],
						text = _event.m.Walker2.getName() + this.Const.MoodStateEvent[_event.m.Walker2.getMoodState()]
					});
				}
			}

		});
	}

	function onUpdateScore()
	{
		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.vagabond" || bro.getBackground().getID() == "background.messenger" || bro.getBackground().getID() == "background.refugee" || bro.getBackground().getID() == "background.nomad")
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() < 2)
		{
			return;
		}

		this.m.Walker1 = candidates[this.Math.rand(0, candidates.len() - 1)];

		do
		{
			this.m.Walker2 = candidates[this.Math.rand(0, candidates.len() - 1)];
		}
		while (this.m.Walker2 == this.m.Walker1);

		this.m.Score = candidates.len() * 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"walker1",
			this.m.Walker1.getName()
		]);
		_vars.push([
			"walker2",
			this.m.Walker2.getName()
		]);
	}

	function onClear()
	{
		this.m.Walker1 = null;
		this.m.Walker2 = null;
	}

});
