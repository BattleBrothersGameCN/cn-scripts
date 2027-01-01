this.trader_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.trader_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_95.png[/img]尸堆上苍蝇嗡嗡作响。%ch1% 站在蝇群中，仿佛正是他堆起这座死亡图腾，把它们招来似的。他转向你。%SPEECH_ON%是绿皮干的。 没有人类能把一个人的头像这样劈成两半，并且任何有点理智的人都不会像这样子把尸体堆起来。 并且在箭头上还发现了地精毒药。%SPEECH_OFF% %ch2% 点了点头。%SPEECH_ON%昨天我们才见到那个被强盗吊死的商人，今天又撞上这事。拉着一车值钱货上路太危险了。倒不是说我的剑术对不起这份薪饷，可就咱俩当值，简直每时每刻都在赌命。 先生，我认为你应该雇佣更多的人手。%SPEECH_OFF%",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "唉，我们会没事的。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "我们要多雇些护卫，更多守卫！",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + this.World.Assets.getBanner() + "s.png";
				local brothers = this.World.getPlayerRoster().getAll();
				this.Characters.push(brothers[0].getImagePath());
				this.Characters.push(brothers[1].getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_95.png[/img]你摇了摇头。%SPEECH_ON%不。我们要还手，还要加倍奉还。我打算招些佣兵组建战团。要是你们俩想靠这身剑术挣份稳定的薪饷，就来当头两个吧。%SPEECH_OFF%",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "前进，我们还有货物要卖！",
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
				this.Characters.push(brothers[0].getImagePath());
				this.Characters.push(brothers[1].getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_95.png[/img]你摇了摇头。%SPEECH_ON%我们现在几乎没有盈利。 我可挤不出钱再雇护卫了。除非我们能找到一条赚钱的新商路。我正有此意！%SPEECH_OFF%",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "前进，我们还有货物要卖！",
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
				this.Characters.push(brothers[0].getImagePath());
				this.Characters.push(brothers[1].getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		this.m.Title = "贸易车队";
	}

	function onPrepareVariables( _vars )
	{
		local brothers = this.World.getPlayerRoster().getAll();
		_vars.push([
			"ch1",
			brothers[0].getName()
		]);
		_vars.push([
			"ch2",
			brothers[1].getName()
		]);
	}

	function onClear()
	{
	}

});
