this.tundra_elk_enter_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.tundra_elk_enter";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_142.png[/img]{在贫瘠的苔原里，你在一个小湖的周围找到了一个绝佳的猎场，所以你决定进行一次为期一天的短期捕杀。\n\n你很快就发现一只相当大的麋鹿正在啃吃稀少的苔原草。 就在你准备射杀的时候，麋鹿的脖子突然僵直，口鼻直指前方。骨头咔咔作响，四肢被突如其来的死亡扭成弓形，它却没有倒下。它的肩背颤动着，鼓起的肿块来回游走，好像有拳头在它的皮毛下滚动。 突然，肉撕裂了，你可以看到一个光滑的蓝色肿块在伤口之间冒泡。 它的腿骤然爆裂，躯干高高地升到空中，长长的粗骨拍击地面，一条条蛇一般蠕动的肌肉缠上骨干。 你相信麋鹿已经死了，但它的嘴却疯狂地呻吟着，整张脸从头顶到下颚像花朵一样绽裂开来。 一张全然不同的脸从中探出，仿佛正是从它撕开的血肉中生长出来的。新生的怪物渐渐有了力气，用两条后腿直立起来，双手伸向背后，像人脱斗篷一样扯下鹿皮。 血和骨头飞溅。\n\n 这头足有常人三倍高的丑陋野兽转过身，试着活动四肢，握紧双手，把膝盖和肩膀扭得咔咔作响，把它的头从一边转到另一边，肥厚的鼻孔像公牛一样张着。 眼窝都是骨头，蓝色的薄雾在眼窝里跳动，像是噼啪作响的暴风雨。 麋鹿美丽的鹿角已被骇人的犄角取代。 一股冷风从它的嘴里卷起，你可以看到附近一棵树的叶子变得又冷又脆。 \n\n 你有一种不安的感觉，那就是这个怪物实际上根本不是一个怪物，而是一个游魂，随心所欲地化形现世，纯粹是混沌的化身。 正如你所想的，野兽把头转向你，把长长的指甲钩在尖牙的嘴角上，使劲把嘴咧开，嘴角几乎扯到耳边。%SPEECH_ON%啊，这才是我该待的地方，才是我快乐的地方。 你为什么这么害怕，我不是一只普通的鹿吗？%SPEECH_OFF%它的头歪向一边，口水溢在下唇上，眼睛里满是顽皮的泪水。 你听说过这种生物的故事，北方人把它叫做伊吉罗克或冬天的野兽。 你知道它不是来这里说诗和玩游戏的。 你拔出剑来，却有一只手拍着你的肩膀。%SPEECH_ON%永远和你在一起，队长。%SPEECH_OFF%你转身看到战团在你身边准备战斗。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们要毁掉这东西！",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setAttackable(true);
							this.World.State.getLastLocation().setFaction(this.World.FactionManager.getFactionOfType(this.Const.FactionType.Beasts).getID());
						}

						this.World.Events.showCombatDialog(true, true, true);
						return 0;
					}

				},
				{
					Text = "我们得离开这里！快！",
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
