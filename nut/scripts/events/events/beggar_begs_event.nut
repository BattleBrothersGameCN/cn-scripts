this.beggar_begs_event <- this.inherit("scripts/events/event", {
	m = {
		Beggar = null,
		OtherGuy = null
	},
	function create()
	{
		this.m.ID = "event.beggar_begs";
		this.m.Title = "露营时……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你清点物资时，不禁注意到了 %beggar% 逗留在你附近。 叹息着，你终于看向了从前的乞丐并且问他，他想要什么。 就像穷人中最穷的人一样，他伸出了一只手，问你能不能给他一些克朗。 | %beggar% 走到你跟前，熟练地演了一出苦情戏，大谈种种麻烦、争吵和喝空的酒瓶。看来这位昔日的乞丐近来时运不济，只差几枚克朗就能勉强度日。 | %otherguy% 告诉你那个 %beggar% 正围绕着营地转悠乞讨一些克朗。 这位昔日的乞丐显然还差一点钱，逮着个愿意听的人就没完没了地诉苦。 听到了这个消息，你自己去会了会那个人，但是在你能说出一个字之前，那个人就开始了他的叙述。 完成了以后，他直视着你，试着判断出你会不会给他些东西。 | 看来当过乞丐的 %beggar% 需要点帮助。 他来到了你的面前，祈求几枚克朗来让他过活。 他看起来过得很惨，不过他从前真穷过，扮起穷人来自然驾轻就熟，很难说这回是不是在说实话。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "回去干活！",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "给你，这里有些克朗。",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Beggar.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你告诉乞丐，再不回去干活，就用剑刺穿他的双手。 男人耸耸肩，并且真的如你所说的那样做了。 这比想的要容易。 | 乞丐的肩膀在你告诉他回去干活儿的时候垂了下来。 你感到有一点不好，但是想起来了他们就是这样得到你的同情的。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这就对了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Beggar.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_05.png[/img]{乞丐拿了克朗，笑了出来，并且马上回去工作了。 | 对他的这种游戏感到厌烦，你给了乞丐一点克朗并且告诉他回去干活儿。 他鞠了个躬，并且感谢了你，而且令人惊讶的，他真的回去干活儿了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这就对了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Beggar.getImagePath());
				this.World.Assets.addMoney(-10);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你花了[color=" + this.Const.UI.Color.NegativeEventValue + "]10[/color]克朗"
				});
				_event.m.Beggar.improveMood(0.5, "从你这多拿了几个克朗");

				if (_event.m.Beggar.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Beggar.getMoodState()],
						text = _event.m.Beggar.getName() + this.Const.MoodStateEvent[_event.m.Beggar.getMoodState()]
					});
				}
			}

		});
	}

	function onUpdateScore()
	{
		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.beggar")
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Beggar = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 5;

		do
		{
			local bro = brothers[this.Math.rand(0, brothers.len() - 1)];

			if (bro.getID() != this.m.Beggar.getID())
			{
				this.m.OtherGuy = bro;
			}
		}
		while (this.m.OtherGuy == null);
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"beggar",
			this.m.Beggar.getNameOnly()
		]);
		_vars.push([
			"otherguy",
			this.m.OtherGuy.getName()
		]);
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
		this.m.Beggar = null;
		this.m.OtherGuy = null;
	}

});
