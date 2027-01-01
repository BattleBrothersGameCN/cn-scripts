this.no_food_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.no_food";
		this.m.Title = "在途中……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_52.png[/img]{食物储备已经用完了！ 尽管这个世界有着一堆恐怖的事物，但是 %companyname% 也不可能驱使一群不吃不喝的骷髅去战斗！ 你得赶在弟兄们离开之前，快点给他们弄到食物，不然他们走也在情理之中。 | 就算最忠诚的成员最多也只能饿上五六顿。 在那之后，谁都可能为了填饱肚子而离开。 弄些食物－在战团解散之前赶快行动！ | 你错误地计算了食物储备并且把 %companyname% 置于一个巨大的危机之中－断粮。 没饭吃，哪怕战斗力最强的战团也会在几天内分崩离析。再不赶快想办法，你的战团也不例外！}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我得给他们弄点吃的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
	}

	function onUpdateScore()
	{
		if (this.World.Assets.getFood() > 0)
		{
			return;
		}

		this.m.Score = 150;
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
