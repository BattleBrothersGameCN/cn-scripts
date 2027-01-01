this.uber_courageous_event <- this.inherit("scripts/events/event", {
	m = {
		Juggernaut = null
	},
	function create()
	{
		this.m.ID = "event.uber_courageous";
		this.m.Title = "在途中……";
		this.m.Cooldown = 100.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_50.png[/img]%juggernaut% 身上有股勇气，一半是无畏，一半是疯狂。他那股恨不得立刻扑向敌人的劲头，在头脑冷静的人看来无疑是犯傻，却着实鼓舞人心。可这里是 %companyname%，一群向往靠刀剑挣钱这种简单日子的人。在这场你死我活的争斗中，%juggernaut% 那股不屈不挠的劲头也感染了几名佣兵。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "如果所有的人都像他，这将是一个疯狂的世界。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Juggernaut.getImagePath());
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getID() == _event.m.Juggernaut.getID())
					{
						continue;
					}

					if (this.Math.rand(1, 100) <= 75)
					{
						bro.improveMood(0.5, "受到" + _event.m.Juggernaut.getName() + "的勇气鼓舞");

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
		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.fearless") && (bro.getSkills().hasSkill("trait.determined") || bro.getSkills().hasSkill("trait.deathwish")))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() < 1)
		{
			return;
		}

		this.m.Juggernaut = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"juggernaut",
			this.m.Juggernaut.getName()
		]);
	}

	function onClear()
	{
		this.m.Juggernaut = null;
	}

});
