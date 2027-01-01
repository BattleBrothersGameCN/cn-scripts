this.determined_delivers_peptalk_event <- this.inherit("scripts/events/event", {
	m = {
		Determined = null
	},
	function create()
	{
		this.m.ID = "event.determined_delivers_peptalk";
		this.m.Title = "露营时……";
		this.m.Cooldown = 40.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_58.png[/img]你开始担心队员们都消沉了。 他们围坐在篝火旁，心不在焉地拿棍子拨弄火堆。 每一张脸都表现出一种控制的缺失，确切说是掌握自己命运的那种缺失。 如果一个人不知道明天会不会比今天更好，那他怎么能继续前进呢？ 你正想开口说几句，%determined% 站了起来。众人如此消沉，光是这个利落的动作就吸引了整个战团的注意。%SPEECH_ON%看看你们这些可怜的家伙。 你认为你是独一无二的吗？ 你以为你是第一个觉得自己很糟糕的人吗？ 不，当然不。 你们就算放弃，也不会是头一批。 躺下，就不再起来。 这是一件容易的事。 这正是这世界巴不得你们做的事。世上混蛋已经够多了，你们要是不想分担这份叫作日子的苦差事，这世界还真不缺你们这群倒霉蛋来添乱。%SPEECH_OFF%这番话一出，你就看到队员们眼里又有了点光。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这家伙说得对！",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Determined.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_58.png[/img]%determined% 继续说着，他的拇指几乎扎进了胸膛。%SPEECH_ON%老子才不受这世界的窝囊气。我要让这世界后悔把我生出来。我又没求谁请我来，凭什么要在这场狗屁宴会上规规矩矩。 下辈子见，兄弟们，但在那之前，让我们在此生共舞吧！%SPEECH_OFF%一阵欢呼爆发开来，队员们纷纷站起身，一股振奋之情喷涌而出，仿佛大地此前一直把他们锁在原地。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "讲得好，讲得好！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Determined.getImagePath());
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getMoodState() <= this.Const.MoodState.Neutral && this.Math.rand(1, 100) <= 33)
					{
						bro.improveMood(1.0, "受启发于" + _event.m.Determined.getNameOnly() + "的演讲");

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
		if (this.World.Assets.getAverageMoodState() >= this.Const.MoodState.Concerned)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getLevel() >= 3 && bro.getSkills().hasSkill("trait.determined"))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Determined = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 6;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"determined",
			this.m.Determined.getName()
		]);
	}

	function onClear()
	{
		this.m.Determined = null;
	}

});
