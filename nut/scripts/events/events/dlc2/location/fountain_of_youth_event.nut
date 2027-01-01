this.fountain_of_youth_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.fountain_of_youth";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_114.png[/img]{你站在林间空地的边缘，眼前的景象简直令人难以置信。\n\n一具人的躯干就像一棵细长的树从地下冒出来，赤裸裸的，汗毛直竖，满身的鸡皮疙瘩就是树皮，一直向上生长，直到比你自己高出一倍。它没有树枝。也没有手。相反，在一个树冠应该出现的地方，有一系列人头绑在一起。从左到右看去，那一张张脸都像婴儿般稚嫩而美丽，分不清男女，仿佛是时光造就的畸形之物。在它们自己投下的阴影里，那些脸忽而有种诡异的熟悉感，忽而又天真得出奇。它们四下张望，仿佛不知道自己是怎么到这儿来的，随时准备开口问你。这让你想起曾偶然撞见的一个溺水者，河水之下的脸庞在扭曲，肉身始终不安地揣摩着是什么让它出现在这里。\n\n树林中传来窃窃私语。它们像是昆虫所说的那样在地上穿梭，并爬上你的手臂，直到在你的耳朵里轻轻地挠痒。它们请求你留下。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们看看这是什么。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "咱们得赶紧离开这鬼地方。快！",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_114.png[/img]{进入空地后，奇怪的生物站直了身子，像准备开屏的孔雀般左右摇晃着一颗颗头颅。它们对你说话了。%SPEECH_ON%长老。是的。在这里。是的。他。我们。认识。他。我们。曾经认识。%SPEECH_OFF%话音刚落，那些脸便扭曲变色，仿佛刚才说出的话侵蚀了它们的面容。它们慢慢恢复原形，再次开口，这一排怪诞的脑袋一颗接一颗地吐出词来。%SPEECH_ON%喝。一点点。治愈。所有的。喝。所有的。成为。一体。%SPEECH_OFF%你低头看见一截突出的土沿弯弯地悬在盘子大小的水洼上方。有一丝微弱的滴答声，水滴从上面滴落，水从哪里来任何人都说不清。你抬头看去，那些脸正俯视着你，神情从痛苦变为欢喜，又转为惊讶、恐惧，最后变成困惑。%SPEECH_ON%熟悉。永远熟悉。喝。一点点。是。不。喝。所有的。%SPEECH_OFF%你重新低下头，拿出水囊，拔掉软木塞。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我就取一点。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "我要把它全部喝完！",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_114.png[/img]{你蹲在畸形的树下。头颅摇摆着向下，阴影伴随着它们，仿佛有人在篮子上盖上盖子。当你抬头时，它们就在一英尺之外凝视着你，起伏着，不停地移动着。然而，远端的一个异常静止。它的面孔扭曲成一个老人的怒容，眉头紧皱，嘴角紧绷，苍老的皱纹层层叠起，仿佛那股怒气正像精工锻造的利剑一样反复折叠锤打。一团黑暗的光环将其包围，半影脉动着，就像头颅正在从另一个世界凝视着。\n\n你稳稳地拿起水囊，倒出里面的水。倒空后，你把它放在滴水的土沿下，听着每一滴落在底部的声音。面孔越来越靠近，将你笼罩在混沌的漩涡中。当它们靠近时，它们的面孔时而成形、时而溃散，你甚至能听见它们的现实被撕裂的声音。水囊在你手中摇晃，仿佛你必须抵住瀑布的冲击才能握住它。你从土沿下猛地抽回水囊，当你向后摔倒时，你意识到头颅早已竖立起来。翻滚着，你爬起来，跑出了空地。看起来安全了，你向后看去，发现怪物已经不见了。那里什么也没有。没有树。没有泉水。然而，水囊仍然在那里。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "最好把这个放在安全的地方。",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().die();
						}

						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.getStash().makeEmptySlots(1);
				local item;
				item = this.new("scripts/items/special/fountain_of_youth_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_114.png[/img]{你把水囊扔在一旁，把嘴凑进水洼里喝水。水洼底下的世界是空荡荡的，没有声音。你的嘴唇动着、喉咙吞咽着，但这里没有什么可喝的。你尖叫，却什么也没有。甚至连感觉都没有。只有恐惧的概念，就像发痒却怎么也挠不到。当你试图用手抓住地面离开水洼时，却发现自己无法离开。\n\n虚空中的淡淡面容闪烁着。它们和树上那些脸一样，毫无生气到了极点，从过去到现在到未来，痛苦地降临在这里，一波又一波地汇聚，冒着气泡，向前推挤，把这黑暗的地狱淹没在翻腾的白沫里。当它们接近时，你意识到自己一直看错了。从个体上看，它们只是没有实体的面容。但是，当你把这一切看作一个整体，看着那逐渐逼近的茫茫一片白时，你意识到它们拼成了一张巨脸。你的脸。它正在笑。\n\n你尖叫着，最终从水洼里跌出来。%randombrother%扶着你，关切地看着你。%SPEECH_ON%长官，您没事吧？您刚才在打盹，一不留神脑袋就滑进水里了啊。%SPEECH_OFF%你抬头看着周围，以为会看到那棵怪树和它的可怕面容，但什么都没有。无论你看多少次，无论你看到哪里，它再也不会出现了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我…不…明白。",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().die();
						}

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

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
	}

});
