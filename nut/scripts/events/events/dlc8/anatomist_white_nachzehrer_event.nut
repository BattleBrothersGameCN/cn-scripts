this.anatomist_white_nachzehrer_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_white_nachzehrer";
		this.m.Title = "露营时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_184.png[/img]{%anatomist%最近没怎么写他的日记。当他写的时候，笔只是轻轻敲打着纸张，却没有任何重要的内容。你询问他为什么烦恼。他用忧郁的语气回答道，他来这片土地的首要目标就是要找到白色食尸鬼，一头比所有同类都更庞大的怪物。你告诉他你已经杀了几只相当肥大的食尸鬼，但解剖学家摇了摇头。%SPEECH_ON%据文献记载，无人能杀死这头食尸鬼。它长得太大，连血肉都变成了白色，全身布满高高隆起的老茧，任何钢铁都无法刺穿。有人看见它在这一带游荡，我本想找到它，可现在看来，我兴许是被人误导了。也许讲这故事给我听的解剖学家们就是想让我白忙一场。流氓，我担心自己让人耍了。%SPEECH_OFF%你告诉他，这怪物听起来像是食尸鬼的“国王”。果真如此，它也许早就不再四处游荡，转而驱使一小支低等食尸鬼组成的军队替它办事。解剖学家笑了。%SPEECH_ON%说得对，还真有这个可能！果然还得靠你们这些平日里仰望紫袍领主惯了的平民，凭着洞察一切的慧眼，才能点醒我这糊涂人！%SPEECH_OFF%你越想越觉得有理，又说也许“白色食尸鬼”那么白，就是因为不常晒太阳。解剖学家笑了起来。%SPEECH_ON%拜托，流氓，头一个见解就已经够你贡献的了。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "别为你的白色食尸鬼挨一拳落个黑眼圈，蠢货。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				_event.m.Anatomist.improveMood(1.5, "又相信白色食尸鬼确有其物了");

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
			this.m.Anatomist.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
	}

});
