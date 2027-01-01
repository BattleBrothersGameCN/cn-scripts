this.minstrel_outsmarts_gambler_event <- this.inherit("scripts/events/event", {
	m = {
		Minstrel = null,
		Gambler = null
	},
	function create()
	{
		this.m.ID = "event.minstrel_outsmarts_gambler";
		this.m.Title = "露营时……";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_26.png[/img] %gambler%，这个嗜赌成性的家伙，他显然是想在营地里到处找几个人来玩马蹄铁游戏－当然，要赌几枚克朗。 看起来 %minstrel%，那个狡猾的吟游诗人，已经答应了他并下了赌注。 他说他很擅长这游戏，赌徒则说自己才是个中高手。 \n\n 那两个人举起马蹄铁不断投掷，直到胳膊累了，太阳下山。 没有人是赢家，因为他们两个不分胜负。在又一轮相持不下的对决之后，%minstrel% 提议改用左手再来一局，赢了赌注翻倍，输了就两手空空。%gambler% 同意了。 他先上，掷出去三个马蹄铁。 前两个都偏离了目标，但是最后一个套在木桩上面打着圈。 他咧嘴一笑祝吟游诗人好运。%minstrel% 点了点头并且把袖子撸起来。 他吐了吐舌头并且眯起眼睛，瞄准他的目标。 他的脚就像在跳踢踏舞。就在扔出去之前，他回头看看那名赌徒，说，%SPEECH_ON%哦，不好意思，我可是个左撇子。%SPEECH_OFF%那个吟游诗人看都没往前看就把马蹄铁扔了出去。 这次投掷非常完美，正好把木桩套在正中央，接下来的两次抛得如此之快，如此天衣无缝，围观的人全都哄笑起来。 赌徒只能难以置信地张大了嘴。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这臭小子，脸皮真厚。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Minstrel.getImagePath());
				this.Characters.push(_event.m.Gambler.getImagePath());
				_event.m.Minstrel.improveMood(1.0, "智胜 " + _event.m.Gambler.getName());

				if (_event.m.Minstrel.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Minstrel.getMoodState()],
						text = _event.m.Minstrel.getName() + this.Const.MoodStateEvent[_event.m.Minstrel.getMoodState()]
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

		local candidates_minstrel = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.minstrel")
			{
				candidates_minstrel.push(bro);
			}
		}

		if (candidates_minstrel.len() == 0)
		{
			return;
		}

		local candidates_gambler = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.gambler")
			{
				candidates_gambler.push(bro);
			}
		}

		if (candidates_gambler.len() == 0)
		{
			return;
		}

		this.m.Minstrel = candidates_minstrel[this.Math.rand(0, candidates_minstrel.len() - 1)];
		this.m.Gambler = candidates_gambler[this.Math.rand(0, candidates_gambler.len() - 1)];
		this.m.Score = (candidates_minstrel.len() + candidates_gambler.len()) * 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"minstrel",
			this.m.Minstrel.getNameOnly()
		]);
		_vars.push([
			"gambler",
			this.m.Gambler.getName()
		]);
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
		this.m.Minstrel = null;
		this.m.Gambler = null;
	}

});
