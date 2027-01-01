this.tundra_elk_destroyed_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.tundra_elk_destroyed";
		this.m.Title = "战斗之后……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_146.png[/img]{致命一击正中要害，伊吉罗克捂着伤口踉跄摇晃。它痛嚎一声，双膝一软，勉强用一只手撑住身体，弯腰朝地上呕吐。可这一切都像是装出来的，那只野兽还不时瞟你一眼，似乎要确认你在看。它在演戏。一个根本不懂死亡为何物的东西，演了一出蹩脚的戏。它直视你的双眼，又露出那令人不安的笑容。怪物身上骤然闪过一阵刺眼的蓝光，等天光恢复正常，尸体已冻得硬邦邦的，雪花从天空中纷纷扬扬地飘落。\n\n 不可能就这么完了。你就是知道。 你走到结冰的尸体旁，开始凿冰。 当你切入冰块时，缝隙中流出了蓝色的液体。 当你敲碎最后一块冰时，黏液向四周飞溅而出。 在佣兵们担忧的目光中，你抓起从冰洞带出来的破碎盔甲扔进了伊吉罗克的血液里。 连接碎片的奇异卷须瞬间亮了起来，你看着它们开始扭紧，把护板拉在一起。 纠结成团的麋鹿毛皮与金属融为一体，仿佛它们本是一个生灵，正在愈合旧伤。 血液在护板上像蛇一样盘旋，就像河床下旋转的苔藓，来回卷曲，最后铺展开来，给盔甲涂上一层油亮的红色。 \n\n拿起盔甲的时候，你感到指尖嗡嗡作响。%SPEECH_ON%我希望你不要让我穿那个，队长。%SPEECH_OFF%%randombrother% 边说边摇着头，伴随着一个紧张的微笑。 你无法确定盔甲的作用，但毫无疑问，你要留着它收入库存中以便观察。 至于伊吉罗克，毫无疑问它还在世界的某个地方。 它的尸体已经在迅速腐烂，剩下的骨头不是一头巨兽的骨头，而是一只可怜的麋鹿的骨头。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "最后，还是我们赢了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IjirokStage", 5);
				local stash = this.World.Assets.getStash().getItems();

				foreach( i, item in stash )
				{
					if (item != null && item.getID() == "misc.broken_ritual_armor")
					{
						stash[i] = null;
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + item.getName()
						});
						break;
					}
				}

				this.World.Assets.getStash().makeEmptySlots(2);
				local item = this.new("scripts/items/helmets/legendary/ijirok_helmet");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				local item = this.new("scripts/items/armor/legendary/ijirok_armor");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_146.png[/img]{致命一击正中要害，伊吉罗克捂着伤口踉跄摇晃。它痛嚎一声，双膝一软，勉强用一只手撑住身体，弯腰朝地上呕吐。可这一切都像是装出来的，那只野兽还不时瞟你一眼，似乎要确认你在看。它在演戏。一个根本不懂死亡为何物的东西，演了一出蹩脚的戏。它直视你的双眼，又露出那令人不安的笑容。怪物身上骤然闪过一阵刺眼的蓝光，等天光恢复正常，尸体已冻得硬邦邦的，雪花从天空中纷纷扬扬地飘落。\n\n不可能就这么完了。你就是知道。 你走到结冰的尸体旁，开始凿冰。 当你切入冰块时，缝隙中流出了蓝色的液体。 当你敲碎最后一块冰时，黏液向四周飞溅而出。\n\n毫无疑问这玩意还在世界的某个地方。 它的尸体已经在迅速腐烂，剩下的骨头不是一头巨兽的骨头，而是一只可怜的麋鹿的骨头。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "最后，还是我们赢了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IjirokStage", 5);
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

	function onDetermineStartScreen()
	{
		local stash = this.World.Assets.getStash().getItems();

		foreach( i, item in stash )
		{
			if (item != null && item.getID() == "misc.broken_ritual_armor")
			{
				return "A";
			}
		}

		return "B";
	}

	function onClear()
	{
	}

});
