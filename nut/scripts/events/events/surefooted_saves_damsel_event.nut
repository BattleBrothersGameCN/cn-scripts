this.surefooted_saves_damsel_event <- this.inherit("scripts/events/event", {
	m = {
		Surefooted = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.surefooted_saves_damsel";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_85.png[/img]几个兄弟带着最奇怪的故事回到你身边。 看来，向来下盘稳当的佣兵 %surefooted% 在 %townname% 小有名气了。\n\n 他在酒馆楼梯上和姑娘们喝酒作乐时，扶手突然断了，一个姑娘失足摔了下去。佣兵一手端着盛满麦酒的牛角杯，另一手温柔地搂着个姑娘，只把脚一伸，竟用靴尖接住了摔下去的那位。这下姑娘可真拜倒在他脚下了，楼下的醉汉们掌声雷动。 你问他现在在哪里。雇佣兵们大笑。%SPEECH_ON%正跟那几个一哄就倾心的姑娘脱裤子呢，还能干嘛？%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "当然，当然。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Surefooted.getImagePath());

				if (!_event.m.Town.isSouthern())
				{
					_event.m.Town.getFactionOfType(this.Const.FactionType.Settlement).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractSuccess, "你的一个手下在女士们中享有盛名");
				}

				_event.m.Surefooted.improveMood(2.0, "享受了一场四人风流小聚");

				if (_event.m.Surefooted.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Surefooted.getMoodState()],
						text = _event.m.Surefooted.getName() + this.Const.MoodStateEvent[_event.m.Surefooted.getMoodState()]
					});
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
			if (bro.getLevel() >= 2 && bro.getSkills().hasSkill("trait.sure_footing"))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.isMilitary())
			{
				continue;
			}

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

		this.m.Surefooted = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = candidates.len() * 15;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"surefooted",
			this.m.Surefooted.getNameOnly()
		]);
		_vars.push([
			"town",
			this.m.Town.getNameOnly()
		]);
		_vars.push([
			"townname",
			this.m.Town.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.Surefooted = null;
		this.m.Town = null;
	}

});
