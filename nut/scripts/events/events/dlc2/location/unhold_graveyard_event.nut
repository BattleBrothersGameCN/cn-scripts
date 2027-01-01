this.unhold_graveyard_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.unhold_graveyard";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_117.png[/img]{指骨就像倒下的图腾柱一样，大腿像是被樵夫采伐后从膝盖处斩下来的，弯曲的肋骨散落在地上，像是被船匠评估过，头骨由楔形的下颌骨支撑着，摇摇欲坠，活像萨满供奉精灵的居所。每颗臼齿都有盾牌那么大，眼窝足够一个大活人爬过去。\n\n越过这具巨魔的骸骨望去，你发现更多的骨骼扇形展开在山谷中。最重的骨头停留在它们主人呼出最后一口气的地方，而最小的那些早已滚到山谷的沟渠里，堆成白茫茫一片，上面还覆着些残存的血肉和皮毛。\n\n看来是巨魔自己选了这里作葬身之地。它们的姿态看不出半点横死的迹象，或坐或卧，永享安宁。果然，%randombrother%指给你看一头身形格外庞大的巨魔，似乎刚刚长眠不久。它蜷缩在一处土窝里，双手环抱着膝盖，头靠在肩膀上。它看着日落，将会这样做很多年。但是你并不在乎。你命令弟兄们分散开来，收集他们能够得到的东西。他们带回的一些骨头、皮毛或其他物品可能对战团有很大的用处。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "把所有东西都拿走。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.getStash().makeEmptySlots(5);
				local item;
				item = this.new("scripts/items/misc/unhold_bones_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/misc/unhold_bones_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/misc/unhold_bones_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/misc/unhold_hide_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/misc/frost_unhold_fur_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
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
		return "A";
	}

	function onClear()
	{
	}

});
