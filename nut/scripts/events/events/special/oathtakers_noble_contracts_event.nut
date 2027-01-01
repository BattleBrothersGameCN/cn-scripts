this.oathtakers_noble_contracts_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.oathtakers_noble_contracts";
		this.m.Title = "在途中……";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_63.png[/img]{队员们给你带来了一个惊人的发现：在小安瑟姆的颅骨内侧有一封小小的，卷起来的信件－它的蜡封上有一枚贵族戒指印章的花纹。 在征得大家的同意后，你打开蜡封并且开始阅读。 你发现小安瑟姆出身显贵，还持有一份宫廷缺席令状，按佣兵的说法，就是一张出入贵族宫廷的通行证。你望向众人，说道。%SPEECH_ON%小安瑟姆又一次保佑了我们！%SPEECH_OFF%四处漂泊的佣兵粗鄙不堪，照理说这些流氓连与贵族交谈的资格都没有，更别提踏进宫廷，弄脏他们精美的石地板了。可小安瑟姆的信上有一处特别的标记，凡与他同行者，都享有同样的通行权，无论在今世还是来世。队员们猜想，小安瑟姆在贵族中一定地位极高，才能有这种特权。他也一定很看重你们，才肯把这权利授予你们。%SPEECH_ON%但是，嗯，是谁把卷轴放进他的脑袋里的？%SPEECH_OFF%%randombrother% 询问道。你和手下叫他闭嘴。 何必追根究底呢？这显然是个奇迹，再次证明执誓者走在正确的道路上。}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "有这个令状，即使是贵族也会给我们工作。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Ambitions.getAmbition("ambition.make_nobles_aware").setDone(true);
				this.List.push({
					id = 10,
					icon = "ui/icons/special.png",
					text = "贵族现在会给你合同"
				});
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

		if (this.World.Ambitions.getAmbition("ambition.make_nobles_aware").isDone())
		{
			return;
		}

		if (this.World.Assets.getBusinessReputation() < 1050)
		{
			return;
		}

		this.m.Score = 2000;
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
