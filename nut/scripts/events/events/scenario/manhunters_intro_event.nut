this.manhunters_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.manhunters_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_172.png[/img]{游牧民族、城邦和流浪汉之间不断的冲突意味着有好生意：逃兵、罪犯、战俘和负债者在这片土地上四散逃窜，而你手持镣铐追捕他们。\n\n尽管他们统治着贫瘠的荒芜之地，但南方王国却是数目众多且不断流动的人们的家园，这使得人本身成为一种值得收获的资源。 川流不息的人群和任何原料一样，自然而然成了一门生意。\n\n战俘是你队伍的主力，战败之人必须服从并为另一股势力战斗：你自己的。 罪犯和普通的流氓到处都是，他们很容易从那些无法处理这些堕落的居民的小村落里挑选出来。 还有那些负债者…地狱之火诅咒的灵魂必须通过努力才能回到镀金者的金光沐浴中，并通过鲜血、汗水和泪水找到救赎。 大多数负债者都得去当苦力，你却更喜欢把他们强征入团。 负债者不会抗议，因为即使是牧师也会说，让他们在 %companyname% 中悔罪，必是镀金者的崇高旨意。}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "人人都能靠劳作偿清欠镀金者的债，获得救赎。",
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
		this.m.Title = "猎奴者";
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});
