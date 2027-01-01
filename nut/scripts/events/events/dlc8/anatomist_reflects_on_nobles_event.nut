this.anatomist_reflects_on_nobles_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_reflects_on_nobles";
		this.m.Title = "露营时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_39.png[/img]{解剖学家%anatomist%坐在篝火旁，似乎陷入了沉思。你这人有点混蛋，觉得这正是凑上去问东问西的好时候，尤其得问问那句天底下最招人烦的话，“你在想什么？”解剖学家捏了捏眼角，长叹一声，开口道，%SPEECH_ON%我在思索这世间众生的本性，尤其是那些高居顶端和身处底层的。流氓，你要知道，咱们一路上遇见过不少王公贵族，他们给我留下的印象只有一个，就是大失所望。野兽之间的较量尚且公平，谁能大快朵颐，谁得摇尾乞怜讨点残羹，谁又会沦为盘中餐，全凭与生俱来的本领。强者居上这条公理，难道只有在禽兽之间才算公理？我一直深信，咱们的统治者，如今也是咱们的金主，理当是这条公理的明证。可我一次又一次遇见的都是些蠢货。这些无能之辈最大的本事，就是拿捏享乐的分寸。过了头，农民会因他们奢侈无度而愤怒。少了点，百姓又觉得老爷们白瞎了投这么个好胎的运气。我对同类的评价真是一天不如一天。要我说，要我说啊，流氓……流氓，你在听吗？%SPEECH_OFF%听见自己的外号时，你正拿根棍子在火里搅和。你瞥了他一眼，告诉他这些念头你也有过，可终究只是念头。不管周遭给你多大压力，想什么总归由你自己决定。他要是真为此烦恼，干脆就别想了。毕竟这世道又不归他管，光这么想也改变不了什么，无非是发牢骚罢了。解剖学家盯着你，点了点头。%SPEECH_ON%我看我确实不必在这些事上多费心思，毕竟那些错既非我一手铸成，也绝不可能由我亲手弥补。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好样的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				local resolve_boost = this.Math.rand(2, 4);
				_event.m.Anatomist.getBaseProperties().Bravery += resolve_boost;
				_event.m.Anatomist.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolve_boost + "[/color] 决心"
				});
				_event.m.Anatomist.improveMood(1.0, "更明白自己的意志能左右哪些事了");

				if (_event.m.Anatomist.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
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

		if (this.World.getTime().IsDaytime)
		{
			return;
		}

		if (this.World.Assets.getBusinessReputation() < 1500)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local anatomist_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomist_candidates.push(bro);
			}
		}

		if (anatomist_candidates.len() == 0)
		{
			return;
		}

		this.m.Anatomist = anatomist_candidates[this.Math.rand(0, anatomist_candidates.len() - 1)];
		this.m.Score = 3 * anatomist_candidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"anatomist",
			this.m.Anatomist.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
	}

});
