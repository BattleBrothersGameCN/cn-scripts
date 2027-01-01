this.bad_reputation_event <- this.inherit("scripts/events/event", {
	m = {
		Superstitious = null,
		OtherGuy = null
	},
	function create()
	{
		this.m.ID = "event.bad_reputation";
		this.m.Title = "在途中……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "{[img]gfx/ui/events/event_05.png[/img]{一些执誓者向你递来一张纸条。上面写着%companyname%的名字，画着一幅比例完全走样、颇为滑稽的你的肖像，还附了几句精挑细选的评语，把你的人品贬得一文不值。看来你在世人眼中的声望远不如自己想象的那么崇高。%SPEECH_ON%我们必须改变这种情况，队长！人们把执誓者看成这样是对我们，特别是对小安瑟姆的极大侮辱！%SPEECH_OFF%你同意了。 | 当战团扎营时，一些执誓者正在抱怨%companyname%的声誉。%SPEECH_ON%世人这么看我们，小安瑟姆可不会高兴。我们本该以身作则才对！%SPEECH_OFF%你同意了，但修复执誓者的荣誉可能需要一些时间。 | 小安瑟姆创立了执誓者，是想让他们以身作则，重新树立重荣誉、讲美德、品行端正的风范。在他看来，世人早已把这些抛在脑后。不幸的是，你一直难以保持这些理想，导致%companyname%的声誉降低了一点。一些弟兄有所怨言，这也难怪。就算不说出口，显然这些过失也在消磨他们的士气。你认为最好尽快开始修补%companyname%的声誉，以免士兵们对其最终目的失去信心。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我会领导得更好。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin")
					{
						bro.worsenMood(1.0, "对于战团恶劣的声誉感到不满意。");
					}
					else if (this.Math.rand(1, 100) <= 50)
					{
						bro.worsenMood(0.5, "对于战团恶劣的声誉感到不满意。");
					}

					if (bro.getMoodState() < this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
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

		if (this.World.Assets.getOrigin().getID() != "scenario.paladins")
		{
			return;
		}

		if (this.World.Assets.getMoralReputation() >= 40.0)
		{
			return;
		}

		this.m.Score = 15;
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
