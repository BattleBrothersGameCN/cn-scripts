this.killer_on_the_run_reminisces_event <- this.inherit("scripts/events/event", {
	m = {
		Killer = null
	},
	function create()
	{
		this.m.ID = "event.killer_on_the_run_reminisces";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_46.png[/img]{没头没脑地，%killer%忽然随口提起这儿埋着一具尸体。你猜他就喜欢这么来一出。明知他是个在逃杀人犯，你还是客气地问了句他是怎么知道的。他直截了当地说，%SPEECH_ON%因为人是我杀的，尸体也是我藏在这儿的。你知道吗，杀这人可是做了件好事。我是说真的，那人饱受疾病折磨。%SPEECH_OFF%一听到“疾病”二字，解剖学家们齐刷刷地转过头来，活像看见耗子乱窜的鹰。让你懊恼的是，没过多久，这群行医的就动手挖起了尸体。他们热烈地讨论着死者可能染了什么疫病。你听不懂，不过他们一致认为，弄清楚这事对他们眼下研究的什么东西将大有助益。等他们讨论完，%killer%坏笑着凑到你身边。他说自己杀那人纯粹是为了好玩，能再见到尸体真叫人高兴。%SPEECH_ON%可惜那帮书呆子下手那么粗鲁。本该对它再精心些，多花点……时间。%SPEECH_OFF%你不动声色地从他身边挪开，带着这群怪人重新上路。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "瞧瞧我都跟些什么人混在了一起……",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Killer.getImagePath());
				_event.m.Killer.improveMood(1.0, "回味了一桩旧日的命案");
				local resolveBoost = this.Math.rand(1, 3);
				_event.m.Killer.getBaseProperties().Bravery += resolveBoost;
				_event.m.Killer.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Killer.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolveBoost + "[/color] 决心"
				});

				if (_event.m.Killer.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Killer.getMoodState()],
						text = _event.m.Killer.getName() + this.Const.MoodStateEvent[_event.m.Killer.getMoodState()]
					});
				}

				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.anatomist")
					{
						bro.addXP(50, false);
						bro.updateLevel();
						this.List.push({
							id = 16,
							icon = "ui/icons/xp_received.png",
							text = bro.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+50[/color] 经验值"
						});
						bro.improveMood(1.0, "得以检查一具有趣的染疫尸体");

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
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.anatomists")
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local killer_candidates = [];
		local anatomist_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.killer_on_the_run")
			{
				killer_candidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomist_candidates.push(bro);
			}
		}

		if (killer_candidates.len() == 0 || anatomist_candidates.len() <= 1)
		{
			return;
		}

		this.m.Killer = killer_candidates[this.Math.rand(0, killer_candidates.len() - 1)];
		this.m.Score = killer_candidates.len() * 1000;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"killer",
			this.m.Killer.getName()
		]);
	}

	function onClear()
	{
		this.m.Killer = null;
	}

});
