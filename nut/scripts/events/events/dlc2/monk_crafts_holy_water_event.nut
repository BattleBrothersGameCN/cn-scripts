this.monk_crafts_holy_water_event <- this.inherit("scripts/events/event", {
	m = {
		Monk = null
	},
	function create()
	{
		this.m.ID = "event.monk_crafts_holy_water";
		this.m.Title = "露营时……";
		this.m.Cooldown = 40.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{谦逊的修士%monk%拿着一个小瓶走进你的帐篷。这个瓶子顶部盖有一个树皮塞子和一个绿植花环，叶子下垂挂着浆果。瓶中有一种金色液体晃动着。不知是什么东西，哪怕只有一丝光照进来，它似乎也能把光抓住，带着光一同旋转。他递给你瓶子。%SPEECH_ON%长官，这是圣水，用来对抗那些再次行走的亡者。%SPEECH_OFF%你问这是否是旧神的礼物。他点点头。你追问这当真是旧神赐的吗。他抿起嘴唇。%SPEECH_ON%不完全是。修道院知道怎么制圣水，不过这是个古老的秘方，谁敢泄露就得处死。%SPEECH_OFF%当然了。你感谢这位承担风险做出贡献的人，并让他把它放在库存中。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "即便圣人也会取巧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Monk.getImagePath());
				local item = this.new("scripts/items/tools/holy_water_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Unhold)
		{
			return;
		}

		if (!this.World.Assets.getStash().hasEmptySlot())
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_monk = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.monk")
			{
				candidates_monk.push(bro);
			}
		}

		if (candidates_monk.len() == 0)
		{
			return;
		}

		this.m.Monk = candidates_monk[this.Math.rand(0, candidates_monk.len() - 1)];
		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"monk",
			this.m.Monk != null ? this.m.Monk.getName() : ""
		]);
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
		this.m.Monk = null;
	}

});
