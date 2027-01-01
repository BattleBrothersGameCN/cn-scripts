this.tailor_werewolf_hide_armor_event <- this.inherit("scripts/events/event", {
	m = {
		Tailor = null
	},
	function create()
	{
		this.m.ID = "event.tailor_werewolf_hide_armor";
		this.m.Title = "露营时……";
		this.m.Cooldown = 45.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]你正为该何时动身、去往何处发愁，裁缝 %tailor% 走进了帐篷，平伸的双臂上搭着件又黑又沉的东西。烛光下，几枚像是利爪之类的东西泛着寒光，你不由得退了一步。\n\n裁缝解释说他做了一套用恐狼皮缝合起来的盔甲。他把盔甲放在桌上，几枚残留的利爪带着致命的分量重重敲在木板上。他摊开整套盔甲给你看，漆黑一片，支棱着尖锐的骨头，令人毛骨悚然。那就像一头被掏空了内脏的野兽，只剩一张空皮囊，等着人或是什么别的生灵钻进去取暖。兽头向上仰着，直盯着即将穿上它的人。整体而言无疑相当可怖，也不禁让你琢磨，这裁缝当初到底是在什么时候、从哪儿冒出这么个主意的。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "看起来是件很可怖的盔甲。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Tailor.getImagePath());
				local stash = this.World.Assets.getStash().getItems();
				local numPelts = 0;

				foreach( i, item in stash )
				{
					if (item != null && item.getID() == "misc.werewolf_pelt")
					{
						numPelts = ++numPelts;
						stash[i] = null;
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + item.getName()
						});

						if (numPelts >= 2)
						{
							break;
						}
					}
				}

				local item = this.new("scripts/items/armor/werewolf_hide_armor");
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
		if (this.Const.DLC.Unhold)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getLevel() >= 3 && bro.getBackground().getID() == "background.tailor")
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		local stash = this.World.Assets.getStash().getItems();
		local numPelts = 0;

		foreach( item in stash )
		{
			if (item != null && item.getID() == "misc.werewolf_pelt")
			{
				numPelts = ++numPelts;

				if (numPelts >= 2)
				{
					break;
				}
			}
		}

		if (numPelts < 2)
		{
			return;
		}

		this.m.Tailor = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = numPelts * candidates.len() * 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"tailor",
			this.m.Tailor.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.Tailor = null;
	}

});
