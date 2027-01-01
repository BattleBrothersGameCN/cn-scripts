this.oathtakers_all_oaths_complete_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.oathtakers_all_oaths_complete";
		this.m.Title = "在途中……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_180.png[/img]{小安瑟姆的最后一项誓言也已履行。执誓者们如今算是实至名归了！只剩下一个问题，接下来怎么办？你一直拿不准履行完初代执誓者的全部誓言之后会怎样。如今终于做到了，你和战团里的其他人却渐渐明白了，接下来就是继续前行。都到这一步了，何必回头？谁愿意再过从前那种无人指引的日子？死气沉沉，无精打采，漫无目的地随波逐流？小安瑟姆当初踏上最终之路，想要的绝不是这样。你告诉弟兄们，每一项誓言都有它的意义，也许所有誓言合在一起，又自有一番意义。执誓者的道路，只有在执誓者自己愿意时才会走到尽头。你望向众人。%SPEECH_ON%谁要是觉得自己已经不再需要誓言的指引，就请离开吧。%SPEECH_OFF%众人纷纷低下头，望着地面陷入沉思。终于，有人抬起头来。%SPEECH_ON%想要离开小安瑟姆的指引只有一个办法，那就是去和他团聚！%SPEECH_OFF%众人齐声欢呼。为了小安瑟姆，为了找回他的下颌骨，为了杀光所有渡誓者！}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "为了小安瑟姆！",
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
					bro.improveMood(2.0, "履行了小安瑟姆的全部誓言");

					if (bro.getMoodState() >= this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}

					bro.getBaseProperties().Bravery += 1;
					this.List.push({
						id = 16,
						icon = "ui/icons/bravery.png",
						text = bro.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 决心"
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

		if (this.World.Assets.getOrigin().getID() != "scenario.paladins")
		{
			return;
		}

		local all_oaths_complete = this.World.Ambitions.getAmbition("ambition.oath_of_camaraderie").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_distinction").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_dominion").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_endurance").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_fortification").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_honor").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_humility").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_righteousness").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_sacrifice").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_valor").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_vengeance").isDone() && this.World.Ambitions.getAmbition("ambition.oath_of_wrath").isDone();

		if (!all_oaths_complete)
		{
			return;
		}

		this.m.Score = 600;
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
