this.oracle_enter_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.oracle_enter";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_152.png[/img]{进入古老神谕所的前厅就好像走入他人的梦境。 男人和女人无精打采地在柱子周围来回移动，鞋子擦过石头的细微摩擦声充斥着空气，弧形的穹顶在奇异的大厅里投下苍白阴郁的暗影，不论白天还是黑夜都如同月光下一般。\n\n不同信仰的人们来到神谕所都带有一丝敬畏。 没有人知道哪些圣职者曾经居住在这里，亦或者他们袍子的颜色。 尽管有诸多秘密，许多人相信通过在神谕所入睡可以看到自己的未来。 这种信念令人钦佩。只是信徒们追寻如此缥缈的意义，却得实打实地靠自己的手脚赶到此地，这让你觉得颇为讽刺。 眼下，破败拥挤的帐篷城趴在神谕所的边缘。 这些人把自己全都托付给希望，竟成了逃避现实的难民，落得如此潦倒的下场。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们的命运将再次引领我们来到这里。",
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
