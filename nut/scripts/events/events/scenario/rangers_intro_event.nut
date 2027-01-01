this.rangers_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.rangers_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_10.png[/img]故事里常说偷猎者是饥肠辘辘的独行猎人，只想养家糊口。其实他们往往成群结队，靠贩卖偷猎来的毛皮和肉做起了正经买卖。\n\n但当地领主 %noble% 对偷猎者在他的森林中进行狩猎感到越来越恼火，周围大部分猎人团体都被抓住，受了残害，又被送上绞架。只剩你、%hunter1%、%hunter2% 和 %hunter3%。眼下得拿个主意了，除了拉弓放箭什么都不会，该怎么谋生？\n\n大家决定凭这身本事去当雇佣兵，并且你很快被选为了队长。%SPEECH_ON%在我们之中你眼最尖。%SPEECH_OFF%%hunter2% 说道。%hunter3% 也点头赞同，却又给你泼了盆冷水。%SPEECH_ON%当然，论箭法，你也是咱们里头最差的。这话可不值一鞭子吧，“队长”，哈哈哈！%SPEECH_OFF%你这帮快活的偷猎者确实有一手。他们喜欢轻装上阵，腿脚快，箭法准，还精于侦察，能避开不利的战斗。",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们会做得很好的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + this.World.Assets.getBanner() + "s.png";
				local brothers = this.World.getPlayerRoster().getAll();
				this.Characters.push(brothers[1].getImagePath());
				this.Characters.push(brothers[2].getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		this.m.Title = "偷猎团";
	}

	function onPrepareVariables( _vars )
	{
		local brothers = this.World.getPlayerRoster().getAll();
		local settlements = this.World.EntityManager.getSettlements();
		local closest;
		local distance = 9999;

		foreach( s in settlements )
		{
			local d = s.getTile().getDistanceTo(this.World.State.getPlayer().getTile());

			if (d < distance)
			{
				closest = s;
				distance = d;
			}
		}

		local f = closest.getFactionOfType(this.Const.FactionType.NobleHouse);
		_vars.push([
			"hunter1",
			brothers[0].getName()
		]);
		_vars.push([
			"hunter2",
			brothers[1].getName()
		]);
		_vars.push([
			"hunter3",
			brothers[2].getName()
		]);
		_vars.push([
			"noble",
			f.getRandomCharacter().getName()
		]);
	}

	function onClear()
	{
	}

});
