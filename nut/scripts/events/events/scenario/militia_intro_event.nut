this.militia_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.militia_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_141.png[/img]{猎杀土匪。抵御掠夺者。 诱捕攻击农场的狼群。 这些全是民兵团的工作。 若是上头另有吩咐，那也只管照办。 所有的这一切只是为了保卫你的家园 %home% 的安全。\n\n 一位贵族征召了你，你和一群临时拼凑起来的战士就这样卷入了一场贵族间的争斗。你不知道他们姓甚名谁，也不知道他们争的是什么。你只知道其中一人召你和手下上战场，于是你们就去了。可惜，平民拿上长矛和盾牌，也还是个连自己算不算战士都拿不准的农民。你的民兵奉命拖住敌方的一队骑士，己方弓手则从高处射下漫天箭雨，骑士和农民一并遭了殃。\n\n 战后，你和手下逃离了战场，再也没回去。你们拿起武器当了佣兵，歃血为盟，发誓绝不让贵族加入战团。 一群普普通通的人组成的雇佣兵团，仅此而已。}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们当家作主了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + this.World.Assets.getBanner() + "s.png";
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		this.m.Title = "农民民兵";
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"home",
			this.World.Flags.get("HomeVillage")
		]);
	}

	function onClear()
	{
	}

});
